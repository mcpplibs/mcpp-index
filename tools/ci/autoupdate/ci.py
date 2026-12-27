#!/usr/bin/env python3
"""Real updater integration: full declaration coverage and candidate consumers."""

from __future__ import annotations

import argparse
import json
import os
import re
import shutil
import subprocess
import sys
import tomllib
from pathlib import Path

from xpkgindex_update.manifest import inventory, package_info, version_blocks

ROOT = Path(__file__).resolve().parents[3]
# The index's reading of a descriptor's xpm table, beside this file's tree.
XPM = Path(__file__).resolve().parents[1] / "xpm.lua"


def base_descriptors(base: str) -> set[str]:
    files = subprocess.check_output(
        ["git", "ls-tree", "-r", "--name-only", base, "--", "pkgs"], cwd=ROOT, text=True)
    return {name for name in files.splitlines() if name.endswith(".lua")}


def moved_descriptors(base: str) -> dict[str, str]:
    """New path -> old path of the descriptors git sees as renamed since `base`.

    A descriptor's identity is what it declares, not where its file is: a move
    (the official packages into pkgs/mcpp/, docs/build-plugins.md) keeps every
    published version, and is audited against the file it came from."""
    out = subprocess.check_output(
        ["git", "diff", "--name-status", "-M", "--diff-filter=R", base, "HEAD", "--", "pkgs"],
        cwd=ROOT, text=True)
    moved = {}
    for line in out.splitlines():
        _status, old, new = line.split("\t")
        if old.endswith(".lua") and new.endswith(".lua"):
            moved[new] = old
    return moved


def versioned_by_mwrap(info: dict) -> bool:
    """A descriptor whose versions move with mcpplibs/mwrap's pins, not with the update bot: the compat packages the
    collection needs (written there, mirrored in pkgs/mwrap-compat/) and the collection's own package."""
    return info["path"].startswith("pkgs/mwrap-compat/") or info["id"] == "mcpplibs:mwrap"


def not_installing(info: dict) -> str | None:
    """Why none of a package's versions installs, where tests/data/versions-not-installing.tsv says it of each of them:
    its upstream is gone, and there is none to ask for a newer version. None where one installs."""
    table = ROOT / "tests" / "data" / "versions-not-installing.tsv"
    lines = table.read_text(encoding="utf-8").splitlines() if table.is_file() else []
    why = {fields[1]: fields[2] for fields in (line.split("\t") for line in lines if line and not line.startswith("#"))}
    name = info["id"].replace(":", ".", 1)
    versions = {f"{name}@{version}" for platform in info["platforms"].values() for version in platform["entries"]
                if version != "latest"}
    return next(iter(why[v] for v in sorted(versions)), None) if versions and versions <= why.keys() else None


def immutable_commit_snapshot(info: dict) -> bool:
    """Commit archives have no release-version substitution to automate."""
    urls = []
    for platform in info["platforms"].values():
        for value in platform["entries"].values():
            if value.kind != "table":
                return False
            entry = value.table()
            if "ref" in entry:
                continue
            # Inspect only the URL: revision/floor are valid numeric Lua
            # fields that the updater's general plain() conversion rejects.
            url = entry.get("url")
            if url is not None and url.kind == "table":
                url = url.table().get("GLOBAL")
            if url is None or url.kind != "string":
                return False
            urls.append(url.string())
    return bool(urls) and all(re.fullmatch(
        r"https://github\.com/[^/]+/[^/]+/archive/[0-9a-fA-F]{40}(?:[0-9a-fA-F]{24})?\.(?:tar\.gz|zip)",
        url) for url in urls)


# A version's value as Lua evaluates it, keyed (platform, version): what a
# version names when its text was written differently -- a table that moved
# from a local variable into place, a platform that now refers to another
# (`macosx = { ref = "linux" }`) -- and named the same payload. tools/ci/xpm.lua
# runs nothing but the descriptor's top level, in a sandbox where `import`
# answers stubs, and resolves platform references as the installer does.
def evaluated_versions(text: str) -> dict[tuple[str, str], str] | None:
    """Every (platform, key) of a descriptor and its value as Lua evaluates
    it; None where no Lua interpreter is installed."""
    lua = shutil.which("lua5.4") or shutil.which("lua")
    if not lua:
        return None
    import tempfile
    with tempfile.TemporaryDirectory() as directory:
        descriptor = Path(directory) / "descriptor.lua"
        descriptor.write_text(text, encoding="utf-8")
        run = subprocess.run([lua, str(XPM), "values", str(descriptor)],
                             capture_output=True, text=True)
    if run.returncode != 0:
        return None
    out = {}
    for line in run.stdout.splitlines():
        plat, version, value = line.split("\t", 2)
        out[(plat, version)] = value
    return out


# `mcpp_prebuilt = "xim:<name>@<version>"` in a version's table: where prebuilt libraries of that version are
# (docs/prebuilt.md). It names no part of the version's own archive, so it is stated, changed and taken away
# without a `revision`, which would have every user fetch the same sources again.
PREBUILT = re.compile(r"""\s*\bmcpp_prebuilt\s*=\s*(?:"[^"\n]*"|'[^'\n]*')\s*,?""")


def audit(base: str, output: Path):
    records = []
    manual = []
    previous = base_descriptors(base)
    infos = inventory(ROOT)
    moved = moved_descriptors(base)
    current = {info["path"]: info["id"] for info in infos}
    # The client rewrite is too large for Git to detect the namespace move.
    old_path = "pkgs/compat/libmysqlclient.lua"
    new_path = "pkgs/w/wellwei.libmysqlclient.lua"
    if (old_path in previous and old_path not in current and new_path not in previous
            and current.get(new_path) == "wellwei:libmysqlclient"):
        moved[new_path] = old_path
    removed = previous - current.keys() - set(moved.values())
    if removed:
        raise RuntimeError(f"existing descriptors removed: {sorted(removed)}")
    for info in infos:
        origin = moved.get(info["path"], info["path"])
        if origin in previous:
            before = PREBUILT.sub("", subprocess.check_output(["git", "show", f"{base}:{origin}"], cwd=ROOT).decode())
            after = PREBUILT.sub("", info["text"])
            # `revision` exists to replace a payload under an unchanged
            # version, so it must be allowed to change that version block.
            # Applying the updater's byte-for-byte append-only guard here would
            # reject every packaging fix; audit the invariants this workflow
            # owns instead.
            old = version_blocks(before)
            new = version_blocks(after)
            # Text compared first; where it differs, the values Lua evaluates
            # decide, so a version rewritten in place that names the same table
            # is not a change (mcpp reads `revision' only from a table written
            # in place, and the index rewrote the others to that form).
            evaluated_old = evaluated_new = None
            for plat, entries in old.items():
                if not set(entries) <= set(new.get(plat, {})):
                    raise RuntimeError(f"existing version removed: {info['id']} {plat}")
                if list(entries) != [key for key in new[plat] if key in entries]:
                    raise RuntimeError(f"existing version order changed: {info['id']} {plat}")
                for version in entries:
                    old_entry = old[plat][version]
                    new_entry = new[plat][version]
                    old_revision = _literal_field(old_entry, "revision")
                    new_revision = _literal_field(new_entry, "revision")
                    if old_entry == new_entry:
                        continue
                    if evaluated_old is None:
                        evaluated_old = evaluated_versions(before) or {}
                        evaluated_new = evaluated_versions(after) or {}
                    if (plat, version) in evaluated_old and \
                            evaluated_old.get((plat, version)) == evaluated_new.get((plat, version)):
                        continue
                    if old_revision is None:
                        revision_advanced = new_revision is not None
                    else:
                        revision_advanced = (new_revision is not None
                                             and new_revision > old_revision)
                    if not revision_advanced:
                        if old_revision is not None and new_revision is not None:
                            raise RuntimeError(
                                f"existing version revision decreased: "
                                f"{info['id']} {plat}/{version}")
                        raise RuntimeError(
                            f"existing version changed without a revision bump: "
                            f"{info['id']} {plat}/{version}")
        if info["direct"]:
            if info["autoupdate"] is None:
                if versioned_by_mwrap(info):
                    manual.append({"id": info["id"], "path": info["path"],
                                   "reason": "versions move with mwrap's pins (mcpplibs/mwrap); the update bot does not change it"})
                    continue
                if gone := not_installing(info):
                    manual.append({"id": info["id"], "path": info["path"], "reason": gone})
                    continue
                if immutable_commit_snapshot(info):
                    manual.append({"id": info["id"], "path": info["path"],
                                   "reason": "immutable commit archive; update requires a reviewed source revision"})
                    continue
                raise RuntimeError(f"missing autoupdate: {info['id']}")
            records.append({k: info[k] for k in ("id", "path", "direct", "autoupdate")})
    output.write_text(json.dumps({"covered": len(records), "packages": records, "manual": manual}, indent=2))
    print(f"All {len(records)} updateable GitHub-direct descriptors declared; "
          f"{len(manual)} immutable snapshots require manual updates; all existing versions preserved.")


def _literal_field(source: str, name: str) -> int | None:
    """Read one integer from a literal version block without executing Lua."""
    match = re.search(rf"(?m)^\s*{re.escape(name)}\s*=\s*(\d+)\s*,?\s*$", source)
    return int(match.group(1)) if match else None


def selection(base: str, output: Path):
    changed = subprocess.check_output(["git", "diff", "--name-only", base, "HEAD", "--", "pkgs"], cwd=ROOT, text=True).splitlines()
    selected = [info["id"] for info in inventory(ROOT) if info["path"] in changed and info["autoupdate"]]
    output.write_text(selected[0] if len(selected) == 1 else "")


def names_platform(value, namespace: str, name: str) -> bool:
    """Whether a mcpp SPEC-013 platform reference (`"<name>@<version>"` or a
    table naming `name`) names the package."""
    spelled = value.split("@", 1)[0] if isinstance(value, str) else (
        value.get("name") if isinstance(value, dict) else None)
    return isinstance(spelled, str) and spelled in (name, f"{namespace}.{name}")


def platform_conditions(manifest: dict, namespace: str, name: str):
    """The `[target.<condition>]` tables (and `[host]`, condition None) whose
    `platform` names the package."""
    for condition, table in manifest.get("target", {}).items():
        if isinstance(table, dict) and names_platform(table.get("platform"), namespace, name):
            yield condition
    if names_platform(manifest.get("host", {}).get("platform"), namespace, name):
        yield None


# The tables of a manifest that name the packages it consumes. A test-only
# dependency (`[dev-dependencies]`, as the mtest adapters' projects state theirs) is
# a consumer as much as the others: without it a candidate has no job.
DEPENDENCY_TABLES = ("dependencies", "build-dependencies", "dev-dependencies")


def direct_member(identity: str) -> str | None:
    namespace, name = identity.split(":", 1)
    candidates = []
    def dependency_tables(table):
        for key, value in table.items():
            if not isinstance(value, dict):
                continue
            if key in DEPENDENCY_TABLES:
                yield value
            else:
                yield from dependency_tables(value)
    for category in ("members", "members/mwrap"):
        for path in (ROOT / "tests" / category).glob("*/mcpp.toml"):
            manifest = tomllib.loads(path.read_text(encoding="utf-8"))
            if any(True for _ in platform_conditions(manifest, namespace, name)):
                candidates.append((category, path.parent.name))
                continue
            for deps in dependency_tables(manifest):
                if names_dependency(deps, namespace, name):
                    candidates.append((category, path.parent.name))
                    break
    if not candidates:
        return None
    # A wrapper's dedicated consumer covers its current declared platforms;
    # old examples may intentionally be gated to just one OS or feature.
    return min(candidates, key=lambda value: (value[0] != "members/mwrap", len(value[1]), value[1]))[1]


def member_manifest(member: str) -> Path:
    for category in ("members/mwrap", "members"):
        path = ROOT / "tests" / category / member / "mcpp.toml"
        if path.is_file():
            return path
    raise FileNotFoundError(f"consumer manifest not found: {member}")


SPEC_KEYS = {"version", "path", "git", "branch", "tag", "rev", "features", "default-features",
             "optional", "host-module", "tools", "artifacts", "visibility", "linkage", "embed"}


def is_spec(value) -> bool:
    """A dependency's specification, as opposed to the table of a namespace below it: a version
    string, or a table of a specification's keys (`mcpplibs.mtest.capi = "0.2.0"` makes
    `mcpplibs.mtest` the table `{capi = "0.2.0"}`, which names no dependency)."""
    return isinstance(value, str) or (isinstance(value, dict) and bool(SPEC_KEYS & value.keys()))


def names_dependency(deps: dict, namespace: str, name: str) -> bool:
    nested = deps
    for part in namespace.split("."):
        nested = nested.get(part, {}) if isinstance(nested, dict) else {}
    return (is_spec(deps.get(f"{namespace}.{name}"))
            or is_spec(deps.get(namespace, {}).get(name) if isinstance(deps.get(namespace), dict) else None)
            or (isinstance(nested, dict) and is_spec(nested.get(name))))


# The runner platforms, by the spelling a member's `cfg(os = ...)` uses.
_CFG_PLATFORMS = {"linux": "linux", "macos": "macosx", "windows": "windows"}


def member_platforms(member: str, identity: str) -> set[str]:
    """The runner platforms on which `member` builds `identity`.

    A member that names the package unconditionally builds it everywhere. One
    that names it under `[target.'cfg(...)']` builds it only where the condition
    holds, and a lockfile proves a candidate only where it was built: mcpp locks
    what the host resolves, so a platform package asked of another platform's
    runner is a job that can only fail. A condition naming one operating system
    (`os = "linux"`, `os = "macos"`, `windows`) selects that runner; any other
    condition (an environment, an architecture, a family) selects none, because
    no runner here builds for it and the package is measured by its own
    repository on that target.
    """
    namespace, name = identity.split(":", 1)
    manifest = tomllib.loads(member_manifest(member).read_text(encoding="utf-8"))
    platforms: set[str] = set()
    if any(names_dependency(manifest.get(key, {}), namespace, name)
           for key in DEPENDENCY_TABLES):
        platforms |= set(_CFG_PLATFORMS.values())
    for condition, table in manifest.get("target", {}).items():
        if not any(names_dependency(table.get(key, {}), namespace, name)
                   for key in DEPENDENCY_TABLES):
            continue
        platforms |= condition_platforms(condition)
    # A platform the member selects (mcpp SPEC-013): under `[host]` on every
    # runner, under `[target.<condition>]` where the condition names a system.
    for condition in platform_conditions(manifest, namespace, name):
        platforms |= set(_CFG_PLATFORMS.values()) if condition is None else condition_platforms(condition)
    platforms.discard("")
    return platforms


def condition_platforms(condition: str) -> set[str]:
    """The runner platforms a `cfg(...)` naming operating systems selects:
    `os = "linux"`, `windows`, or `any(...)` of those; any other condition
    selects none."""
    text = condition.strip()
    inner = re.fullmatch(r'cfg\(\s*any\(\s*(.*?)\s*\)\s*\)', text)
    parts = [p.strip() for p in inner.group(1).split(",")] if inner else [text[4:-1].strip()] if text.startswith("cfg(") and text.endswith(")") else []
    out: set[str] = set()
    for part in parts:
        spelled = re.fullmatch(r'(?:os\s*=\s*"(\w+)"|(windows|linux|macos))', part)
        if not spelled:
            return set()
        out.add(_CFG_PLATFORMS.get(spelled.group(1) or spelled.group(2), ""))
    return out


def version_key(version: str) -> tuple:
    """A dotted version's order: its numeric parts as numbers, any other part
    after them as text (`0.10.0` after `0.9.0`)."""
    return tuple((0, int(p), "") if p.isdigit() else (1, 0, p) for p in re.split(r"[.+-]", version))


def newest(versions: set[str]) -> str:
    return max(versions, key=version_key)


def candidate_toolchains(record: dict, platform: str):
    if platform != "linux":
        return ("default",)
    # The Linux LLVM runner uses libc++. A static library requiring
    # libstdc++ is covered by the default runner, as in workspace validation.
    if record.get("path"):
        package = package_info(ROOT / record["path"], ROOT)["package"]
        mcpp = package.get("mcpp")
        linux = mcpp.fields.get("linux") if mcpp else None
        requires = linux.fields.get("requires") if linux else None
        if requires and any(item.value == "mcpp:c++-abi=libstdc++" for item in requires.fields.values()):
            return ("default",)
    return ("default", "llvm")


def matrix(plan: Path, output: Path, base: str):
    build_plan = json.loads(plan.read_text(encoding="utf-8"))
    # A normal bump PR already contains its candidate, so discovery says up-to-date.
    # Derive added versions from the actual diff and test those exact published entries.
    if base:
        previous = base_descriptors(base)
        for info in inventory(ROOT):
            if info["path"] not in previous:
                continue  # New descriptors are covered by ordinary consumer validation.
            old_text = subprocess.check_output(["git", "show", f"{base}:{info['path']}"], cwd=ROOT).decode()
            old = version_blocks(old_text)
            new = version_blocks(info["text"])
            added = {v for plat, entries in new.items() for v in entries if v not in old.get(plat, {})}
            if not added:
                continue
            # A change that adds several releases of one package (two releases cut
            # while its pull request was open) is proven at the newest: the one
            # consumers are moved to, and whose archive the older ones precede.
            candidate = newest(added)
            assets = []
            for plat, platform in info["platforms"].items():
                if candidate not in platform["entries"]:
                    raise RuntimeError("candidate missing on a platform")
                entry = platform["entries"][candidate].plain()
                urls = entry["url"] if isinstance(entry["url"], dict) else {"GLOBAL": entry["url"]}
                assets.append({"platform": plat, "resources": {k: {"url": v, "sha256": entry["sha256"]} for k, v in urls.items()}})
            build_plan["packages"] = [r for r in build_plan["packages"] if r["id"] != info["id"]]
            build_plan["packages"].append({"id": info["id"], "path": info["path"],
                                           "candidate": candidate, "status": "existing-candidate", "assets": assets})
    # Packages released as one archive (one tag, several manifests reaching
    # each other by path) are built together: a member of one builds the
    # others from the same bytes, so the job of a sibling that has a member
    # proves a package that none names directly.
    def archive_of(record):
        return frozenset(r["url"] for asset in record.get("assets", []) for r in asset["resources"].values())
    candidates = [r for r in build_plan["packages"] if r["status"] in ("update-ready", "existing-candidate")]
    jobs = []
    for record in candidates:
        member = direct_member(record["id"])
        if member is None and record["id"] not in ("compat:hiredis", "compat:libuv"):
            sibling = next((r["id"] for r in candidates
                            if r is not record and archive_of(r) and archive_of(r) == archive_of(record)
                            and direct_member(r["id"])), None)
            if sibling is None:
                raise RuntimeError(f"no candidate consumer: {record['id']}")
            print(f"{record['id']}: built from the same archive by the job of {sibling}")
            continue
        applicable = member_platforms(member, record["id"]) if member else None
        if applicable is not None and not applicable:
            print(f"{record['id']}: {member} names it only for a target no runner builds; "
                  "measured by its own repository on that target")
        for platform in [asset["platform"] for asset in record["assets"]]:
            if applicable is not None and platform not in applicable:
                continue
            runner = {"linux": "ubuntu-latest", "macosx": "macos-15", "windows": "windows-2022"}[platform]
            for toolchain in candidate_toolchains(record, platform):
                jobs.append({"id": record["id"], "candidate": record["candidate"],
                             "member": member or "probe", "platform": platform,
                             "os": runner, "toolchain": toolchain})
    output.write_text(json.dumps({"include": jobs}))
    output.with_name("build-plan.json").write_text(json.dumps(build_plan, indent=2))
    print(f"Candidate matrix: {len(jobs)} real build/run jobs.")


def replace_candidate(text: str, identity: str, version: str) -> str:
    # The key as a consumer writes it: the bare name under the namespace's
    # table, or the identity key, quoted or not (`mcpplibs.mtest.capi = ...`,
    # the form mcpp recommends since 2026.11.8.1).
    namespace, name = identity.split(":", 1)
    text, replacements = re.subn(
        rf'(?m)^(\s*(?:{re.escape(name)}|"?{re.escape(namespace)}\.{re.escape(name)}"?)\s*=\s*(?:\{{\s*version\s*=\s*)?")[^"]+(".*)$',
        lambda m: m[1] + version + m[2], text)
    if not replacements:
        # A platform the member selects (mcpp SPEC-013).
        text, replacements = re.subn(
            rf'(?m)^(\s*platform\s*=\s*"(?:{re.escape(namespace)}\.)?{re.escape(name)}@)[^"]+(".*)$',
            lambda m: m[1] + version + m[2], text)
    if not replacements:
        raise RuntimeError("candidate dependency was not replaced: " + identity)
    return text


# A member's test that states the release it expects as a literal cannot test a candidate of
# another release. The test reads the expectation from a macro with that literal as its default,
# and a candidate's consumer defines the macro first (as mcr's does below).
EXPECT_VERSION_DEFINES = {
    # identity: (test source in the member, how the candidate version becomes defines)
    "compat:sdl3": ("tests/init.cpp", "parts", "SDL3_EXPECT"),
    "compat:quickjs-ng": ("tests/engine.cpp", "string", "QUICKJS_NG_EXPECT_VERSION"),
}

# The workspace root's `[workspace.dependencies]` overrides are read from the root only, and a
# candidate consumer is a standalone project with no workspace. A member that needs one of them to
# resolve at all (mcr pins compat.openssl 3.5.1 beside compat.curl, which links 3.5.9) has it
# written into the candidate's own manifest.
CANDIDATE_ROOT_OVERRIDES = {
    "yizhinailong:mcr": ("compat.openssl",),
}


def expect_version_defines(version: str, kind: str, name: str) -> str:
    if kind == "string":
        return f'#define {name} "{version}"\n'
    parts = version.split(".")
    if len(parts) != 3 or not all(part.isdecimal() for part in parts):
        raise RuntimeError(f"{name} needs a three-part numeric version, not {version}")
    return "".join(f"#define {name}_{key} {int(value)}\n"
                   for key, value in zip(("MAJOR", "MINOR", "PATCH"), parts))


def carried_overrides(names: tuple[str, ...], manifest: str) -> str:
    """The root `[workspace.dependencies]` entries `names`, as tables of a standalone manifest."""
    workspace = tomllib.loads((ROOT / "mcpp.toml").read_text(encoding="utf-8")).get("workspace", {})
    declared = workspace.get("dependencies", {})
    out = ""
    for dotted in names:
        namespace, name = dotted.rsplit(".", 1)
        spec = declared.get(dotted) or declared.get(namespace, {}).get(name)
        if not (isinstance(spec, dict) and spec.get("override") and spec.get("version")):
            raise RuntimeError(f"the workspace root has no override of {dotted} to carry")
        if f"[dependencies.{namespace}]" in manifest or f"[dependencies.{namespace}]" in out:
            raise RuntimeError(f"the candidate manifest already holds the [dependencies.{namespace}] table an override is written into")
        out += f'\n[dependencies.{namespace}]\n{name} = {{ version = "{spec["version"]}", override = true }}\n'
    return out


def prepare(plan: Path, identity: str, output: Path, home: Path | None = None):
    candidates = json.loads(plan.read_text(encoding="utf-8"))["packages"]
    record = next(r for r in candidates if r["id"] == identity)
    namespace, name = identity.split(":", 1)
    version = record["candidate"]
    member = direct_member(identity)
    output.mkdir(parents=True, exist_ok=True)
    if member:
        source = member_manifest(member).parent
        shutil.copytree(source, output, dirs_exist_ok=True,
                        ignore=shutil.ignore_patterns("target", ".mcpp", "mcpp.lock"))
        text = (output / "mcpp.toml").read_text(encoding="utf-8")
        # One change plan may advance an ABI group together. Replacing only
        # this row creates a mixture the resolver correctly rejects. Apply
        # exactly the planned candidates mapped to this same real consumer;
        # unplanned dependencies retain the fixture's constraints.
        for candidate in candidates:
            if direct_member(candidate["id"]) == member:
                text = replace_candidate(text, candidate["id"], candidate["candidate"])
        # Standalone consumer: no inherited workspace or stale relative index redirects.
        text = re.sub(r'(?ms)^\[indices(?:\.[^\]]+)?\]\s*\n.*?(?=^\[|\Z)', '', text)
    else:
        text = f'[package]\nname = "candidate-{name}"\nversion = "0.1.0"\n\n[dependencies.{namespace}]\n{name} = "{version}"\n'
        (output / "tests").mkdir(exist_ok=True)
        probes = {
            "hiredis": '#include <hiredis.h>\nint main() { auto *r = redisReaderCreate(); if (!r) return 1; redisReaderFree(r); }\n',
            "libuv": '#include <uv.h>\nint main() { uv_loop_t loop; if (uv_loop_init(&loop)) return 1; return uv_loop_close(&loop); }\n',
        }
        (output / "tests/probe.cpp").write_text(probes[name])
    if name == "nanodbc":
        # The existing Linux-only diagnostic test cannot prove non-Linux candidate resolution.
        text = f'[package]\nname = "candidate-nanodbc"\nversion = "0.1.0"\n\n[dependencies.compat]\nnanodbc = "{version}"\n'
        for path in (output / "tests").glob("*.cpp"):
            path.unlink()
        (output / "tests/connection.cpp").write_text(
            '#include <nanodbc/nanodbc.h>\nint main() { nanodbc::connection c; return c.connected() ? 1 : 0; }\n')
    if identity == "yizhinailong:mcr":
        parts = version.split(".")
        if len(parts) != 3 or not all(part.isdecimal() for part in parts):
            raise RuntimeError("mcr version assertions require three numeric parts")
        api = output / "tests/api.cpp"
        defines = f'#define MCR_EXPECT_VERSION "{version}"\n'
        defines += ''.join(f'#define MCR_EXPECT_{key} {int(value)}\n'
                           for key, value in zip(("MAJOR", "MINOR", "PATCH"), parts))
        api.write_text(defines + api.read_text(encoding="utf-8"), encoding="utf-8")
    if identity in EXPECT_VERSION_DEFINES and member:
        relative, kind, name = EXPECT_VERSION_DEFINES[identity]
        source = output / relative
        source.write_text(expect_version_defines(version, kind, name) + source.read_text(encoding="utf-8"),
                          encoding="utf-8")
    if identity in CANDIDATE_ROOT_OVERRIDES:
        text += carried_overrides(CANDIDATE_ROOT_OVERRIDES[identity], text)
    if home is None:
        text += f'\n[indices]\n"{namespace}" = {{ path = {json.dumps(str(ROOT).replace(chr(92), "/"))} }}\n'
    else:
        # Coupled tool/runtime packages cross namespaces. One complete built-in
        # index resolves all of them without project-alias cache collisions.
        sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
        from prepare_builtin_index import prepare as prepare_index
        prepare_index(ROOT, home)
    (output / "mcpp.toml").write_text(text)
    print(f"Prepared {identity}@{version} in {output}")


def only_dev_dependency(manifest: dict, namespace: str, name: str) -> bool:
    """Whether a manifest names the package under `[dev-dependencies]` and nowhere else."""
    def named(keys):
        return any(names_dependency(manifest.get(key, {}), namespace, name) for key in keys)
    return named(("dev-dependencies",)) and not named(("dependencies", "build-dependencies"))


def verify(plan: Path, identity: str, consumer: Path):
    record = next(r for r in json.loads(plan.read_text(encoding="utf-8"))["packages"] if r["id"] == identity)
    namespace, name = identity.split(":", 1)
    candidate = record["candidate"]
    manifest = tomllib.loads((consumer / "mcpp.toml").read_text(encoding="utf-8"))
    if only_dev_dependency(manifest, namespace, name):
        # mcpp locks a project's [dependencies]; a test-only dependency has no lock row, and `mcpp test`
        # of a project that has nothing else writes no mcpp.lock at all. The build log is then the
        # evidence: the version it compiled is the candidate, and no other version of the package was.
        log = (consumer / "candidate.log").read_text(encoding="utf-8", errors="replace")
        spelled = re.escape(f"{namespace}.{name}")
        built = set(re.findall(rf"(?m)^\s*Compiling {spelled} v(\S+)", log))
        if built != {candidate}:
            raise RuntimeError(f"the build log does not prove {identity}@{candidate} (dev-dependency): compiled {sorted(built)}")
        print(f"PROVEN: build compiled {identity}@{candidate} (a dev-dependency has no lockfile row)")
        return
    lock = tomllib.loads((consumer / "mcpp.lock").read_text(encoding="utf-8"))
    matches = [value for key, value in lock.get("package", {}).items()
               if value.get("namespace") == namespace and key in (name, identity, f"{namespace}.{name}")]
    if not matches or any(v["version"] != candidate for v in matches):
        raise RuntimeError(f"lockfile does not prove {identity}@{candidate}: {matches}")
    print(f"PROVEN: build resolved {identity}@{candidate}")


def diagnostics(consumer: Path, output: Path):
    output.mkdir(parents=True, exist_ok=True)
    for directory, dirs, files in os.walk(consumer):
        dirs[:] = [name for name in dirs if name not in (".xlings", ".git")]
        for name in files:
            if name in ("compile_commands.json", "build.ninja") or name.endswith(".rsp"):
                path = Path(directory) / name
                if path.stat().st_size <= 8 * 1024 * 1024:
                    destination = output / path.relative_to(consumer)
                    destination.parent.mkdir(parents=True, exist_ok=True)
                    shutil.copyfile(path, destination)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("command", choices=("audit", "matrix", "prepare", "verify", "selection", "diagnostics"))
    parser.add_argument("--base")
    parser.add_argument("--plan", type=Path)
    parser.add_argument("--package")
    parser.add_argument("--output", type=Path)
    parser.add_argument("--consumer", type=Path)
    parser.add_argument("--home", type=Path)
    args = parser.parse_args()
    if args.command == "audit":
        audit(args.base, args.output)
    elif args.command == "selection":
        selection(args.base, args.output)
    elif args.command == "matrix":
        matrix(args.plan, args.output, args.base)
    elif args.command == "prepare":
        prepare(args.plan, args.package, args.output, args.home)
    elif args.command == "diagnostics":
        diagnostics(args.consumer, args.output)
    else:
        verify(args.plan, args.package, args.consumer)


if __name__ == "__main__":
    try:
        main()
    except (RuntimeError, OSError, ValueError) as exc:
        print(str(exc), file=sys.stderr)
        sys.exit(1)
