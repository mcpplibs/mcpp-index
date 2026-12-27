#!/usr/bin/env python3
"""Run the installed-archive checks of the members this shard builds.

tests/data/installed-templates.tsv names, for a workspace member, the check of the
package it consumes: the published archive installs, its default project template
builds and runs, and with `--deploy` the program still runs after being moved.
Every row whose member is selected runs, a failure does not hide the next one, and
the exit status is non-zero if any failed.

    python3 tools/ci/check_installed_templates.py --mcpp <mcpp> --members "<member> <member> ..."
"""
import argparse
import os
from pathlib import Path
import shlex
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[2]
TABLE = ROOT / "tests" / "data" / "installed-templates.tsv"


def rows(text):
    for line in text.splitlines():
        if not line.strip() or line.startswith("#"):
            continue
        member, script, arguments, environment, title = line.split("\t")
        yield (member, script,
               [] if arguments == "-" else shlex.split(arguments),
               {} if environment == "-" else dict(item.split("=", 1) for item in environment.split(",")),
               title)


def command(mcpp, script, arguments):
    return [sys.executable, str(ROOT / "tools" / "ci" / script), "--mcpp", mcpp, *arguments]


def main():
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--mcpp", required=True)
    parser.add_argument("--members", required=True, help="space-separated member names")
    args = parser.parse_args()
    selected = set(args.members.split())
    ran, failed = 0, []
    for member, script, arguments, environment, title in rows(TABLE.read_text(encoding="utf-8")):
        if member not in selected:
            continue
        ran += 1
        print(f"::group::{title}", flush=True)
        status = subprocess.run(command(args.mcpp, script, arguments), cwd=ROOT,
                                env={**os.environ, **environment}).returncode
        print("::endgroup::", flush=True)
        if status:
            print(f"::error::{title}: exit {status}", flush=True)
            failed.append(title)
    print(f"{ran} installed check(s), {len(failed)} failed")
    for title in failed:
        print(f"  failed: {title}")
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
