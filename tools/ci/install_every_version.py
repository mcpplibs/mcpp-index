#!/usr/bin/env python3
"""Install every version a changed descriptor lists, once each.

WHY THIS EXISTS

A workspace member depends on one version of a package, usually the newest, so
the members test only that version. A descriptor whose install() branches on
the version runs its other branches nowhere in this index's CI. On 2026-12-03
the cmdline entry gained such a branch for 0.0.1; it looked for the unpacked
tree in install_dir before the tree was placed there, every install of 0.0.1
failed, and the members (which use 0.1.0) passed. mcpp's own CI depends on
0.0.1 and failed on every pull request from then on.

THE RULE

  Every version a changed descriptor lists for this platform installs: the
  archive is fetched, install() runs, and mcpp reads the package's manifest.

Each version is fetched by `mcpp fetch` in a project of its own that depends on
exactly that version, against a home whose built-in index is this checkout
(tools/ci/prepare_builtin_index.py). The project is the one member of a workspace
whose root carries this index's `[workspace.dependencies]`, the choices for the
whole graph the members are built with (a package whose own manifest pins a
version another of its dependencies does not take is resolved by them as it is
for a member). An alias (`latest = { ref = ... }`) names a version already
listed and is not fetched twice. A build plugin (its module imports mcpp.core,
which exists only in a build program) serves the build program: when mcpp
answers that a package is one, the version is fetched again from the project's
`[build-dependencies]`, where a project that uses it declares it.

A version that does not install and stays listed (a published version is not
removed) is a line of tests/data/versions-not-installing.tsv with the reason; it is
expected to fail, and installing it fails the run so that the line is removed.

What is installed is what the change can have changed. A descriptor's code
outside its xpm table (comments are not code) applies to every version, so a
change there installs every listed version; so does a change of this platform's
`deps` or of another key of its table that is not a version. Otherwise only the
versions whose entry is new or reads differently install, resolved through
platform references (tools/ci/xpm.lua): a version bump installs the new version,
and an edit of comments, a move, or writing three platforms once installs
nothing. A descriptor that only moved is read at the path it had.

Usage: tools/ci/install_every_version.py --mcpp <mcpp> [--base <commit>] <descriptor.lua> [...]
"""
import argparse
import json
import os
from pathlib import Path
import platform
import shutil
import subprocess
import sys
import tempfile
import tomllib

AXIS = {"Linux": "linux", "Darwin": "macosx", "Windows": "windows"}[platform.system()]
ROOT = Path(__file__).resolve().parents[2]
XPM = ROOT / "tools" / "ci" / "xpm.lua"


def read_as(lua, path):
    """What a reader takes from a descriptor: its text outside xpm, and the
    resolved values of every platform."""
    return tuple(subprocess.run([lua, str(XPM), mode, str(path)], check=True,
                                capture_output=True, text=True).stdout
                 for mode in ("outside", "values"))


def renamed_from(base):
    """{new path: old path} of the files the change moved: a descriptor that only moved to another directory is read at the
    path it had, so that moving 213 of them (compat descriptors by who maintains them) does not install every version of all."""
    out = subprocess.run(["git", "diff", "--find-renames", "--name-status", "--diff-filter=R", base, "HEAD"],
                         cwd=ROOT, capture_output=True, text=True).stdout
    moved = {}
    for line in out.splitlines():
        status, old, new = line.split("\t")[:3]
        moved[new] = old
    return moved


# Keys of a platform table that are not versions (tools/ci/xpm.lua, PLATFORM_KEYS).
PLATFORM_KEYS = ("deps", "ref", "inherits", "exports", "source", "strip")


def platform_entries(values):
    """{key: value} of this platform, from the `values` reading."""
    entries = {}
    for line in values.splitlines():
        axis, key, value = line.split("\t", 2)
        if axis == AXIS:
            entries[key] = value
    return entries


def changed_versions(descriptor, base, workdir, moved=None):
    """The versions the change can have changed on this platform, or None for every listed one."""
    lua = shutil.which("lua5.4") or shutil.which("lua")
    relative = descriptor.resolve().relative_to(ROOT).as_posix()
    before = subprocess.run(["git", "show", f"{base}:{(moved or {}).get(relative, relative)}"], cwd=ROOT,
                            capture_output=True, text=True)
    if not lua or before.returncode != 0:
        return None  # new at this change, or nothing to read it with
    old = workdir / "base.lua"
    old.write_text(before.stdout, encoding="utf-8")
    (outside_before, values_before), (outside_now, values_now) = read_as(lua, old), read_as(lua, descriptor)
    if outside_before != outside_now:
        return None
    was, now = platform_entries(values_before), platform_entries(values_now)
    if any(was.get(key) != now.get(key) for key in PLATFORM_KEYS):
        return None
    return {key for key, value in now.items() if key not in PLATFORM_KEYS and was.get(key) != value}


def listed(mcpp, descriptor):
    out = subprocess.run([mcpp, "xpkg", "parse", "--format", "json", str(descriptor)],
                         check=True, capture_output=True, text=True).stdout
    data = json.loads(out)["data"]
    versions = [v for v in data.get("versions", {}).get(AXIS, []) if v[:1].isdigit()]
    return data.get("namespace", ""), data["name"], versions


def dependency_key(namespace, name):
    if namespace in ("", "mcpplibs.default"):
        return name
    return f"{namespace}.{name}"


def toml_value(value):
    if isinstance(value, bool):
        return "true" if value else "false"
    if isinstance(value, str):
        return '"' + value.replace("\\", "\\\\").replace('"', '\\"') + '"'
    if isinstance(value, dict):
        return "{ " + ", ".join(f"{k} = {toml_value(v)}" for k, v in value.items()) + " }"
    return str(value)


def graph_choices():
    """This index's `[workspace.dependencies]`, written as the same table."""
    root = Path(__file__).resolve().parents[2] / "mcpp.toml"
    choices = tomllib.loads(root.read_text(encoding="utf-8")).get("workspace", {}).get("dependencies", {})
    lines = []
    for namespace, entries in choices.items():
        if isinstance(entries, dict) and not ({"version", "path", "git"} & entries.keys()):
            lines.append(f"[workspace.dependencies.{namespace}]")
            lines += [f"{name} = {toml_value(value)}" for name, value in entries.items()]
        else:
            lines.append(f"[workspace.dependencies]\n{namespace} = {toml_value(entries)}")
    return "\n".join(lines) + "\n"


def fetch(mcpp, namespace, name, version, workdir, choices, table="dependencies"):
    side = "" if table == "dependencies" else "-build"
    root = workdir / f"{namespace or 'default'}.{name}-{version}{side}"
    project = root / "probe"
    (project / "src").mkdir(parents=True)
    (project / "src" / "main.cpp").write_text("int main() { return 0; }\n")
    (root / "mcpp.toml").write_text('[workspace]\nmembers = ["probe"]\n\n' + choices)
    (project / "mcpp.toml").write_text(
        "[package]\n"
        'name = "every-version"\n'
        'version = "0.1.0"\n\n'
        f"[{table}]\n"
        f'{dependency_key(namespace, name)} = {{ version = "{version}" }}\n')
    run = subprocess.run([mcpp, "fetch"], cwd=project, capture_output=True, text=True)
    return run.returncode, run.stdout + run.stderr


def not_installing():
    """The `<package>@<version>` this platform lists and does not install."""
    lines = (ROOT / "tests" / "data" / "versions-not-installing.tsv").read_text(encoding="utf-8").splitlines()
    rows = [line.split("\t") for line in lines if line.strip() and not line.startswith("#")]
    return {row[1] for row in rows if row[0] == AXIS}


def main():
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--mcpp", required=True)
    parser.add_argument("--base", help="the commit the change is compared with")
    parser.add_argument("descriptors", nargs="+", type=Path)
    args = parser.parse_args()
    failed = []
    stated = not_installing()
    choices = graph_choices()
    moved = renamed_from(args.base) if args.base else {}
    with tempfile.TemporaryDirectory(prefix="every-version-") as directory:
        workdir = Path(directory)
        for descriptor in args.descriptors:
            if not descriptor.is_file():
                continue  # removed by the change
            changed = changed_versions(descriptor, args.base, workdir, moved) if args.base else None
            if changed is not None and not changed:
                print(f"{descriptor}: reads as at {args.base[:12]}; nothing to install")
                continue
            namespace, name, versions = listed(args.mcpp, descriptor)
            if changed is not None:
                print(f"{descriptor}: only the version(s) that changed since {args.base[:12]}: "
                      f"{', '.join(sorted(changed))}")
                versions = [v for v in versions if v in changed]
            if not versions:
                print(f"{descriptor}: lists no version for {AXIS} to install")
                continue
            for version in versions:
                code, log = fetch(args.mcpp, namespace, name, version, workdir, choices)
                if code != 0 and "is a build plugin" in log:
                    code, log = fetch(args.mcpp, namespace, name, version, workdir, choices,
                                      table="build-dependencies")
                key = f"{dependency_key(namespace, name)}@{version}"
                if key in stated:
                    print(f"{key}: {'installs' if code == 0 else 'does not install'}"
                          " (tests/data/versions-not-installing.tsv)", flush=True)
                    if code == 0:
                        failed.append((descriptor, version))
                        print(f"::error file={descriptor}::version {version} installs on {AXIS}; remove "
                              "its line from tests/data/versions-not-installing.tsv", file=sys.stderr)
                    continue
                status = "ok" if code == 0 else f"FAILED ({code})"
                print(f"{key}: {status}", flush=True)
                if code != 0:
                    failed.append((descriptor, version))
                    print(log, file=sys.stderr)
                    print(f"::error file={descriptor}::version {version} does not install on {AXIS}",
                          file=sys.stderr)
    if failed:
        print(f"{len(failed)} listed version(s) do not install as stated", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
