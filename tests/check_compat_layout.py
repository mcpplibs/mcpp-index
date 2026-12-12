#!/usr/bin/env python3
"""The compat descriptors are in two directories, by who maintains them.

    pkgs/compat/          the compat packages of this index, maintained here
    pkgs/mwrap-compat/    the compat packages the mwrap collection needs: written in mcpplibs/mwrap (mcpp/index), copied here
                          by `tools/compat_index.py sync` when a mwrap version is submitted. Not edited here.

A descriptor whose namespace is `compat` is `<name>.lua` in one of them, in one only; neither holds anything else (the site's
build replays the history of pkgs/ and takes every file there for a package). tools/mwrap-compat/SYNC.toml records the hash
of pkgs/mwrap-compat/ (the SHA-256 of the lines
`<name>.lua NUL <sha256 of the file> LF` in name order); a directory that differs from it was edited by hand, and a
mirror has no extensions.autoupdate (its version moves with mwrap's pins, not with an update bot). A repository
administrator may change the mirror in a special case: the same pull request updates SYNC.toml (the hash, and
`hotfix = "<why>"`), and the change is made in mcpplibs/mwrap too.

    check_compat_layout.py [<repository root>]
"""

from __future__ import annotations

import hashlib
import re
import sys
import tomllib
from pathlib import Path

DIRECTORIES = ("compat", "mwrap-compat")


def code(text: str) -> str:
    return "\n".join(line for line in text.splitlines() if not line.lstrip().startswith("--"))


def identity(text: str) -> tuple[str, str]:
    body = code(text)
    namespace = re.search(r'\bnamespace\s*=\s*"([^"]*)"', body)
    name = re.search(r'\bname\s*=\s*"([^"]*)"', body)
    return (namespace.group(1) if namespace else "", name.group(1) if name else "")


def tree_hash(directory: Path) -> str:
    digest = hashlib.sha256()
    for path in sorted(directory.glob("*.lua")):
        digest.update(path.name.encode() + b"\0" + hashlib.sha256(path.read_bytes()).hexdigest().encode() + b"\n")
    return digest.hexdigest()


def check(root: Path) -> list[str]:
    problems: list[str] = []
    pkgs = root / "pkgs"
    seen: dict[str, str] = {}
    for path in sorted(pkgs.glob("*/*.lua")):
        where = path.parent.name
        namespace, name = identity(path.read_text(encoding="utf-8"))
        short = name[len("compat."):] if name.startswith("compat.") else name
        if where in DIRECTORIES:
            if namespace != "compat":
                problems.append(f"{path.relative_to(root)}: pkgs/{where}/ holds compat packages only, this one is in namespace {namespace!r}")
            elif path.stem != short:
                problems.append(f"{path.relative_to(root)}: the file is <name>.lua, and this package is {short!r}")
            if short in seen:
                problems.append(f"compat.{short} is in pkgs/{seen[short]}/ and in pkgs/{where}/ (one owner)")
            seen[short] = where
        elif namespace == "compat":
            problems.append(f"{path.relative_to(root)}: a compat package is pkgs/compat/{short}.lua or pkgs/mwrap-compat/{short}.lua")
    for where in DIRECTORIES:
        directory = pkgs / where
        for other in sorted(directory.glob("*")) if directory.is_dir() else []:
            if other.suffix != ".lua":
                problems.append(f"{other.relative_to(root)}: pkgs/{where}/ holds descriptors only (tools/mwrap-compat/ holds the notes and SYNC.toml)")
    mirror = pkgs / "mwrap-compat"
    if mirror.is_dir():
        sync = root / "tools" / "mwrap-compat" / "SYNC.toml"
        if not sync.is_file():
            problems.append("tools/mwrap-compat/SYNC.toml is missing (tools/compat_index.py sync in mcpplibs/mwrap writes it)")
        elif tomllib.loads(sync.read_text(encoding="utf-8")).get("tree_sha256") != tree_hash(mirror):
            problems.append("pkgs/mwrap-compat/ is not what tools/mwrap-compat/SYNC.toml records: it is written in mcpplibs/mwrap (mcpp/index) "
                            "and not edited here; send the change there")
        for path in sorted(mirror.glob("*.lua")):
            if re.search(r"\bautoupdate\s*=", code(path.read_text(encoding="utf-8"))):
                problems.append(f"{path.relative_to(root)}: extensions.autoupdate; the version moves with mwrap's pins")
    return problems


def main() -> int:
    root = Path(sys.argv[1]).resolve() if len(sys.argv) > 1 else Path(__file__).resolve().parent.parent
    problems = check(root)
    for problem in problems:
        print(f"::error::{problem}", file=sys.stderr)
    if not problems:
        print(f"compat layout ok: {len(list((root / 'pkgs' / 'compat').glob('*.lua')))} in pkgs/compat, "
              f"{len(list((root / 'pkgs' / 'mwrap-compat').glob('*.lua')))} in pkgs/mwrap-compat")
    return 1 if problems else 0


if __name__ == "__main__":
    sys.exit(main())
