#!/usr/bin/env python3
"""The rules M1, G3 and G4 of docs/specs/distribution-policy.md, over the descriptors.

  check_references.py [--base <rev>]

  M1  every package has a namespace.
  G3  no package has the (namespace, name) of a package it names: a binding of `xim:pdfium` is `compat:pdfium`,
      and a lookup by name can tell the two apart.
  G4  a reference in `deps` or `mcpp_prebuilt` states its namespace. One the change adds (with `--base`) states its
      version too; the unversioned references the index already has are left as they are.
"""
import argparse
import os
import re
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
XPM = ROOT / "tools" / "ci" / "xpm.lua"
REFERENCE = re.compile(r"^(?P<namespace>[A-Za-z0-9][A-Za-z0-9._-]*):(?P<name>[A-Za-z0-9][A-Za-z0-9._+-]*)"
                       r"(?:@(?P<version>[^@:]+))?$")


def read(path):
    """(namespace, name, [(where, reference)]) of the descriptor at `path`."""
    out = subprocess.run([os.environ.get("LUA", "lua5.4"), str(XPM), "references", str(path)], check=True,
                         capture_output=True, text=True).stdout
    rows = [line.split("\t") for line in out.splitlines() if line]
    namespace, name = rows[0][1], rows[0][2]
    if namespace and name.startswith(namespace + "."):
        name = name[len(namespace) + 1:]
    return namespace, name, [(f"{kind} ({where})", reference) for kind, where, reference in rows[1:]]


def git(root, *args):
    result = subprocess.run(["git", "-C", str(root), *args], capture_output=True, text=True)
    return result.stdout if result.returncode == 0 else None


def references_before(root, base, path):
    """The references the descriptor stated at `base`; a descriptor that moved between directories of pkgs/ keeps
    its file name."""
    text = git(root, "show", f"{base}:{path}")
    if text is None:
        listing = git(root, "ls-tree", "-r", "--name-only", base, "--", "pkgs") or ""
        moved = [p for p in listing.splitlines() if p.rsplit("/", 1)[-1] == path.rsplit("/", 1)[-1]]
        text = git(root, "show", f"{base}:{moved[0]}") if len(moved) == 1 else None
    if text is None:
        return set()
    with tempfile.TemporaryDirectory() as directory:
        old = Path(directory) / Path(path).name
        old.write_text(text, encoding="utf-8")
        try:
            return {reference for _, reference in read(old)[2]}
        except subprocess.CalledProcessError:
            return set()


def check(root, base=None):
    changed = set()
    if base:
        listing = git(root, "diff", "--name-only", "--diff-filter=d", base, "HEAD", "--", "pkgs")
        if listing is None:
            return [f"cannot compare with {base}"]
        changed = set(listing.split())
    problems = []
    for path in sorted(root.glob("pkgs/*/*.lua")):
        relative = path.relative_to(root).as_posix()
        namespace, name, references = read(path)
        if not namespace:
            problems.append(f"{relative}: M1: the package has no `namespace`")
        before = references_before(root, base, relative) if relative in changed else None
        for where, reference in references:
            match = REFERENCE.match(reference)
            if not match:
                problems.append(f"{relative}: G4: {where} `{reference}` is not `<namespace>:<name>@<version>`")
                continue
            if (match["namespace"], match["name"]) == (namespace, name):
                problems.append(f"{relative}: G3: {where} `{reference}` has the namespace and name of this package "
                                "itself; give the binding a different one")
            if before is not None and reference not in before and not match["version"]:
                problems.append(f"{relative}: G4: {where} `{reference}` is new and states no version; "
                                "write `<namespace>:<name>@<version>`")
    return problems


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--base")
    parser.add_argument("--root", type=Path, default=ROOT)
    args = parser.parse_args(argv)
    problems = check(args.root, args.base)
    for problem in problems:
        print(f"::error::{problem}")
    print(f"references: {len(problems)} problem(s)")
    return 1 if problems else 0


if __name__ == "__main__":
    sys.exit(main())
