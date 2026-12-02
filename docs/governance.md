# Governance

**English** | [简体中文](zh/governance.md)

How this index is maintained and how changes merge: policy lives in files
(humans and AI agents read the same documents), enforcement lives in branch
protection plus small bots, and the contract stays human-owned. This is a
deliberate experiment in self-governing maintenance for the AI era.

## Single source of truth

[`.github/MAINTAINERS.yml`](../.github/MAINTAINERS.yml) decides everything:

| Section | Meaning |
|---|---|
| `roles` | governance identities mapped onto GitHub repository roles, a one-line intro each, and the maintainers holding each seat |
| `tiers.manual` | path globs no bot may ever merge (Tier B) |

It is rendered into the README "Maintainers" table by
[`tools/render_maintainers.py`](../tools/render_maintainers.py) (PRs fail if
the committed render is stale; pushes to main open a bot PR with the refreshed
table). `.github/CODEOWNERS` mirrors the `tiers.manual` paths for GitHub's
required code-owner review — branch protection enforces CODEOWNERS,
MAINTAINERS.yml is the human-readable policy behind it.

**Claim a seat** by opening a PR that adds your login under the role's
`maintainers:` (with a one-line intro); promotion needs an approval from an
existing member of that role or the repository owner. Role appointments and
`tiers` changes are decided by the repository owner.

## Roles (the GitHub permission model)

Our identities are exact mirrors of [GitHub repository
roles](https://docs.github.com/en/organizations/managing-user-access-to-your-organizations-repositories/managing-repository-roles/repository-roles-for-an-organization),
so every row of the README table is backed by a real, enforced permission —
not a promise:

| Identity | GitHub role | Powers in this repo |
|---|---|---|
| Repository owner | `admin` | full access incl. sensitive/destructive actions; holds the contract (spec, CI, version floor); merges Tier B by hand |
| Core maintainer | `maintain` | repo management without sensitive or destructive actions; CI/release coordination |
| Committer | `write` | push, approve/merge PRs, act as code owner; the `/merge` gate requires this level |
| Active contributor | `triage` + `moderate` | issues/PRs without code access — labels, assignment, close/reopen, plus editing any issue's title/body, locking issues, transferring issues, hiding comments |
| Contributor | `read` (default) | view, discuss, send PRs from forks |

**Triage vs Moderate** (the two `active` roles): Triage *sorts and routes*
(labels, assignment, close/reopen, milestones, duplicates, review requests);
Moderate *adds editing and enforcement* — it can rewrite any issue's title
and body, edit any issue comment, lock issue conversations, transfer issues
and create/edit labels and milestones. Moderate is issue-centric and grants
nothing extra on PRs (locking a PR conversation already needs `write`); it
went GA on 2026-10-28. In this repo Moderate is the natural seat for
issue-normalization agents; Triage is the community seat. Neither can approve
or merge anything.

## Merge tiers

### Tier A — packages and tests

A PR whose changed files all live outside `tiers.manual` (`pkgs/**`,
`tests/**`, docs, …) merges once its quorum is met:

1. `MIN_APPROVALS` (currently 1) approvals from users with write access,
   excluding the PR author;
2. every check run on the head SHA completed and successful;
3. every commit status successful (this is where the update bot's
   `xpkgindex-update/ci` aggregate status enters the gate).

Two paths, same quorum:

- **Native auto-merge** — the author enables it; GitHub merges when branch
  protection is satisfied. Good for ordinary PRs you watch converge.
- **`/merge`** — a user with write access comments `/merge`; the gate
  re-checks approvals, check runs and statuses at run time, then squash-merges
  and says who approved. Anything short of the quorum is reported back on the
  PR, nothing is merged.

### Tier B — official infrastructure

The `tiers.manual` paths — `.github/workflows/**`, `.github/CODEOWNERS`,
`.github/MAINTAINERS.yml`, `index.toml`, `mcpp.toml`,
`docs/repository-and-schema.md`, `docs/governance.md`. `/merge` refuses any
PR touching them, no matter how green it is: these files are merged by a
human, in the GitHub UI, on purpose.

Why humans keep these: they decide what every client can resolve and who may
merge what next. `index.toml`'s floor only moves when a descriptor genuinely
stops being readable (an old client losing the whole index is the failure
mode); the engine pin couples caches and CI budgets — the cost notes in
`validate.yml` are the record. A bad package merge is bounded by the weekly
full regression; a bad policy merge is unbounded. That asymmetry is the whole
tiering.

## Why AI review is a status, not an approval

GitHub requires a human to be accountable for a PR approval, and machine
approvals do not count toward mergeability. A PR author can never approve
their own PR — which includes the update bot's daily PRs. So automated review
enters the gate the same way the update bot's CI does: as a **commit status
with veto power**. The planned AI reviewer posts `ai-review/approved` or
`ai-review/blocked` on the head SHA; `blocked` stops `/merge`, `approved`
never suffices alone — a human approval is always additionally required. It
reviews the diff and CI facts, not PR prose (prompt-injection surface).

## Branch-protection checklist (one-time repo settings)

- Require a pull request before merging: 1 approval; **require review from
  Code Owners**; dismiss stale approvals; require approval of the most
  recent push.
- Require status checks before merging: `validate`.
- Allow auto-merge; allow GitHub Actions to create and approve pull requests
  (the bots' PRs need this); restrict merge methods to squash.

Branch protection remains the hard floor: every `/merge` is re-validated
against it server-side, and the gate's checks are advisory on top.

## Escalation

- A PR stalls with no maintainer response for 72h: anyone may ping the
  committers on the PR.
- Still stalled after 7 days: the repository owner may merge a Tier A PR by
  hand with a note, or promote a new committer (PR against MAINTAINERS.yml).
- Disputes about roles, tiers or CI: repository owner, human, manual — by
  design.

## Security notes

`/merge` acts only for users with write access (checked per invocation, bots
excluded by the workflow guard). The gate never trusts the comment context
beyond identifying it: it re-reads the PR, its reviews, its checks and the
tier manifest at run time. Every automated merge is a squash commit whose
subject names the PR, so the audit trail is the history itself.
