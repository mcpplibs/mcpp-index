# Governance

**English** | [简体中文](zh/governance.md)

How this index is maintained and how changes merge: policy lives in files
(humans and AI agents read the same documents), enforcement lives in branch
protection plus small bots, and the contract stays human-owned. This is a
deliberate experiment in self-governing maintenance for the AI era.

## Single source of truth

[`.github/MAINTAINERS.yml`](../.github/MAINTAINERS.yml) decides everything:

| Field | Meaning |
|---|---|
| `duty` | what the domain is responsible for |
| `scope` | path globs the domain owns (also the Tier-B marker, see below) |
| `intro` | one-line description shown in the README |
| `maintainers` | clickable GitHub logins, several per domain |
| `merge` | `manual` (Tier B) or `auto` (Tier A) |

It is rendered into the README "Maintainers" tables by
[`tools/render_maintainers.py`](../tools/render_maintainers.py) (PRs fail if
the committed render is stale; pushes to main open a bot PR with the refreshed
tables). `.github/CODEOWNERS` mirrors the same scopes for GitHub's required
code-owner review — branch protection enforces CODEOWNERS, MAINTAINERS.yml is
the human-readable policy behind it.

**Claim a domain** by opening a PR that adds your login (and a one-line intro)
under `maintainers:`; the PR needs an approval from the domain's current
maintainers. New domains and any change to a `merge` tier are decided by the
infra domain.

## Roles

| Role | Who | Powers |
|---|---|---|
| Owner (infra domain) | listed in MAINTAINERS.yml | spec/CI/floor decisions; merges Tier B by hand; stall fallback |
| Domain maintainer | listed per domain | approves/rejects PRs inside the domain scope; claims slices |
| Contributor | anyone | opens PRs; passes the same gates |
| Update bot | `xpkgindex-update` | daily version PRs + aggregate CI status; never merges |
| Wall bot | `thanks-contributors` | weekly contributor-wall PR; never merges |
| Merge gate | `merge-gate.yml` | merges Tier A PRs on `/merge` when the quorum is met; refuses Tier B |

## Merge tiers

### Tier A — `merge: auto` (packages and tests)

A PR whose changed files all live inside `auto` domains (`pkgs/**`,
`tests/**`) merges once its quorum is met:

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

### Tier B — `merge: manual` (official infrastructure)

The scopes listed under `manual` domains — `.github/workflows/**`,
`.github/CODEOWNERS`, `.github/MAINTAINERS.yml`, `index.toml`, `mcpp.toml`,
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

- A PR stalls with no maintainer response for 72h: anyone may ping the domain
  maintainers on the PR.
- Still stalled after 7 days: the infra owner may merge a Tier A PR by hand
  with a note, or delegate the domain to a new maintainer (PR against
  MAINTAINERS.yml).
- Disputes about policy, tiers or CI: infra domain, human, manual — by design.

## Security notes

`/merge` acts only for users with write access (checked per invocation, bots
excluded by the workflow guard). The gate never trusts the comment context
beyond identifying it: it re-reads the PR, its reviews, its checks and the
tier manifest at run time. Every automated merge is a squash commit whose
subject names the PR, so the audit trail is the history itself.
