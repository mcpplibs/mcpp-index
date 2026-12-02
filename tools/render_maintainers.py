#!/usr/bin/env python3
"""Render the maintainer table in both READMEs from .github/MAINTAINERS.yml.

MAINTAINERS.yml is the single source of truth: governance identities mapped
onto GitHub repository roles (`admin` / `maintain` / `write` / `triage,
moderate`), a one-line introduction per identity and the maintainers holding
that seat (clickable logins joined by " · "). This script renders one table
per language into the markers below; the maintainers workflow runs it with
--check on PRs (stale render fails CI) and without it on main (opens a bot PR
with the refreshed tables).

    <!-- maintainers-flag-start -->
    ...
    <!-- maintainers-flag-end -->
"""

from __future__ import annotations

import sys
from pathlib import Path

import yaml

ROOT = Path(__file__).resolve().parent.parent
MANIFEST = ROOT / ".github" / "MAINTAINERS.yml"
MARK_START = "<!-- maintainers-flag-start -->"
MARK_END = "<!-- maintainers-flag-end -->"
SEPARATOR = " · "

TEXT = {
    "en": {
        "readme": "README.md",
        "columns": ["Role", "Permissions", "About", "Maintainers"],
        "adopt": "*(open for adoption)*",
    },
    "zh": {
        "readme": "README.zh-CN.md",
        "columns": ["身份", "权限", "简介", "维护者"],
        "adopt": "*(待认领)*",
    },
}


def cell(text: str) -> str:
    return text.replace("|", "\\|").replace("\n", " ")


def pick(value, lang: str) -> str:
    if isinstance(value, dict):
        return value.get(lang) or value.get("en") or ""
    return value or ""


def github_cell(github) -> str:
    perms = github if isinstance(github, list) else [github]
    return ", ".join(f"`{p}`" for p in perms)


def maintainer_cell(maintainers, lang: str) -> str:
    items = []
    for m in maintainers or []:
        login = m["login"].strip()
        intro = pick(m.get("intro"), lang).replace('"', "'")
        url = f"https://github.com/{login}"
        items.append(f'[{login}]({url} "{intro}")' if intro else f"[{login}]({url})")
    return SEPARATOR.join(items) if items else TEXT[lang]["adopt"]


def table(manifest, lang: str) -> str:
    t = TEXT[lang]
    lines = [
        "| " + " | ".join(t["columns"]) + " |",
        "|" + "---|" * len(t["columns"]),
    ]
    for role in manifest["roles"]:
        row = [
            cell(pick(role.get("identity"), lang)),
            cell(github_cell(role.get("github"))),
            cell(pick(role.get("intro"), lang)),
            cell(maintainer_cell(role.get("maintainers"), lang)),
        ]
        lines.append("| " + " | ".join(row) + " |")
    return "\n".join(lines)


def split_markers(path: Path) -> tuple[int, int, str]:
    text = path.read_text(encoding="utf-8")
    start = text.find(MARK_START)
    end = text.find(MARK_END)
    if start == -1 or end == -1 or end < start:
        raise SystemExit(f"{path}: maintainers markers missing or misplaced")
    return start, end, text


def main() -> int:
    manifest = yaml.safe_load(MANIFEST.read_text(encoding="utf-8"))
    check = "--check" in sys.argv[1:]
    stale = False
    for lang in ("en", "zh"):
        t = TEXT[lang]
        path = ROOT / t["readme"]
        start, end, text = split_markers(path)
        rendered = table(manifest, lang)
        if text[start + len(MARK_START):end].strip() == rendered.strip():
            continue
        if check:
            print(f"{path}: committed render is stale (run: python tools/render_maintainers.py)")
            stale = True
            continue
        new = text[:start + len(MARK_START)] + "\n" + rendered + "\n" + text[end:]
        path.write_text(new, encoding="utf-8")
        print(f"updated {path.name}")
    return 1 if stale else 0


if __name__ == "__main__":
    sys.exit(main())
