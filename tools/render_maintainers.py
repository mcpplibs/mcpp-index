#!/usr/bin/env python3
"""Render the maintainer tables in both READMEs from .github/MAINTAINERS.yml.

MAINTAINERS.yml is the single source of truth: responsibility domains with
duty, scope globs, introduction, maintainers (clickable logins joined by
" · ") and the merge tier per domain. This script renders one table per
language into the markers below; the maintainers workflow runs it with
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
        "columns": ["Responsibility", "Scope", "Maintainers", "About", "Merge tier"],
        "adopt": "*(open for adoption)*",
        "tier_manual": "manual — bots never merge",
        "tier_auto": "`/merge` after 1 approval + green CI",
    },
    "zh": {
        "readme": "README.zh-CN.md",
        "columns": ["职责", "权限范围", "维护者", "简介", "合入策略"],
        "adopt": "*(待认领)*",
        "tier_manual": "人工合并（任何 bot 不得合入）",
        "tier_auto": "`/merge`：1 个 approve + CI 全绿后自动合入",
    },
}


def cell(text: str) -> str:
    return text.replace("|", "\\|").replace("\n", " ")


def pick(value, lang: str) -> str:
    if isinstance(value, dict):
        return value.get(lang) or value.get("en") or ""
    return value or ""


def maintainer_cell(maintainers, lang: str) -> str:
    items = []
    for m in maintainers or []:
        login = m["login"].strip()
        intro = pick(m.get("intro"), lang).replace('"', "'")
        url = f"https://github.com/{login}"
        items.append(f'[{login}]({url} "{intro}")' if intro else f"[{login}]({url})")
    return SEPARATOR.join(items) if items else TEXT[lang]["adopt"]


def scope_cell(scope) -> str:
    return " ".join(f"`{s}`" for s in scope or [])


def table(manifest, lang: str) -> str:
    t = TEXT[lang]
    lines = [
        "| " + " | ".join(t["columns"]) + " |",
        "|" + "---|" * len(t["columns"]),
    ]
    for domain in manifest["domains"]:
        tier = t["tier_manual"] if domain.get("merge") == "manual" else t["tier_auto"]
        row = [
            cell(pick(domain.get("duty"), lang)),
            cell(scope_cell(domain.get("scope"))),
            cell(maintainer_cell(domain.get("maintainers"), lang)),
            cell(pick(domain.get("intro"), lang)),
            cell(tier),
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
