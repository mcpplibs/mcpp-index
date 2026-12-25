#!/usr/bin/env python3
"""The steps of .github/workflows/prebuilt.yml that are not an mcpp command (docs/prebuilt.md).

  try_prebuilt.py plan --package <namespace.name@version> [--as <xim name>] --xim <xim-pkgindex> --out <dir>
          [--systems <list>] [--no-native] [--no-images] [--member <name>] [--revision <n>]
      What the run makes: the package's name in the xim index, the legs of each system, the test member that
      uses it, and the descriptor with the `mcpp_prebuilt` line (written to <dir>, with the change as a patch).
      Prints the plan as `key=value` lines for a workflow. Needs lua.

  try_prebuilt.py use --package ... --as ... --member ... --descriptor <patched> --archive <file>
          --triple <leg> [--mcpp <mcpp>] [--toolchains <list>] [--target <triple>]
      The index's own test member of the package, asked `try-prebuilt`, built and run against the archive,
      which is placed in the store where a fetch of `xim:<as>@<version>` finds it: with the oldest toolchain
      the leg's range allows and with the newest the index is tested with. Fails unless each build takes the
      package.
"""
import argparse
import difflib
import json
import os
import re
import shutil
import subprocess
import sys
import tarfile
import tempfile
import tomllib
import zipfile
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import check_prebuilt  # noqa: E402

ROOT = check_prebuilt.ROOT

# system -> (the runner, the triple of its library, the systems' word in an asset's name, the architecture)
SYSTEMS = {
    "linux-x86_64": ("ubuntu-latest", "x86_64-linux-gnu", "linux", "x86_64"),
    "linux-aarch64": ("ubuntu-24.04-arm", "aarch64-linux-gnu", "linux", "aarch64"),
    "macos-aarch64": ("macos-15", "aarch64-macos", "macos", "aarch64"),
    "windows-x86_64": ("windows-latest", "x86_64-windows-msvc", "windows", "x86_64"),
}

# The toolchains a consumer is tried with, by the word of the system: the oldest the range of the leg allows
# is taken from the first list, in its order, and every one of the second, the newest the index is tested
# with, is added. `default` is mcpp's own choice on that machine.
TOOLCHAINS = {
    "linux": (("gcc@15.1.0", "gcc@16.1.0"), ("gcc@16.1.0", "llvm@23.1.3")),
    "macos": (("llvm@20.1.7", "llvm@22.1.8", "llvm@23.1.3"), ("llvm@23.1.3",)),
    "windows": ((), ("default",)),
}


def split_package(text):
    """(namespace, name, version) of `namespace.name@version`; `compat` where no namespace is written."""
    match = re.fullmatch(r"([a-z0-9][a-z0-9_-]*(?:\.[a-z0-9][a-z0-9_-]*)*)@([0-9A-Za-z][0-9A-Za-z._+-]*)", text)
    if not match:
        raise SystemExit(f"--package: `{text}` is not `<namespace>.<name>@<version>`")
    qualified, version = match.groups()
    namespace, _, name = qualified.rpartition(".")
    return namespace or "compat", name, version


def descriptor_of(namespace, name, root=ROOT):
    """The descriptor of the package in this checkout."""
    qualified = f"{namespace}.{name}"
    for path in sorted(root.glob("pkgs/*/*.lua")):
        text = path.read_text(encoding="utf-8")
        stated = re.search(r'^\s*name\s*=\s*"([^"]+)"', text, re.M)
        space = re.search(r'^\s*namespace\s*=\s*"([^"]+)"', text, re.M)
        if not stated:
            continue
        found = stated.group(1)
        if found == qualified or (found == name and space and space.group(1) == namespace):
            return path
    raise SystemExit(f"no descriptor of {qualified} under pkgs/")


def xim_name(name, xim):
    """The library's name in the xim index, `-dev` where another package holds it."""
    taken = xim / "pkgs" / name[0] / f"{name}.lua"
    if taken.is_file() and "xim.pkgindex.library" not in taken.read_text(encoding="utf-8"):
        return f"{name}-dev"
    return name


def depends_on(manifest, identity):
    data = tomllib.loads(manifest.read_text(encoding="utf-8"))
    namespace, _, name = identity.rpartition(".")
    for table in [data] + list(data.get("target", {}).values()):
        for key in ("dependencies", "dev-dependencies"):
            entries = table.get(key, {})
            if identity in entries or name in entries.get(namespace, {}):
                return True
            # `compat.zlib = "1"` written flat is `entries["compat"]["zlib"]`, and `zlib` alone is compat's.
            if namespace == "compat" and isinstance(entries.get(name), (str, dict)):
                return True
    return False


def member_of(namespace, name, wanted=None, root=ROOT):
    """The test member that uses the package: the one named after it, else the first that depends on it."""
    identity = f"{namespace}.{name}"
    members = sorted(p.parent for p in root.glob("tests/members/*/mcpp.toml"))
    users = [m.name for m in members if depends_on(m / "mcpp.toml", identity)]
    if wanted:
        if wanted not in users:
            raise SystemExit(f"tests/members/{wanted} does not depend on {identity}")
        return wanted
    if name in users:
        return name
    if not users:
        raise SystemExit(f"no test member depends on {identity}: add one before the package is made")
    return users[0]


def with_line(text, version, reference):
    """The descriptor with `mcpp_prebuilt = "<reference>"` in every entry of `version` that is written out."""
    opening = re.compile(r'^(?P<indent>[ \t]*)\["%s"\][ \t]*=[ \t]*\{(?P<rest>.*)$' % re.escape(version), re.M)

    def add(match):
        indent, rest = match.group("indent"), match.group("rest")
        head = f'{indent}["{version}"] = {{'
        if rest.strip().startswith("ref"):
            return match.group(0)
        if rest.strip():
            return f'{head} mcpp_prebuilt = "{reference}",{rest}'
        return f'{head}\n{indent}    mcpp_prebuilt = "{reference}",'

    out, count = opening.subn(add, text)
    if not count or out == text:
        raise SystemExit(f"the descriptor has no entry written out for {version}")
    return out


def with_try_prebuilt(text, identity, root=ROOT):
    """The member's manifest with `try-prebuilt = true` on its dependency on `identity`."""
    namespace, _, name = identity.rpartition(".")
    keys = [re.escape(identity), re.escape(name)]
    entry = re.compile(r'^(?P<head>[ \t]*(?:%s)[ \t]*=[ \t]*)(?P<value>"[^"]*"|\{.*\})(?P<tail>[ \t]*(?:#.*)?)$'
                       % "|".join(keys))
    section, out, count = "", [], 0
    for line in text.splitlines():
        header = re.match(r"^\s*\[+(.*?)\]+\s*(?:#.*)?$", line)
        if header:
            section = header.group(1)
        match = entry.match(line)
        dependencies = re.search(r"(?:^|\.)(?:dev-)?dependencies(?:\.(?P<namespace>.+))?$", section)
        if match and dependencies:
            written = match.group("head").split("=")[0].strip()
            under = dependencies.group("namespace")
            qualified = f"{under}.{written}" if under else written if "." in written else f"compat.{written}"
            if qualified == identity:
                value = match.group("value")
                value = (f"{{ version = {value}, try-prebuilt = true }}" if value.startswith('"')
                         else "{ try-prebuilt = true, " + value[1:].lstrip())
                line = match.group("head") + value + match.group("tail")
                count += 1
        out.append(line)
    result = "\n".join(out) + "\n"
    if not count:
        raise SystemExit(f"the member writes its dependency on {identity} in a form this script does not rewrite")
    tomllib.loads(result)
    return result


def allows(toolchain, requires):
    """Whether a consumer with `toolchain` meets the floor `requires` states for its standard library."""
    family, _, version = toolchain.partition("@")
    library = {"gcc": "libstdc++", "llvm": "libc++"}.get(family)
    for stated in requires:
        match = re.match(r"%s >=(\d+)" % re.escape(library or "-"), stated)
        if match and int(version.split(".")[0]) < int(match.group(1)):
            return False
    return True


def toolchains_for(system, requires):
    """The toolchains the consumers of a leg of `system` are built with, oldest first."""
    oldest, newest = TOOLCHAINS[system]
    first = [t for t in oldest if allows(t, requires)][:1]
    return list(dict.fromkeys(first + [t for t in newest if allows(t, requires)]))


def requirements(directory, triple):
    """`requires` of the leg of `triple` in the package unpacked at `directory`; none where it has no such leg."""
    manifest = tomllib.loads((directory / "mcpp.toml").read_text(encoding="utf-8"))
    for leg, stated in manifest.get("distribution", {}).get("legs", {}).items():
        if leg == triple or leg.startswith(triple + "/"):
            return stated.get("requires", [])
    return []


def make_plan(args, root=ROOT):
    namespace, name, version = split_package(args.package)
    descriptor = descriptor_of(namespace, name, root)
    published = args.as_name or xim_name(name, args.xim)
    member = member_of(namespace, name, args.member, root)
    reference = f"xim:{published}@{version}"

    relative = descriptor.relative_to(root).as_posix()
    before = descriptor.read_text(encoding="utf-8")
    after = with_line(before, version, reference)
    args.out.mkdir(parents=True, exist_ok=True)
    patched = args.out / descriptor.name
    patched.write_text(after, encoding="utf-8")
    said = [line for line in check_prebuilt.lua("prebuilts", patched) if line[3] == version and line[4] == reference]
    if not said:
        raise SystemExit(f"{relative}: the line was written where the index does not read it")
    patch = "".join(difflib.unified_diff(before.splitlines(True), after.splitlines(True),
                                         f"a/{relative}", f"b/{relative}"))
    (args.out / "line.patch").write_text(patch, encoding="utf-8")

    systems = args.systems.split()
    unknown = [s for s in systems if s not in SYSTEMS]
    if unknown or not systems:
        raise SystemExit(f"--systems takes words of: {' '.join(SYSTEMS)}")
    if not (args.native or args.images):
        raise SystemExit("neither a library of a system nor images: there is nothing to pack")
    if args.revision and not re.fullmatch(r"[1-9][0-9]*", args.revision):
        raise SystemExit("--revision is a number from 1")
    # A release of xlings-res is never replaced: a package made again for a version already published
    # goes under `<version>-r<N>` (xim-pkgindex docs/11-official-resources.md).
    release = f"{version}-r{args.revision}" if args.revision else version
    rows = []
    for system in systems:
        runner, triple, word, arch = SYSTEMS[system]
        asset = f"{published}-{release}-{word}-{arch}" if args.native else f"{published}-{release}-openkal-{arch}"
        rows.append({"system": system, "runner": runner, "triple": triple if args.native else "",
                     "arch": arch, "asset": asset})
    return {
        "name": published,
        "version": version,
        "release": release,
        "member": member,
        "descriptor": relative,
        "matrix": json.dumps({"include": rows}, separators=(",", ":")),
        "archs": " ".join(sorted({row["arch"] for row in rows})),
    }


def unpack(archive, directory):
    """The one directory an archive of `mcpp pack` holds, at `directory`."""
    with tempfile.TemporaryDirectory(dir=directory.parent) as scratch:
        if archive.suffix == ".zip":
            with zipfile.ZipFile(archive) as z:
                z.extractall(scratch)
        else:
            with tarfile.open(archive) as t:
                t.extractall(scratch, filter="data")
        entries = list(Path(scratch).iterdir())
        if len(entries) != 1 or not entries[0].is_dir():
            raise SystemExit(f"{archive.name} does not hold one directory")
        shutil.rmtree(directory, ignore_errors=True)
        entries[0].rename(directory)


def use(args, root=ROOT):
    namespace, name, version = split_package(args.package)
    identity = f"{namespace}.{name}"
    home = Path(os.environ.get("MCPP_HOME") or Path.home() / ".mcpp")
    store = home / "registry" / "data" / "xpkgs" / f"xim-x-{args.as_name}" / version
    store.parent.mkdir(parents=True, exist_ok=True)
    unpack(args.archive.resolve(), store)

    with tempfile.TemporaryDirectory(prefix="try-prebuilt-") as scratch:
        index = Path(scratch) / "index"
        shutil.copytree(root, index, ignore=shutil.ignore_patterns(".git", "target", ".mcpp", "__pycache__"))
        relative = descriptor_of(namespace, name, index).relative_to(index)
        shutil.copyfile(args.descriptor, index / relative)
        manifest = index / "tests" / "members" / args.member / "mcpp.toml"
        manifest.write_text(with_try_prebuilt(manifest.read_text(encoding="utf-8"), identity), encoding="utf-8")

        word = SYSTEMS[args.system][2]
        chosen = args.toolchains.split() or toolchains_for(word, requirements(store, args.triple))
        if not chosen:
            raise SystemExit(f"{identity} {version}: no listed toolchain meets {requirements(store, args.triple)}; "
                             "name one with --toolchains")
        for toolchain in chosen:
            build(args, index, identity, toolchain)


def build(args, index, identity, toolchain):
    namespace, name, version = split_package(args.package)
    command = [args.mcpp, "test", "-p", args.member]
    if toolchain != "default":
        command += ["--toolchain", toolchain]
    if args.target:
        command += ["--target", args.target]
    print("$ " + " ".join(command), flush=True)
    run = subprocess.run(command, cwd=index, capture_output=True, text=True, encoding="utf-8", errors="replace")
    said = run.stdout + run.stderr
    print(said, flush=True)
    if run.returncode:
        raise SystemExit(f"{identity} {version}: the member failed with the package (status {run.returncode})")
    plain = re.sub(r"\x1b\[[0-9;]*m", "", said)
    taken = re.search(r"^\s*Prebuilt\s+%s\s+%s\b.*$" % (re.escape(name), re.escape(version)), plain, re.M)
    if not taken:
        reason = re.search(r"^\s*Source\s+%s\s+%s\b.*$" % (re.escape(name), re.escape(version)), plain, re.M)
        raise SystemExit(f"{identity} {version}: the build did not take the package: "
                         f"{reason.group(0).strip() if reason else 'the build output names no form for it'}")
    print(f"{toolchain}: {taken.group(0).strip()}", flush=True)
    # The next build plans from nothing: what a build directory decided is not asked again.
    shutil.rmtree(index / "target", ignore_errors=True)


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("command", choices=("plan", "use"))
    parser.add_argument("--package", required=True)
    parser.add_argument("--as", dest="as_name", default="", help="the package's name in the xim index")
    parser.add_argument("--member", default="")
    parser.add_argument("--revision", default="")
    parser.add_argument("--xim", type=Path)
    parser.add_argument("--out", type=Path)
    parser.add_argument("--systems", default=" ".join(SYSTEMS))
    parser.add_argument("--no-native", dest="native", action="store_false")
    parser.add_argument("--no-images", dest="images", action="store_false")
    parser.add_argument("--descriptor", type=Path)
    parser.add_argument("--archive", type=Path)
    parser.add_argument("--mcpp", default=os.environ.get("MCPP", "mcpp"))
    parser.add_argument("--toolchains", default="", help="instead of the listed ones")
    parser.add_argument("--system", default="linux-x86_64", choices=tuple(SYSTEMS))
    parser.add_argument("--triple", default="", help="the leg whose range chooses the oldest toolchain")
    parser.add_argument("--target", default="")
    args = parser.parse_args(argv)

    if args.command == "plan":
        if not args.xim or not (args.xim / "pkgs").is_dir() or not args.out:
            parser.error("plan needs --xim (a checkout of openxlings/xim-pkgindex) and --out")
        for key, value in make_plan(args).items():
            print(f"{key}={value}")
    else:
        if not (args.as_name and args.member and args.descriptor and args.archive):
            parser.error("use needs --as, --member, --descriptor and --archive")
        use(args)
    return 0


if __name__ == "__main__":
    sys.exit(main())
