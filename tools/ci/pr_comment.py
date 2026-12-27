#!/usr/bin/env python3
"""One comment on a pull request about docs/specs/distribution-policy.md, updated in place
(.github/workflows/pr-comment.yml): the binary check, the reason for a hook, and the fork's CI run.

It runs from the default branch with a token that can write the comment, so it reads the pull request through the
API only: nothing of the change is checked out or run, and no text its author wrote is repeated.

Environment: GH_TOKEN, GITHUB_REPOSITORY, RUN_ID, HEAD_SHA, HEAD_REPO (owner/name), HEAD_BRANCH.
"""
import json
import os
import re
import sys
import urllib.error
import urllib.parse
import urllib.request

MARKER = "<!-- mcpp-index:pr-comment -->"
DESCRIPTOR = re.compile(r"^pkgs/[^/]+/[^/]+\.lua$")
# The second heading is that of a description written with the template before it was in English.
HOOK_SECTIONS = ("## Hook reason", "## hook 理由")


def github(method, path, body=None, raw=False):
    """A call of the REST API; None for a resource that is not there."""
    request = urllib.request.Request(
        "https://api.github.com" + path, method=method,
        data=None if body is None else json.dumps(body).encode(),
        headers={"Authorization": "Bearer " + os.environ["GH_TOKEN"], "User-Agent": "mcpp-index-ci",
                 "Accept": "application/vnd.github.raw+json" if raw else "application/vnd.github+json"})
    try:
        with urllib.request.urlopen(request, timeout=60) as response:
            data = response.read()
    except urllib.error.HTTPError as error:
        if error.code == 404:
            return None
        raise
    return data.decode("utf-8", "replace") if raw else json.loads(data)


def pages(api, path, key=None):
    """Every item of a paginated list."""
    items, page = [], 1
    while True:
        separator = "&" if "?" in path else "?"
        got = api("GET", f"{path}{separator}per_page=100&page={page}")
        got = (got or {}).get(key, []) if key else (got or [])
        items += got
        if len(got) < 100:
            return items
        page += 1


# ---------------------------------------------------------------------------- what the change does

def hook_code(text):
    """The functions of a descriptor: everything from its first function on, when it has an `install`."""
    if text is None or not re.search(r"^(?:local )?function install\s*\(", text, re.M):
        return None
    start = re.search(r"^(?:local )?function ", text, re.M).start()
    return "\n".join(line.rstrip() for line in text[start:].splitlines())


def changed_hooks(api, repo, head_repo, head_sha, base_sha, files):
    """The descriptors whose `install()` the change adds or edits."""
    found = []
    for item in files:
        path = item["filename"]
        if not DESCRIPTOR.match(path) or item["status"] == "removed":
            continue
        quoted = urllib.parse.quote(path)
        after = hook_code(api("GET", f"/repos/{head_repo}/contents/{quoted}?ref={head_sha}", raw=True))
        if after is None:
            continue
        before = item.get("previous_filename", path)
        old = api("GET", f"/repos/{repo}/contents/{urllib.parse.quote(before)}?ref={base_sha}", raw=True)
        if hook_code(old) != after:
            found.append(path)
    return found


def section_is_filled(body, heading):
    """Whether the section of the pull request's description under `heading` says something."""
    text = re.sub(r"<!--.*?-->", "", body or "", flags=re.S)
    match = re.search(r"^" + re.escape(heading) + r"[^\n]*\n(.*?)(?=^## |^Authorship:|\Z)", text, re.M | re.S)
    said = match.group(1).strip() if match else ""
    return said.lower() not in ("", "-", "n/a", "无")


# ---------------------------------------------------------------------------- the three lines

def binary_line(api, repo, run_id):
    jobs = pages(api, f"/repos/{repo}/actions/runs/{run_id}/jobs", "jobs")
    job = next((job for job in jobs if job["name"] == "binaries"), None)
    if job is None or job["conclusion"] == "skipped":
        return "➖ Binary check: this change has no descriptor to check."
    if job["conclusion"] == "success":
        return f"✅ Binary check passed ([details]({job['html_url']}))."
    return (f"❌ Binary check failed ([details]({job['html_url']})). A binary that a package links, deploys or runs "
            "is published by xim and bound here (distribution policy M2, M3); a binary no build reads is listed in "
            "`tools/ci/binary-exceptions.txt` with the reason.")


def hook_line(hooks, body):
    if not hooks:
        return "➖ Hook: no `install()` is added or changed."
    names = ", ".join(f"`{path.replace('`', '')}`" for path in hooks[:20])
    if len(hooks) > 20:
        names += f" and others ({len(hooks)} in all)"
    if any(section_is_filled(body, heading) for heading in HOOK_SECTIONS):
        return f"✅ Hook: `install()` is added or changed in {names}; the description gives the reason, for review."
    return (f"❌ Hook: `install()` is added or changed in {names}; give the reason under \"Hook reason\" in the "
            "description (distribution policy M4).")


def fork_line(api, repo, pull):
    head = pull["head"]
    head_repo = (head.get("repo") or {}).get("full_name")
    if head_repo == repo:
        return "➖ Fork CI: not needed for a branch of this repository."
    if pull["user"]["type"] == "Bot":
        return "➖ Fork CI: not needed for a bot's pull request."
    if not head_repo:
        return "❓ Fork CI: the fork was deleted, so its runs cannot be read."
    try:
        runs = pages(api, f"/repos/{head_repo}/commits/{head['sha']}/check-runs?check_name=required", "check_runs")
        query = urllib.parse.urlencode({"state": "all", "head": head["label"], "base": "ci-base"})
        forks = api("GET", f"/repos/{head_repo}/pulls?{query}") or []
    except urllib.error.HTTPError as error:
        return f"❓ Fork CI: the fork's runs cannot be read (HTTP {error.code})."
    link = f"[fork PR]({forks[0]['html_url']})" if forks else "no fork PR against `ci-base` found"
    sha = head["sha"][:10]
    passed = [run for run in runs if run["conclusion"] == "success"]
    if passed:
        return f"✅ Fork CI: `required` passed on the fork for `{sha}` ([run]({passed[0]['html_url']}), {link})."
    if any(run["status"] != "completed" for run in runs):
        return f"⏳ Fork CI: `required` is still running on the fork for `{sha}` ({link})."
    if runs:
        return f"❌ Fork CI: `required` did not pass on the fork for `{sha}` ([run]({runs[0]['html_url']}), {link})."
    return (f"❌ Fork CI: no `required` run on the fork for `{sha}` ({link}). Open the pull request on your fork "
            "first and let it pass (distribution policy G6; steps in `CONTRIBUTING.md`).")


def compose(api, repo, run_id, pull):
    files = pages(api, f"/repos/{repo}/pulls/{pull['number']}/files")
    head_repo = (pull["head"].get("repo") or {}).get("full_name")
    hooks = changed_hooks(api, repo, head_repo, pull["head"]["sha"], pull["base"]["sha"], files) if head_repo else []
    return "\n".join([
        MARKER,
        "**Distribution policy check** ([policy](https://github.com/%s/blob/main/docs/specs/distribution-policy.md))" % repo,
        "",
        "- " + binary_line(api, repo, run_id),
        "- " + hook_line(hooks, pull.get("body")),
        "- " + fork_line(api, repo, pull),
    ])


def find_pull(api, repo, head_repo, branch, sha):
    """The open pull request whose head is `sha`; None when it has moved on or is closed."""
    owner = head_repo.split("/", 1)[0]
    query = urllib.parse.urlencode({"state": "open", "head": f"{owner}:{branch}"})
    return next((p for p in api("GET", f"/repos/{repo}/pulls?{query}") or [] if p["head"]["sha"] == sha), None)


def publish(api, repo, number, body):
    comments = pages(api, f"/repos/{repo}/issues/{number}/comments")
    mine = next((c for c in comments if c["user"]["type"] == "Bot" and c["body"].startswith(MARKER)), None)
    if mine is None:
        api("POST", f"/repos/{repo}/issues/{number}/comments", {"body": body})
    elif mine["body"] != body:
        api("PATCH", f"/repos/{repo}/issues/comments/{mine['id']}", {"body": body})


def main(api=github):
    env = os.environ
    repo = env["GITHUB_REPOSITORY"]
    pull = find_pull(api, repo, env["HEAD_REPO"], env["HEAD_BRANCH"], env["HEAD_SHA"])
    if pull is None:
        print("no open pull request has this head any more")
        return 0
    publish(api, repo, pull["number"], compose(api, repo, env["RUN_ID"], pull))
    print(f"commented on #{pull['number']}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
