#!/usr/bin/env python3
"""Rule M2 of docs/specs/distribution-policy.md: what a package of this index links, deploys or runs is not a binary
it downloads itself; binaries come from xim.

  check_binaries.py scan [--pkgs <paths>] [--base <rev>] [--report <file>]
      every download of the named descriptors is read file by file. An ELF, PE, Mach-O or ar file that
      tools/ci/binary-exceptions.txt does not name fails the check. With `--base`, a download whose sha256 the base
      revision's descriptor already states is not read again: the bytes are the same.
  check_binaries.py exceptions [--base <rev>]
      the list is well formed and names packages of this index; with `--base`, its [to-migrate] section has no
      entry the base's list lacks.

`--pkgs` is what the `select` job states: descriptor paths separated by spaces, or `__ALL__` for every descriptor.
Nothing downloaded is extracted or run: an archive is read as a stream, the first bytes of each file.
"""
import argparse
import fnmatch
import hashlib
import json
import os
import subprocess
import sys
import tarfile
import tempfile
import time
import urllib.request
import zipfile
from collections import namedtuple
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
XPM = ROOT / "tools" / "ci" / "xpm.lua"
EXCEPTIONS = "tools/ci/binary-exceptions.txt"
SECTIONS = ("to-migrate", "unused")
HEAD = 4096  # enough for every magic number, and for the PE header `MZ` points at

Download = namedtuple("Download", "package platform version arch sha256 url cn")
Exception_ = namedtuple("Exception_", "section package path reason")


class Unreadable(Exception):
    pass


# ---------------------------------------------------------------------------- what a file is

def kind(head):
    """`ELF`, `PE`, `Mach-O`, `ar`, or None, from a file's first bytes."""
    if head.startswith(b"\x7fELF"):
        return "ELF"
    if head.startswith((b"!<arch>\n", b"!<thin>\n")):
        return "ar"
    if head[:4] in (b"\xfe\xed\xfa\xce", b"\xfe\xed\xfa\xcf", b"\xce\xfa\xed\xfe", b"\xcf\xfa\xed\xfe"):
        return "Mach-O"
    # A universal binary and a Java class file share this magic; the next word is the number of architectures in
    # the first (small) and the class file version in the second (45 and up).
    if head[:4] in (b"\xca\xfe\xba\xbe", b"\xca\xfe\xba\xbf") and 0 < int.from_bytes(head[4:8], "big") < 20:
        return "Mach-O"
    if head[:2] == b"MZ" and len(head) >= 0x40:
        at = int.from_bytes(head[0x3C:0x40], "little")
        if head[at:at + 4] == b"PE\0\0":
            return "PE"
    return None


def _tar_members(tar):
    for member in tar:
        if member.isfile():
            yield member.name, tar.extractfile(member).read(HEAD)


def members(path):
    """(name, first bytes) of every regular file of the download at `path`; of the file itself, under the name "",
    when it is no archive."""
    with open(path, "rb") as handle:
        head = handle.read(HEAD)
    if head.startswith((b"PK\x03\x04", b"PK\x05\x06")):
        with zipfile.ZipFile(path) as archive:
            for info in archive.infolist():
                if not info.is_dir():
                    with archive.open(info) as member:
                        yield info.filename, member.read(HEAD)
    elif head.startswith(b"\x28\xb5\x2f\xfd"):
        with subprocess.Popen(["zstd", "-dqc", "--", str(path)], stdout=subprocess.PIPE) as process:
            with tarfile.open(fileobj=process.stdout, mode="r|") as tar:
                yield from _tar_members(tar)
    elif head.startswith((b"\x1f\x8b", b"\xfd7zXZ\x00", b"BZh")) or head[257:262] == b"ustar":
        try:
            with tarfile.open(path, mode="r|*") as tar:
                yield from _tar_members(tar)
        except tarfile.ReadError as error:
            raise Unreadable(f"a compressed file that is not a tar archive ({error})") from error
    elif head.startswith((b"7z\xbc\xaf\x27\x1c", b"Rar!")):
        raise Unreadable("a 7z or rar archive, which this check cannot read")
    else:
        yield "", head


def binaries(path):
    """[(name, kind)] of the binaries in the download at `path`, names relative to the archive's one top
    directory when it has one (so that an entry of the list holds across versions)."""
    names, found = [], []
    for name, head in members(path):
        while name.startswith("./"):
            name = name[2:]
        names.append(name)
        what = kind(head)
        if what:
            found.append((name, what))
    tops = {name.split("/", 1)[0] for name in names}
    if len(tops) == 1 and all("/" in name for name in names):
        cut = len(next(iter(tops))) + 1
        found = [(name[cut:], what) for name, what in found]
    return found


# ---------------------------------------------------------------------------- the list

def parse_exceptions(text):
    """(entries, problems) of the text of binary-exceptions.txt."""
    entries, problems, section, seen = [], [], None, set()
    for number, line in enumerate(text.splitlines(), 1):
        line = line.strip()
        if not line or line.startswith("#"):
            continue
        where = f"{EXCEPTIONS}:{number}"
        if line.startswith("["):
            section = line.strip("[]")
            if section not in SECTIONS:
                problems.append(f"{where}: unknown section `{line}`; the sections are {', '.join(SECTIONS)}")
            continue
        fields = [field.strip() for field in line.split("|")]
        if section not in SECTIONS or len(fields) != 3 or not all(fields):
            problems.append(f"{where}: an entry is `package | path | reason`, under [to-migrate] or [unused]")
            continue
        package, path, reason = fields
        if (package, path) in seen:
            problems.append(f"{where}: {package} | {path} is listed twice")
        seen.add((package, path))
        entries.append(Exception_(section, package, path.rstrip("/"), reason))
    return entries, problems


def covers(pattern, name):
    """Whether the entry path `pattern` names the file `name`: the file itself or a directory above it, `*` within
    one segment; `.` is the whole download."""
    if pattern == ".":
        return True
    wanted, given = pattern.split("/"), name.split("/")
    return len(given) >= len(wanted) and all(fnmatch.fnmatchcase(g, w) for g, w in zip(given, wanted))


def unexcused(package, found, entries):
    mine = [entry.path for entry in entries if entry.package == package]
    return [(name, what) for name, what in found if not any(covers(path, name) for path in mine)]


# ---------------------------------------------------------------------------- descriptors

def lua(mode, path):
    out = subprocess.run([os.environ.get("LUA", "lua5.4"), str(XPM), mode, str(path)], check=True,
                         capture_output=True, text=True).stdout
    return [line.split("\t") for line in out.splitlines() if line]


def identity(namespace, name):
    if namespace and name.startswith(namespace + "."):
        name = name[len(namespace) + 1:]
    return f"{namespace}.{name}" if namespace else name


def downloads(path):
    return [Download(identity(namespace, name), platform, version, arch, sha256, url, cn)
            for namespace, name, platform, version, arch, sha256, url, cn in lua("downloads", path)]


def at_revision(revision, path, root=ROOT):
    """The text of `path` at `revision`, or None when it had no such file."""
    result = subprocess.run(["git", "-C", str(root), "show", f"{revision}:{path}"], capture_output=True, text=True)
    return result.stdout if result.returncode == 0 else None


def known_digests(revision, path, root=ROOT):
    """The sha256 of every download the descriptor stated at `revision`."""
    text = at_revision(revision, path.relative_to(root).as_posix(), root)
    if text is None:
        return set()
    with tempfile.TemporaryDirectory() as directory:
        old = Path(directory) / path.name
        old.write_text(text, encoding="utf-8")
        try:
            return {item.sha256 for item in downloads(old) if item.sha256}
        except subprocess.CalledProcessError:
            return set()


def descriptors(pkgs, root=ROOT):
    if pkgs is None or pkgs.strip() == "__ALL__":
        return sorted(root.glob("pkgs/*/*.lua"))
    return [root / p for p in pkgs.split() if (root / p).is_file()]


def fetch(item, target):
    """Download `item` to `target` and hold it to its sha256."""
    failures = []
    for url in filter(None, (item.url, item.cn)):
        for attempt in range(3):
            try:
                request = urllib.request.Request(url, headers={"User-Agent": "mcpp-index-ci"})
                digest = hashlib.sha256()
                with urllib.request.urlopen(request, timeout=120) as response, open(target, "wb") as out:
                    while chunk := response.read(1 << 20):
                        digest.update(chunk)
                        out.write(chunk)
                if item.sha256 and digest.hexdigest() != item.sha256:
                    failures.append(f"{url}: sha256 is {digest.hexdigest()}, the descriptor states {item.sha256}")
                    break
                return
            except OSError as error:
                failures.append(f"{url}: {error}")
                time.sleep(5 * (attempt + 1))
    raise Unreadable("; ".join(failures) or "the entry names no url")


# ---------------------------------------------------------------------------- commands

def summarise(found, limit=12):
    """The files of `found` as lines, one a directory when a directory holds many."""
    by_directory = {}
    for name, what in found:
        by_directory.setdefault(name.rsplit("/", 1)[0] if "/" in name else ".", []).append((name, what))
    lines = []
    for directory, files in sorted(by_directory.items()):
        if len(files) <= 2:
            lines += [f"{name or '(the download itself)'} ({what})" for name, what in files]
        else:
            kinds = ", ".join(sorted({what for _, what in files}))
            lines.append(f"{directory}/ ({len(files)} files: {kinds})")
    return lines[:limit] + ([f"... and {len(lines) - limit} more"] if len(lines) > limit else [])


def scan(paths, entries, base, root=ROOT, get=fetch):
    """The report of the descriptors `paths`."""
    report = {"downloads": 0, "unchanged": 0, "findings": [], "excused": [], "errors": []}
    seen = set()
    for path in paths:
        relative = path.relative_to(root).as_posix()
        known = known_digests(base, path, root) if base else set()
        for item in downloads(path):
            key = (item.package, item.sha256 or item.url)
            if key in seen:
                continue
            seen.add(key)
            if item.sha256 and item.sha256 in known:
                report["unchanged"] += 1
                continue
            where = {"package": item.package, "path": relative, "version": item.version,
                     "platform": item.platform, "url": item.url}
            with tempfile.TemporaryDirectory() as directory:
                target = Path(directory) / "download"
                try:
                    get(item, target)
                    found = binaries(target)
                except (Unreadable, OSError, tarfile.TarError, zipfile.BadZipFile) as error:
                    report["errors"].append({**where, "error": str(error)})
                    continue
            report["downloads"] += 1
            left = unexcused(item.package, found, entries)
            if left:
                report["findings"].append({**where, "count": len(left), "files": summarise(left)})
            elif found:
                report["excused"].append({**where, "count": len(found)})
    return report


def render(report):
    lines = [f"Binary check: {report['downloads']} downloads read, {report['unchanged']} unchanged and not read."]
    for item in report["excused"]:
        lines.append(f"- {item['package']} {item['version']} ({item['platform']}): {item['count']} binaries, "
                     f"all in {EXCEPTIONS}")
    for item in report["findings"]:
        lines.append(f"- **{item['package']} {item['version']} ({item['platform']}): {item['count']} binaries "
                     f"not listed** in `{item['url']}`")
        lines += [f"  - `{name}`" for name in item["files"]]
    for item in report["errors"]:
        lines.append(f"- **{item['package']} {item['version']} ({item['platform']}): not read**: {item['error']}")
    if report["findings"]:
        lines.append("A binary a package links, deploys or runs is published by xim and bound here "
                     "(docs/specs/distribution-policy.md, M2 and M3). One no build of the package reads is listed "
                     f"under [unused] in {EXCEPTIONS}, with the reason.")
    return "\n".join(lines)


def check_exceptions(text, base_text, root=ROOT):
    entries, problems = parse_exceptions(text)
    for package in sorted({entry.package for entry in entries}):
        namespace, _, name = package.rpartition(".")
        candidates = [*root.glob(f"pkgs/*/{name}.lua"), *root.glob(f"pkgs/*/{package}.lua")]
        if not any(identity(*lua("references", path)[0][1:3]) == package for path in candidates):
            problems.append(f"{EXCEPTIONS}: `{package}` is no package of this index")
    if base_text is not None:
        before = {(e.package, e.path) for e in parse_exceptions(base_text)[0] if e.section == "to-migrate"}
        for entry in entries:
            if entry.section == "to-migrate" and (entry.package, entry.path) not in before:
                problems.append(f"{EXCEPTIONS}: [to-migrate] only shrinks; `{entry.package} | {entry.path}` is new. "
                                "Publish the binary with xim and bind it.")
    return problems


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("command", choices=("scan", "exceptions"))
    parser.add_argument("--pkgs")
    parser.add_argument("--base")
    parser.add_argument("--report", type=Path)
    args = parser.parse_args(argv)

    text = (ROOT / EXCEPTIONS).read_text(encoding="utf-8")
    if args.command == "exceptions":
        base_text = at_revision(args.base, EXCEPTIONS) if args.base else None
        problems = check_exceptions(text, base_text)
        for problem in problems:
            print(f"::error::{problem}")
        print(f"{len(problems)} problem(s) in {EXCEPTIONS}")
        return 1 if problems else 0

    entries, problems = parse_exceptions(text)
    if problems:
        print("\n".join(f"::error::{problem}" for problem in problems))
        return 1
    report = scan(descriptors(args.pkgs), entries, args.base)
    output = render(report)
    print(output)
    if args.report:
        args.report.write_text(json.dumps(report, indent=2), encoding="utf-8")
    if os.environ.get("GITHUB_STEP_SUMMARY"):
        with open(os.environ["GITHUB_STEP_SUMMARY"], "a", encoding="utf-8") as summary:
            summary.write(output + "\n")
    return 1 if report["findings"] or report["errors"] else 0


if __name__ == "__main__":
    sys.exit(main())
