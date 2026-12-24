# Repository layout, schema, CI and key files

**English** | [简体中文](zh/repository-and-schema.md)

Module wrapper descriptors use `pkgs/mwrap/<lib>.lua` and their consumers use `tests/members/mwrap/<member>/`; see [the mwrap specification](mwrap.md). Build plugins (`<owner>.mplugin.<name>`) and the mcpp project's own packages use `pkgs/mcpp/<full id>.lua`; see [build plugins](build-plugins.md). The category is flat and published unchanged. The workspace test source uses the current pinned mcpp; `index.toml` separately states the descriptor compatibility floor.

## Repository layout

```
pkgs/<x>/<name>.lua          descriptors. <x> is the initial of the full package name (nlohmann.json → n, imgui → i)
pkgs/compat/<name>.lua       the compat.* packages this index maintains
pkgs/mwrap-compat/<name>.lua the compat.* packages the mwrap collection needs: written in mcpplibs/mwrap (mcpp/index), copied here by
                             `tools/compat_index.py sync` when a mwrap version is submitted, not edited here; tools/mwrap-compat/SYNC.toml holds its hash
mcpp.toml                    workspace manifest (the members list); it states no [indices]
tests/members/<member>/     one test project per library (a workspace member; <member> is the package name minus its
  mcpp.toml                  prefix, or <name>-module for module packages). Members consuming compat write
                             [indices] compat = { path = "<to the root>" }; members consuming another namespace write
                             that one instead (module packages use default) — one project-level index repo per member,
                             see "Index redirection" below. Dependencies gate themselves per platform
                             ([target.'cfg(...)'])
  tests/*.cpp                behavioral assertions (standalone main; a non-zero exit code is a failure)
tests/lint/check_mirror_urls.lua  lint: GLOBAL+CN table completeness, and that CN points at mcpp-res
tests/lint/check_package_name.lua lint: identity shape (name is a single atomic segment, hierarchy belongs to namespace)
tests/lint/check_reserved_namespace.lua lint: a namespace is not a reserved second segment of `mcpp.` (core, plugins, deps, rules, dist, tools); an `<owner>.mplugin` owner is not mcpp, a reserved name or a kind segment
tests/lint/check_mplugin_layout.lua lint: `<owner>.mplugin` descriptors are in pkgs/mcpp/, whose files are namespace `mcpp` or build plugins; identifiers
tests/lint/check_mwrap_repo_identity.lua lint: mwrap hosting class (official `mcpplibs.mwrap.<lib>` ↔ `mcpplibs/<...>-m`; personal `<owner>.mwrap.<lib>` ↔ `<owner>/<...>-m`, owner lower-case; repo, GLOBAL urls and descriptor file name agree)
tools/ci/list_cn_urls.lua       extracts the CN urls for mirror-cn-reachable
tools/ci/run_members.sh         runs workspace members one at a time and times each. The entry point used both by CI
                             and locally; see "Running workspace members locally" below
tools/ci/plan_shards.lua        assigns members to shards from measured times. Called once by the `select` job, and by
                             run_members.sh --shard, so both produce the same split
tests/data/member-timings.tsv     the measured per-member wall-clock plan_shards.lua reads. Refreshed deliberately from
                             the member-timings artifact rather than written back on every run
README.md                    index overview and contribution entry point (README.zh-CN.md is the Chinese version)
tests/README.md              the layout of tests/ and tools/ci/
.github/workflows/validate.yml   CI: lint / mirror-cn-reachable / package-versions / select / workspace (sharded per
                             platform on a full run) / timings
.agents/docs/<date>-*.md     the design-document convention
docs/                        contributor reference documentation (this directory; docs/zh/ holds the Chinese version)
tools/gtc                    the gitcode CLI, see cn-mirror.md
tools/compat-ffmpeg/ etc.    descriptor regeneration pipelines for the large compat packages
.xpkgindex.json              site configuration (title, links, install template); rarely needs changing
```

## Where a compat package is, and who maintains it

Every package of namespace `compat` is `<name>.lua` in one of two directories, and a lint (`tests/lint/check_compat_layout.py`) holds it:

- `pkgs/compat/`: maintained here, with its consumer test in `tests/members/` and, where a release series can be followed, its update bot
  (`extensions.autoupdate`).
- `pkgs/mwrap-compat/`: the packages the [mwrap](https://github.com/mcpplibs/mwrap) collection needs (its features' `compat.<lib>`
  dependencies, its test projects, and what those depend on). They are written in mwrap (`mcpp/index/pkgs/compat/`), where they are tested
  with the wrappers, and copied here by `python3 tools/compat_index.py sync` when a mwrap version is submitted to this index, in the same
  pull request as `pkgs/mwrap/mwrap.lua`. **Do not edit them here and do not add `extensions.autoupdate`**: the lint compares the directory
  with `tools/mwrap-compat/SYNC.toml` (`tree_sha256`, the SHA-256 of the lines `<name>.lua NUL <sha256 of the file> LF` in name order). Problems and pull
  requests about them go to mcpplibs/mwrap. A repository administrator may, in a special case, change one here: the pull request also
  updates `tools/mwrap-compat/SYNC.toml` (the hash, and `hotfix = "<why>"`) and the same change is made in mwrap, whose next sync acknowledges it.
- A package moves between the two with `git mv` (its identity is what it declares, so no version is lost); moving one into
  `pkgs/mwrap-compat/` ends its update bot, so it is decided package by package, and the descriptor first goes to mwrap's `mcpp/index`.
  The consumer tests in `tests/members/` of a mirrored package stay here and test the mirror.

## External repositories and documentation

- mcpp itself: https://github.com/mcpp-community/mcpp (a local clone usually exists at
  `/home/speak/workspace/github/mcpp-community/mcpp`). `mcpp --version` should match CI; `src/manifest.cppm`,
  `src/modgraph/scanner.cppm` and `src/build/prepare.cppm` are authoritative for feature and glob behavior.
- The xpkg extension schema (authoritative):
  https://github.com/mcpp-community/mcpp/tree/main/docs/spec (the "mcpp ext" link in this
  repository's `.xpkgindex.json`). For the V1 xpkg spec see `docs/V1/xpackage-spec.md` in `d2learn/xim-pkgindex`
  (url-template is around line 172).
- The CN mirror organization: gitcode `mcpp-res`.

## Descriptor schema cheat-sheet (Form B inline)

Required `package` fields: `spec`, `namespace`, `name`, `description`, `licenses`, `repo`, `type="package"`, `xpm`,
`mcpp`.

### Package identity: `(namespace, name)`

Identity is a pair — **`namespace` is a dotted hierarchical path, `name` is a single atomic segment**. Hierarchy always
goes in `namespace` (mcpp SPEC-001 §3.2, see
[`docs/spec/package-identity.md`](https://github.com/mcpp-community/mcpp/blob/main/docs/spec/package-identity.md) in
the mcpp repository):

```lua
namespace = "compat",        name = "zlib"      -- 
namespace = "mcpplibs.capi", name = "lua"       -- multi-level namespace
namespace = "mcpplibs",      name = "capi.lua"  -- the short name still carries a dot
```

The last one is rejected rather than reinterpreted: the extra dot inside `name` describes a namespace **nobody ever
declared**. mcpp used to split on the last dot and silently invent `(mcpplibs.capi, lua)`; since 0.0.106 it rejects.

**The compatibility shape**: descriptors published before SPEC-001 repeat the namespace inside `name`
(`namespace="compat", name="compat.zlib"`) and are still accepted — the prefix is stripped before the check, the wire
key is the literal `name`, and both spellings install. This repository has been migrated wholesale to the short form.

**The same short name can coexist across namespaces**: there are three such pairs here today — `compat:imgui` and the
default namespace's `imgui`, `compat:ffmpeg` and `ffmpeg`, `compat:lua` and `mcpplibs.capi:lua`. This needs
xlings >= 0.4.69 ([xlings#381](https://github.com/openxlings/xlings/issues/381)); `(namespace, name)` has to be
unique, `name` alone does not.

**File names play no part in resolution** and can be anything. `<name>.lua` or `<namespace>.<name>.lua` is recommended
(it hits mcpp's fast path), but descriptors are discovered by the **identity they declare**, so another name still
resolves.

`xpm.<linux|macosx|windows>.<bare version>`:

- `url`: a string, or a `{ GLOBAL=…, CN=… }` table (this repository uses the table form throughout).
- `sha256`: required, and equal to the digest of the actual downloaded bytes.
- A version's value is a table written in place.

Versions every platform shares are written once. One platform's table states them; each other platform refers to it
and states beside the reference only what is its own:

```lua
xpm = {
    linux   = { ["1.8.9"] = { url = "…", sha256 = "…" } },
    macosx  = { ref = "linux" },
    windows = { ref = "linux", deps = {} },   -- linux has deps that windows does not take
},
```

A platform that refers to another (`ref = "<platform>"`, or `inherits = "<platform>"`; xlings reads both from
libxpkg 0.0.64) holds the versions it does not state itself, and its `deps` when it states none (`deps = {}` states
none). A platform that states other versions than a third one keeps its own table: a supported mcpp release before
2026.12.4.1 reads a referring platform as the versions every platform with a table shares.

`platform_rows` (a platform package's entry; mcpp >= 2026.11.17.1 reads it, an earlier mcpp ignores it): the rows
the platform serves, for the rows mcpp's own target table has no platform for (mcpp SPEC-013 §14) — a row the engine
does not know, a `planned` row, a row no built-in provider serves on the host. A build that names such a row and no
platform takes the one whose entry lists it. The list is derived, never written by hand:
`python3 tools/platform_rows.py write pkgs/<x>/<name>.lua` reads the manifest of the newest version and lists
`[platform] targets`, `[[platform.define]]` and `[[platform.provider]] serves` (a pattern stands for the rows it
matches), and of `[platform.hosted] targets` only the rows the engine does not know or holds as `planned`, so no
entry claims a host's own row. A platform whose rows are all the engine's lists none. With no file named, `write`
renews every entry that lists its rows; a new platform's entry is named. The lint job runs
`tools/platform_rows.py check`: every list matches its manifest, and a row has one platform.

`mcpp` (common keys):

| Key | Description |
|---|---|
| `language` | usually `"c++23"` |
| `import_std` | mostly `false` |
| `c_standard` | for C sources: `"c99"` or `"c11"` |
| `modules` | for module libraries: `{ "x.y" }` |
| `include_dirs` | glob list; the header directories exposed to consumers |
| `generated_files` | `{ ["relative/path"]="content string" }`; mcpp >= 0.0.85 supports Lua long-bracket `[==[…]==]` multi-line strings (recommended — readable and reviewable), and escaped single-line strings still work |
| `scan_overrides` | `{ ["glob"]={ provides={…}, imports={…} } }`; declarative scan results — a matching file skips the M1 text scan (for upstream module units with conditional import guards, such as fmt's src/fmt.cc). Reconciled automatically against the compiler's P1689 output at build time, so a wrong declaration fails loudly (mcpp >= 0.0.85) |
| `sources` | glob list; the sources compiled into the lib |
| `cflags` / `cxxflags` / `ldflags` | appended to the corresponding rule |
| `targets` | `{ ["name"]={ kind="lib"/"bin", main=…, soname=… } }` |
| `features` | `{ ["f"]={ sources={…}, defines={…}, deps={…}, implies={…}, requires={…} } }`; an active feature's `defines` reach the package's own TUs and every TU that receives its include directories (an interface contribution); a define every consumer needs, such as a static library's `CURL_STATICLIB` or `LZMA_API_STATIC`, is a `staticlib` feature that `default` implies (`compat.curl`, `compat.c-ares`, `compat.xz`) |
| `deps` | `{ ["ns.name"]="ver" }`, flat or dotted; the same shape inside a feature |

### Retiring a package

A published package is not deleted, and keeps resolving, even when its name was wrong. Say in the descriptor that new
projects should not take it up:

```lua
package = {
    status    = "deprecated",            -- no longer maintained
    successor = "mcpplibs.mwrap.boost",  -- optional: moved or renamed to this package of the index
}
```

The site marks it in every listing and links the successor.

## Index redirection (`[indices]`)

What the test surface has to validate is **the descriptors in the checkout**, not the published remote index, and
`[indices]` is what redirects a namespace into this repository to make that happen.

**One per member**: a member that tests a namespace of this checkout states it, `[indices] <ns> = { path = "<to the
root>" }`, its relative path anchored at the member. The root states none. A root's `[indices]` reached members by
position, a reading mcpp deprecated in 2026.10.10.1 and removes in 2027.1, and `[workspace.indices]` merges with a
member's entries by name: a member naming the checkout under another namespace would hold it twice, which mcpp
refuses (`index-location-named-twice`), and an mwrap member would hold it beside its candidate index.

**Why one namespace per member**:

- The index table is **keyed by namespace**. Declared under a name no dependency ever requests, the index is simply
  never registered, and resolution silently falls back to the published remote index — at which point what is under
  test is not this checkout at all.
- Declaring the same path under several namespaces does register all of them, but they become N independent project
  repos, and any lookup afterwards fails with an N-way ambiguity (physically the same descriptor;
  [mcpp#238](https://github.com/mcpp-community/mcpp/issues/238) /
  [xlings#374](https://github.com/openxlings/xlings/issues/374) — a silent exit 1 before xlings 0.4.69, a loud error
  since).

**The cross-namespace trade-off**: a single member cannot resolve two namespaces from this checkout. `tests/members/asio-ssl`
exploits that deliberately: it states `compat` alone, so asio itself comes
from the published remote index while its `ssl` feature dependency `compat.openssl` resolves from this checkout —
which means **an unmerged compat descriptor can be validated through an already-published consumer**. The local asio
descriptor is covered the other way round, by `tests/members/asio-module`.

**Bare-name dependencies are out of scope**: the redirect is keyed by the **requesting** side's namespace, and a bare
`eigen = "5.0.1"` is a request issued in the default namespace — so it resolves from the remote index even though it
eventually lands on a `compat` descriptor. Members therefore always use the qualified spelling; bare-name resolution
itself is covered by upstream mcpp's e2e 165.

## The index version contract (index.toml)

`index.toml` at the repository root declares `[index] min_mcpp` — the oldest mcpp version able to resolve every
descriptor in this index. The contract travels with the tree: `publish_mcpp_index.sh` packs it into the artifact, and
a git clone or an `[indices] path =` local index carries it naturally. mcpp >= 0.0.85 checks it when opening an index
tree and reports `E0006` plus upgrade guidance on a violation (with `MCPP_INDEX_FLOOR=ignore` as a debugging escape
hatch).

The rule (mechanically enforced by lint, not by discipline): **floor first, new grammar after** — lint runs
`xpkg parse` with the mcpp version CI pins (strict: an unknown key fails), so a descriptor that needs newer
grammar/keys physically cannot land on main before `MCPP_VERSION` and `min_mcpp` are raised in lock-step. Reproduce
locally with `mcpp xpkg parse pkgs/<x>/<name>.lua`.

## CI behavior (validate.yml)

- What lives where under `tests/` and `tools/ci/`: [tests/README.md](../tests/README.md).
- Triggers: a PR (touching `pkgs/**/*.lua`, `tests/**`, `tools/ci/**`, either README, `mcpp.toml`, `index.toml` or this
  workflow), a push to main, the weekly cron, and manual dispatch. A PR's new commit cancels its running
  validation (`concurrency`); a push, the cron and a manual run are never cancelled. Dispatch takes a `cache` input — `global`, the default, or
  `local`. Under `local` every member rebuilds every dependency from scratch, which isolates a member's own cost from
  what it inherited from the members that ran before it; that is the condition per-member times should be compared
  under, and it is also far slower.
- `env.MCPP_VERSION` is the mcpp version every job uses; local verification should match it.
- `lint` (always runs): lua syntax via `loadfile(f,'t')`; `spec=`/`name=`/`xpm=` must be present; leading-v versions
  are rejected; runs `check_mirror_urls.lua`; runs `check_package_name.lua` (identity shape, see "Package identity"
  above); runs `check_reserved_namespace.lua` (the build-plugin naming rule, docs/package-types.md §I); then runs `mcpp xpkg parse` over every descriptor with the mcpp version CI pins (strict — an unknown key
  fails). `xpkg parse` in mcpp >= 0.0.106 enforces the identity shape itself, which makes the lua lint an earlier and
  cheaper redundant gate. `check_xpm_form.lua` holds the form of `xpm` to what every supported mcpp release reads
  as the installer does: every platform and every version is a table written in place (a supported release before
  2026.12.4.1 reads a version stated through a local table, `versions["1.2.1"]`, as revision 0 while the installer
  records its real one, and every build reinstalls the package); versions every platform shares are written once
  and referred to; a reference names a platform `xpm` has a table for, and no chain of references is a cycle.
- `every-listed-version`: every version a changed descriptor lists for linux is fetched once (`mcpp fetch` in a
  project of its own, against the checkout as the built-in index): the archive downloads, `install()` runs, and mcpp
  reads the manifest. Members test one version of a package; this runs the branches an `install()` takes for the
  others (`tools/ci/install_every_version.py`). Only what the change can have changed is installed: a change of the
  code outside `xpm` (comments are not code) or of the platform's `deps` installs every listed version; otherwise the
  versions whose entry is new or reads differently once references are resolved (`tools/ci/xpm.lua`), so a version
  bump installs the new version and an edit of comments installs nothing. A published version is not removed, so a listed version that does not install is a line of
  `tests/data/versions-not-installing.tsv` with its reason: the job expects it to fail, and fails when it installs so
  that the line is removed.
- `package-versions`: a package with a project under `tests/standalone/versions/<namespace.name>/` is built and run at
  every version its descriptor lists, on every platform that lists it (`tools/ci/version_matrix.py`); it runs when the
  descriptor or the project changes, and on a full run.
- `installed gRPC template` runs on a full run and when a gRPC or protobuf descriptor, or the check itself, changes.
  The other installed-archive checks run inside the workspace shard that builds their member, as rows of
  `tests/data/installed-templates.tsv`.
- `mirror-cn-reachable` (always runs): `curl`s each CN url; all must return 200.
- `select`: decides the entire plan once and emits it to the runners as data. Three questions are answered here
  rather than on each runner — which members run, how many shards each platform gets, and which members land on
  which shard.
  - Selective member testing: `git diff` maps changed files to the affected members — a PR's diff against its base,
    a push's the merge it carries (`pkgs/<x>/<lib>.lua` → members whose mcpp.toml references `<lib>`;
    `tests/members/<m>/**` → member `<m>`). The weekly schedule and a manual dispatch run the full workspace. A
    change the diff does not bound — this workflow file, a non-member edit to the workspace manifest, a shared test
    script — selects only what the diff names, and the run summary states it. Documentation-only and `tools/`-only changes
    select nothing.
  - Sharding applies to full runs only — a selective run is one job per platform. The shard count per platform is
    the platform's measured work (`lua5.4 tools/ci/plan_shards.lua <platform> 0 0`) at about 70 minutes a shard, capped
    per platform: linux 10 (its llvm leg three more), macOS 8, Windows 8. The cap is the job's 90-minute timeout, not
    the runner concurrency: wall-clock is `ceil(shards / concurrency) × slowest-shard`, so shards beyond the
    concurrency queue and still finish, while a shard over the timeout is cancelled. Each shard pays its own
    checkout, mcpp download and cache restore. Re-measure the concurrency with:
    `gh api repos/<owner>/<repo>/actions/runs/<id>/jobs --paginate --jq '[.jobs[]|select(.status=="in_progress")]|length'`
  - The assignment itself comes from `tools/ci/plan_shards.lua`. It reads `tests/data/member-timings.tsv` and packs
    longest-first onto the least-loaded shard; ties break toward the shard already holding members with overlapping
    dependencies, because shards share no build cache and a dependency landing on two shards is built twice. A
    member with no recorded time is charged the median, so a newly added member is assumed neither free nor huge.
    Against round-robin on the real workspace the slowest linux shard falls from 4158s to 3706s and the spread from
    47% to 15%. One floor no split can beat remains: the single slowest member, `grpc-module` at 1701s.
  - Planning runs here, on linux, because it needs lua: windows has no apt or brew, and Homebrew installs `lua`
    rather than `lua5.4`.
- `workspace (<platform> <shard>/<count>)`: the whole test surface is one mcpp workspace and the **only build/run
  channel** — there is no shell-driven exception (the public module packages imgui/ffmpeg/opencv/tinyhttps are
  ordinary members too, resolving from the checkout through a member-level `[indices] default = { path = "../../.." }`,
  mcpp >= 0.0.97; members consuming `compat` state `[indices] compat = { path = "../../.." }`, see "Index redirection" above). The
  shard suffix appears only where the platform is actually split.
  - Members run through `tools/ci/run_members.sh`, the same script used locally. A timing table that exists only in CI
    cannot be consulted while deciding what to optimise, and a local harness that differs from CI measures something
    else.
  - The package build cache is global, which is mcpp's default. The step formerly set `MCPP_BUILD_CACHE: local` to
    work around mcpp#344, in which one cache entry could hold two object layouts; mcpp 2026.8.3.4 keyed the cache per
    package with the consumer-dependent layout included, so the reason no longer holds. Keeping the bypass was
    expensive: under `local`, 59 members that largely share abseil, protobuf and opencv rebuilt each of them from
    scratch, and a full linux run reached 2h30m — past the timeout, so it produced no result at all.
  - The `~/.mcpp/registry` cache carries the toolchains and the already-built compat packages, so a repeat run is
    incremental and fast. Its key is computed once, in a step of its own, from `git ls-files -s` over the tracked
    inputs — never with `hashFiles()`, which globs the working tree and would re-hash the multi-GB build output under
    `tests/members/*/target` when actions/cache re-evaluates the key in its post (save) step (that blew past the
    runner's 120s template-evaluation cap on windows).
  - The published index is refreshed before testing. Most members resolve everything from the checkout, but a member
    redirecting a namespace other than `compat` takes the rest from the published index, whose snapshot is whatever
    the pinned mcpp release vendored — older than main by construction, and never moved by anything else in the run.
- `timings`: merges the per-shard timing artifacts into one ranking per platform in the run summary, and publishes
  the combined table as the `member-timings` artifact. Sharding otherwise hides where the time goes, since each
  runner reports only its own slice. The table is not committed automatically: a number that rewrites itself on
  every run makes every diff noisy and silently absorbs a one-off slow runner. Refresh `tests/data/member-timings.tsv`
  from that artifact when the numbers have actually moved.

## Reproducing lint locally (equivalent to the CI lint job)

```bash
fail=0
for f in pkgs/*/*.lua; do
  lua5.4 -e "assert(loadfile('$f','t'))" >/dev/null 2>&1 || { echo "SYNTAX $f"; fail=1; }
  for n in 'spec *=' 'name *=' 'xpm *='; do grep -q "$n" "$f" || { echo "MISS $n $f"; fail=1; }; done
  grep -nqE '\["v[0-9]+|\["[^"]+"\][[:space:]]*=[[:space:]]*"v[0-9]+' "$f" && { echo "LEADING-V $f"; fail=1; }
  lua5.4 tests/lint/check_mirror_urls.lua "$f" >/dev/null 2>&1 || { echo "MIRROR $f"; fail=1; }
  lua5.4 tests/lint/check_package_name.lua "$f" || fail=1
  lua5.4 tests/lint/check_reserved_namespace.lua "$f" || fail=1
  lua5.4 tests/lint/check_mwrap_repo_identity.lua "$f" || fail=1
done
lua5.4 tests/lint/check_xpm_form.lua pkgs/*/*.lua || fail=1
[ $fail -eq 0 ] && echo "ALL LINT PASS"
```

Every listed version of the descriptors a change touches, as the `every-listed-version` job installs them:

```bash
export MCPP_HOME="$(mktemp -d)"
python3 tools/ci/prepare_builtin_index.py --home "$MCPP_HOME"
python3 tools/ci/install_every_version.py --mcpp "$MCPP" --base origin/main $(git diff --name-only origin/main -- 'pkgs/*/*.lua')
```

## Running workspace members locally

`tools/ci/run_members.sh` is the entry point CI uses, so a local run measures the same thing under the same split:

```bash
bash tools/ci/run_members.sh --all                             # every member
bash tools/ci/run_members.sh opencv-module protobuf            # named members
bash tools/ci/run_members.sh --all --shard 1/3                 # exactly what CI's linux shard 1 runs
bash tools/ci/run_members.sh --all --shard 0/2 --platform windows
bash tools/ci/run_members.sh --all --cache local               # bypass the package build cache
```

Shard indices are 0-based, and `--shard` delegates to `tools/ci/plan_shards.lua` — the script the `select` job calls —
so shard N locally holds the members shard N holds in CI. Without lua on `PATH` it falls back to round-robin and
says so. `--platform` chooses which column of `tests/data/member-timings.tsv` to read and defaults to the host.

`MCPP` selects the binary (default: `mcpp` on `PATH`); `MCPP_TIMINGS` names a file to append
`<seconds>\t<member>\t<ok|FAIL>` rows to. The exit status is non-zero if any member failed, and the timing table
prints either way — a run worth diagnosing is exactly the one where the times matter.

## openkal compatibility (openkal-compat.yml)

`tests/standalone/openkal/compat.py` measures the members listed in `tests/standalone/openkal/members.toml` in an openkal graph, and
`.xpkgindex/openkal-compat.json` records the result the site labels packages by. A descriptor has no field for it.
`.github/workflows/openkal-compat.yml` runs weekly, on demand, and for a pull request that changes a descriptor a listed
member depends on; it does not gate other pull requests. How to adapt a package that fails there (select on `c-abi`, do
not undefine a platform macro, keep a public header read one way, assert a changed configuration across the boundary)
is stated in [openkal compatibility](openkal-compat.md).

## After the merge

`publish-artifact.yml` republishes the mcpp-index artifact and moves the pointer automatically once the change lands
on `main` — no new mcpp release required. Browse online at: https://mcpplibs.github.io/mcpp-index/

## Case index

| Shape | Descriptor | example | Design doc / PR |
|---|---|---|---|
| C source + feature | `pkgs/mwrap-compat/cjson.lua`, `compat.gtest.lua` | `tests/members/cjson/` | `.agents/docs/2026-06-27-add-cjson-and-nlohmann-json-plan.md` / #48 |
| C++23 module (generated wrapper) | `pkgs/n/nlohmann.json.lua` | `tests/members/nlohmann.json/` | same as above / #48 |
| header-only + source-gated feature | `pkgs/mwrap-compat/eigen.lua` | `tests/members/eigen/` | `.agents/docs/2026-06-28-add-eigen-plan.md` / #50 |
| header-only (pure headers) | `pkgs/mwrap-compat/opengl.lua`, `compat.khrplatform.lua` | — | `.agents/docs/2026-06-03-gl-runtime-packages-plan.md` |
| External build system (`install()`-driven) | `pkgs/mwrap-compat/openblas.lua` (Make) | `tests/members/openblas/` | — |
| Source package generated from an external build system | `pkgs/mwrap-compat/openssl.lua` (the [`mcpplibs/openssl`](https://github.com/mcpplibs/openssl) release archive holds what OpenSSL's Configure generates and an `mcpp.toml`; `mcpp = "*/mcpp.toml"`) | `tests/members/openssl/`, `tests/standalone/versions/compat.openssl/` | `.agents/docs/2026-12-22-openssl-hook-removal-design.md` |
| A feature pulling in a dependency (cross-package) | the `ssl` feature of `pkgs/c/chriskohlhoff.asio.lua` → `compat.openssl` | `tests/members/asio-ssl/` | same as above |
| Multi-component upstream flattened into one lib | `pkgs/mwrap-compat/recastnavigation.lua` (five upstream CMake targets → a base build plus `crowd` / `tilecache` / `debug-utils`; `debug-utils` `implies` `tilecache`) | `tests/members/recastnavigation/`, `recastnavigation-features/` | `.agents/docs/2026-08-29-add-recastnavigation-plan.md` |

## Automatic version updates

See [Automatic updates](automatic-updates.md) for declarations, the daily bot workflow,
permissions and exact-candidate CI. Normal package PRs include the declaration when eligible
and leave the root READMEs and site configuration unchanged.
