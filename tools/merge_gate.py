#!/usr/bin/env python3
"""Merge gate behind the `/merge` PR comment — the tiered merge policy.

Reads .github/MAINTAINERS.yml for the merge tiers:

- Domains with `merge: manual` list protected path globs. Any PR touching one
  of them is refused with an explanatory comment: official infrastructure is
  always reviewed and merged by a human, never by a bot.
- Every other PR is Tier A. It is squash-merged once its quorum is met:
  MIN_APPROVALS approvals from users with write access (excluding the PR
  author), every check run completed and successful, every commit status
  (e.g. the xpkgindex-update aggregate) successful. Anything short of the
  quorum is reported back on the PR and nothing is merged.

Branch protection remains the hard floor: the merge call re-validates against
it server-side. Automated review enters the gate as a commit status with veto
power, never as an approval — see docs/governance.md.

Env: GITHUB_TOKEN, GITHUB_REPOSITORY, MERGE_PR_NUMBER, MERGE_COMMENT_LOGIN,
MERGE_COMMENT_ID, MIN_APPROVALS (default 1).
"""

from __future__ import annotations

import fnmatch
import json
import os
import sys
import urllib.request
from pathlib import Path

import yaml

API = "https://api.github.com"
TOKEN = os.environ["GITHUB_TOKEN"]
REPO = os.environ["GITHUB_REPOSITORY"]
PR_NUMBER = int(os.environ["MERGE_PR_NUMBER"])
LOGIN = os.environ["MERGE_COMMENT_LOGIN"]
COMMENT_ID = os.environ["MERGE_COMMENT_ID"]
MIN_APPROVALS = int(os.environ.get("MIN_APPROVALS", "1"))

WRITE_PERMISSIONS = ("admin", "maintain", "write")
WRITE_ASSOCIATIONS = ("OWNER", "MEMBER", "COLLABORATOR")


def api(path: str, method: str = "GET", data: dict | None = None) -> tuple[dict | list, str]:
    body = json.dumps(data).encode() if data is not None else None
    req = urllib.request.Request(
        API + path,
        data=body,
        method=method,
        headers={
            "Authorization": f"Bearer {TOKEN}",
            "Accept": "application/vnd.github+json",
            "X-GitHub-Api-Version": "2022-11-28",
            "User-Agent": "mcpp-index-merge-gate",
        },
    )
    with urllib.request.urlopen(req) as response:
        raw = response.read().decode()
        return (json.loads(raw) if raw else {}), response.headers.get("Link", "")


def api_all(path: str) -> list:
    items: list = []
    while path:
        page, link = api(path)
        items.extend(page)
        path = ""
        for part in link.split(","):
            if 'rel="next"' in part:
                url = part[part.index("<") + 1:part.index(">")]
                path = url[len(API):]
    return items


def say(body: str) -> None:
    api(f"/repos/{REPO}/issues/{PR_NUMBER}/comments", "POST", {"body": body})


def refuse(body: str) -> None:
    say("❌ " + body)


def main() -> int:
    comment, _ = api(f"/repos/{REPO}/issues/comments/{COMMENT_ID}")
    if comment["body"].strip() != "/merge":
        return 0  # the substring matched the workflow guard, not the exact command

    permission = api(f"/repos/{REPO}/collaborators/{LOGIN}/permission")[0]["permission"]
    if permission not in WRITE_PERMISSIONS:
        refuse(f"/merge 需要仓库写权限，你当前的权限是 `{permission}`。")
        return 0

    pr, _ = api(f"/repos/{REPO}/pulls/{PR_NUMBER}")
    if pr["state"] != "open":
        refuse("PR 已关闭，不再合并。")
        return 0
    if pr["draft"]:
        refuse("PR 处于草稿状态；先标记为 ready for review 再 `/merge`。")
        return 0

    manifest = yaml.safe_load(Path(".github/MAINTAINERS.yml").read_text(encoding="utf-8"))
    manual_scopes = [
        scope
        for domain in manifest["domains"]
        if domain.get("merge") == "manual"
        for scope in domain.get("scope") or []
    ]
    files = api_all(f"/repos/{REPO}/pulls/{PR_NUMBER}/files?per_page=100")
    protected = sorted({
        f["filename"]
        for f in files
        if any(fnmatch.fnmatch(f["filename"], pattern) for pattern in manual_scopes)
    })
    if protected:
        refuse(
            "此 PR 触及官方管理路径（MAINTAINERS.yml 中 `merge: manual` 的域）。"
            "按治理规则任何 bot 不得合入 —— 请 owner 人工 review 后在 GitHub 上主动合并。涉及：\n"
            + "\n".join(f"- `{p}`" for p in protected)
        )
        return 0

    sha = pr["head"]["sha"]
    runs = api_all(f"/repos/{REPO}/commits/{sha}/check-runs?per_page=100")
    pending = [r["name"] for r in runs if r["status"] != "completed"]
    failed = [
        r["name"]
        for r in runs
        if r["status"] == "completed"
        and r["conclusion"] not in ("success", "skipped", "neutral")
    ]
    if pending or failed:
        parts = []
        if pending:
            parts.append("未完成的 check：" + "、".join(f"`{n}`" for n in pending))
        if failed:
            parts.append("未通过的 check：" + "、".join(f"`{n}`" for n in failed))
        refuse("CI 尚未满足 quorum。" + "；".join(parts) + "。")
        return 0

    statuses, _ = api(f"/repos/{REPO}/commits/{sha}/status")
    if statuses["total_count"] and statuses["state"] != "success":
        refuse(f"commit status 未全部通过：当前 `{statuses['state']}`（含 xpkgindex-update/ci 聚合状态）。")
        return 0

    approvals: set[str] = set()
    for review in api_all(f"/repos/{REPO}/pulls/{PR_NUMBER}/reviews?per_page=100"):
        login = (review.get("user") or {}).get("login")
        if not login or login == pr["user"]["login"]:
            continue  # the author can never count towards the quorum
        if review["state"] == "APPROVED" and review.get("author_association") in WRITE_ASSOCIATIONS:
            approvals.add(login)
        elif review["state"] in ("CHANGES_REQUESTED", "DISMISSED"):
            approvals.discard(login)
    if len(approvals) < MIN_APPROVALS:
        refuse(
            f"approve 数不足：{len(approvals)}/{MIN_APPROVALS}"
            f"（需有写权限的维护者 approve，且不计 PR 作者）。"
        )
        return 0

    api(
        f"/repos/{REPO}/pulls/{PR_NUMBER}/merge",
        "PUT",
        {"merge_method": "squash", "commit_title": f"{pr['title']} (#{PR_NUMBER})"},
    )
    say(
        f"✅ 已由 `/merge` 门禁合并（squash）：approve 来自 "
        f"{ '、'.join(sorted(approvals)) }，check runs 与 commit status 全绿。"
    )
    return 0


if __name__ == "__main__":
    sys.exit(main())
