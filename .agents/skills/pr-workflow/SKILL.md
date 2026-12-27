---
name: pr-workflow
description: How a change reaches main in mcpp-index - the fork's pull request first, then the index's, the description it needs, the required check, and what never to do. Use whenever you are about to commit, push or open a pull request in this repository.
---

# Pull request workflow

`main` is the index every mcpp user resolves against. No change goes to it except through a pull request whose
`required` check passed. The rules are [the distribution policy](../../../docs/specs/distribution-policy.md)
(G6, G7, M4, M5); this page is the steps.

## 1. Branch from the latest `main`

```bash
git fetch upstream main                      # upstream = mcpplibs/mcpp-index; `origin` for a branch in this repository
git switch -c <type>/<scope> upstream/main   # feat/<pkg>, fix/<pkg>-<what>, docs/<what>
```

One concern a pull request. `git add <files>`, never `git add .`.

## 2. Open it on your fork first

A contributor whose branch is in a fork opens the pull request on the fork, lets it pass, then opens it on the index
from the same branch. The fork's `main` is not touched.

```bash
# once: enable Actions on the fork's Actions page (a fork has them off)
git push origin upstream/main:refs/heads/ci-base     # the base to compare against, on the fork
git push -u origin <branch>
gh pr create --repo <you>/mcpp-index --base ci-base --head <branch> --body-file <description.md>
gh pr checks <number> --repo <you>/mcpp-index
```

- Passed: `required` succeeded, the other jobs succeeded or were skipped. A failure of infrastructure the change does
  not touch is listed with its link and the reason.
- The fork has its own caches, so its first run is cold.
- A later push updates both pull requests: update the link and the head SHA. After a rebase, push `ci-base` again.
- Exempt: the update bot, and maintainers whose branch is in `mcpplibs/mcpp-index`. A change that starts no job
  writes `N/A`.

## 3. Then on the index

```bash
gh pr create --repo mcpplibs/mcpp-index --base main --head <you>:<branch> --title "<title>" --body-file <description.md>
```

Fill in [the template](../../../.github/pull_request_template.md): what changed, the type, the fork's run, the reason
for a hook, the source, producer and licence of a binary, what was not verified, `Authorship:`.

**Before posting** (G7), remove local paths, user names, e-mail addresses, host names and tokens from the description
and from any log in it: an edit keeps the old text in the history.

## 4. Watch CI

```bash
gh pr checks <number> --repo mcpplibs/mcpp-index
```

| Job fails | Look at |
|---|---|
| `lint` | the `::error` lines: grammar, names, mirrors, namespaces and references |
| `binaries` | the step summary names the files. Publish the binary with xim and bind it, or list a file no build reads under `[unused]` in `tools/ci/binary-exceptions.txt` with the reason |
| `workspace (...)` | the failing member's log; a member known to fail names its issue in `tests/data/known-red.tsv` |
| `mirror-cn-reachable` | the CN asset is missing or differs: [cn-mirror](../../../docs/cn-mirror.md) |

Fix locally and push a new commit; do not force-push a reviewed pull request, and do not dispatch workflows by hand to
make a red one green.

## 5. Merge (maintainers)

Squash, when `required` is green and the review is done. A runner that cannot be had (a macOS queue) is a reason an
administrator may merge past a check, with the evidence in the pull request; a failing check is not.

## Never

| Action | Why |
|---|---|
| push `main` | it bypasses CI |
| merge with failing or unfinished checks | it ships what was not verified |
| `install()` that downloads or builds a binary | binaries come from xim (M2, M4) |
| one pull request of unrelated changes | hard to review and to revert |
