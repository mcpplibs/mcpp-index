# tests/

What this index checks, by kind. The scripts CI runs them with are in `tools/ci/`.

| Directory | Holds | Run by |
|---|---|---|
| `members/<name>/` | A workspace member: a project that consumes packages of this checkout and asserts behavior in `tests/*.cpp`. | `workspace` job; `bash tools/ci/run_members.sh <name>` |
| `members/mwrap/<name>/` | The same, for `mcpplibs.mwrap.*` wrappers. No `[indices]`: the runner gives them the whole checkout as the built-in index. | the same |
| `standalone/versions/<namespace.name>/` | A consumer built at **every version** its descriptor lists, for a package a member cannot cover (the workspace root pins it, or old versions must keep building). `mcpp.toml.in` has `@VERSION@` and `@INDEX@`; `main.cpp` is given the version, exits 0 and prints `ok`. | `package-versions` job |
| `standalone/openkal/` | The openkal compatibility measurement (docs/openkal-compat.md). | `openkal-compat.yml` |
| `lint/` | Static checks of descriptors, `check_*`. | `lint` job |
| `data/` | Tables that CI reads: `member-timings.tsv` (shard planning), `known-red.tsv`, `versions-not-installing.tsv`, `installed-templates.tsv`. | several jobs |
| `fixtures/` | Headers that members share. | |

## Rules

- **A new test of a package is a member**: `members/<name>/` (`name` is the package name without
  `compat.` / `mcpplibs.`; a module package uses `<name>-module`), added to `[workspace].members` of the
  root `mcpp.toml`. A test that can pass without the package doing its work is not a test.
- A member builds one version. To keep other versions building, add a project under
  `standalone/versions/`; no workflow edit is needed, the versions are read from the descriptor.
- An installed-archive check (default template, relocated program) of a member is a row of
  `data/installed-templates.tsv`, not a workflow step.
- Scripts that CI runs go in `tools/ci/`, their unit tests in `tools/ci/tests/`; a check of
  descriptors goes in `lint/`.

## What a change selects (`tools/ci/select.sh`)

| Changed | Selected |
|---|---|
| `pkgs/…/<x>.lua` | the members whose dependency graph holds the package; its `standalone/versions` project |
| `members/<m>/…`, `members/mwrap/<m>/…` | member `<m>` |
| `standalone/versions/<p>/…` | that project |
| `lint/`, `data/`, `standalone/openkal/`, docs, `tools/` outside `tools/ci/` | no member |
| `tools/ci/`, the workflow, anything unclassified | what the diff names; the full workspace on a scheduled or manual run |

To see what a branch would select:

```bash
EVENT_NAME=pull_request BASE_REF=main GITHUB_ENV=/tmp/env GITHUB_OUTPUT=/tmp/out bash tools/ci/select.sh
```
