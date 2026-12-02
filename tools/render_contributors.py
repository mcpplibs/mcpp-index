#!/usr/bin/env python3
"""Mirror the thanks-contributors wall into README.zh-CN.md.

The pinned Sunrisepeak/thanks-contributors action collects contributors and
injects the wall into README.md between the thanks-contributors-flag markers
(committing it to the bot PR branch in PR mode). This script renders the same
<table> block into the Chinese README so both languages carry the wall, and
the workflow pushes it as one more commit on the same PR branch.
"""

from __future__ import annotations

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SOURCE = ROOT / ".thanks-contributors" / "contributors.md"
TARGET = ROOT / "README.zh-CN.md"
MARK_START = "<!-- thanks-contributors-flag-start -->"
MARK_END = "<!-- thanks-contributors-flag-end -->"


def main() -> int:
    if not SOURCE.exists():
        print(f"{SOURCE} not found — nothing collected this run; leaving {TARGET.name} untouched")
        return 0
    table = re.search(r"<table>.*</table>", SOURCE.read_text(encoding="utf-8"), re.S)
    if not table:
        print(f"{SOURCE}: no wall table found; leaving {TARGET.name} untouched")
        return 0
    text = TARGET.read_text(encoding="utf-8")
    start = text.find(MARK_START)
    end = text.find(MARK_END)
    if start == -1 or end == -1 or end < start:
        raise SystemExit(f"{TARGET}: thanks-contributors markers missing or misplaced")
    new = text[:start + len(MARK_START)] + "\n" + table.group(0) + "\n" + text[end:]
    if new != text:
        TARGET.write_text(new, encoding="utf-8")
        print(f"updated {TARGET.name}")
    else:
        print(f"{TARGET.name} already current")
    return 0


if __name__ == "__main__":
    sys.exit(main())
