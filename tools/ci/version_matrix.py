#!/usr/bin/env python3
"""The matrix of the `package-versions` job: every version of the packages that
are built one by one.

A workspace member builds one version of a package, and the workspace root may pin
it for every member (`[workspace.dependencies]` with `override = true`). A package
whose other versions have to keep building has a consumer project under
tests/standalone/versions/<namespace.name>/ -- `mcpp.toml.in` (with @VERSION@ and
@INDEX@) and `main.cpp`, which is given the version, exits 0 and prints `ok`. The
versions are read from the descriptor, so adding one needs no edit here.

A project is selected by a change to its descriptor or to the project itself, and
every project on a full run.

    python3 tools/ci/version_matrix.py --pkgs "<changed descriptors, or __ALL__>" --dirs "<changed project names>"

Prints `matrix=<JSON>` for $GITHUB_OUTPUT, or `matrix=` when nothing is selected.
"""
import argparse
import json
from pathlib import Path
import shutil
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[2]
PROJECTS = "tests/standalone/versions"
# The platform of the matrix, by the xpm table it reads.
PLATFORMS = {
    "linux": {"platform": "linux", "os": "ubuntu-24.04", "toolchain": "gcc@16.1.0", "install": "gcc 16.1.0"},
    "macosx": {"platform": "macos", "os": "macos-15", "toolchain": "llvm@23.1.3", "install": "llvm 23.1.3"},
    "windows": {"platform": "windows", "os": "windows-2025", "toolchain": "llvm@23.1.3", "install": "llvm 23.1.3"},
}


def lua(*args):
    program = shutil.which("lua5.4") or shutil.which("lua")
    if not program:
        sys.exit("error: lua5.4 is required")
    return subprocess.run([program, *map(str, args)], cwd=ROOT, check=True, capture_output=True, text=True).stdout


def descriptors():
    """{namespace.name: descriptor path} of this checkout."""
    files = sorted(p.relative_to(ROOT).as_posix() for p in (ROOT / "pkgs").glob("*/*.lua"))
    found = {}
    for line in lua(ROOT / "tools/ci/descriptor_identities.lua", *files).splitlines():
        path, namespace, name = line.split("\t")[:3]
        found[f"{namespace}.{name}" if namespace else name] = path
    return found


def versions(descriptor):
    """[(xpm platform, version)] that the descriptor lists, references resolved."""
    out = []
    for line in lua(ROOT / "tools/ci/xpm.lua", "values", ROOT / descriptor).splitlines():
        platform, key, value = line.split("\t", 2)
        # An alias (`latest = { ref = ... }`) names a version already listed.
        if platform in PLATFORMS and key[:1].isdigit():
            out.append((platform, key))
    return out


def matrix(pkgs, dirs):
    projects = sorted(p.name for p in (ROOT / PROJECTS).iterdir() if (p / "mcpp.toml.in").is_file())
    known = descriptors()
    rows = []
    for package in projects:
        if package not in known:
            sys.exit(f"error: {PROJECTS}/{package} names no package of this index")
        if pkgs != ["__ALL__"] and known[package] not in pkgs and package not in dirs:
            continue
        for platform, version in sorted(versions(known[package])):
            rows.append({"package": package, "version": version, **PLATFORMS[platform]})
    return rows


def main():
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--pkgs", default="")
    parser.add_argument("--dirs", default="")
    args = parser.parse_args()
    rows = matrix(args.pkgs.split(), args.dirs.split())
    print("matrix=" + (json.dumps({"include": rows}, separators=(",", ":")) if rows else ""))


if __name__ == "__main__":
    main()
