---
name: add-mcpp-index-package
description: Use when adding a new third-party library/package to the mcpp-index repo — writing a descriptor, registering and running consumers, and opening a green PR. Includes traditional compat packages and mcpplibs.mwrap module adapters, source/runtime feature dependencies, runnable project templates, mirrors, and local plus CI verification.
---

# Add a library to mcpp-index (standard procedure)

This file is the standard procedure for adding an upstream library to [`mcpp-index`](https://github.com/mcpplibs/mcpp-index). The
result is: a descriptor under `pkgs/`, a GitCode CN mirror where possible, a minimal consumer project under `tests/members/` (or
`tests/members/mwrap/`), an automatic-update declaration where it applies, and a design note. The flow is: verify locally, open a PR,
get every CI check green, and a maintainer merges. After the merge, `publish-artifact.yml` republishes the index artifact.

Worked examples:

- `.agents/docs/2026-06-27-add-cjson-and-nlohmann-json-plan.md` (a C-source compat package and a module library).
- `.agents/docs/2026-06-28-add-eigen-plan.md` (a header-only library with a source-gated `blas` feature).
- Earlier PRs: #48 (cjson and nlohmann.json), #50 (eigen).

Reference documents live in `docs/` (English by default; the Chinese versions in `docs/zh/` say the same), for people and agents:

- [mwrap specification](../../../docs/mwrap.md): read it when giving a traditional header library a module entry (naming, the upstream
  version suffix, layout, macros, features, the sheet, the runnable quick template). A developer's own `<owner>.mwrap.<lib>`
  repository can be created with the skill `mwrap-new-wrapper` of mcpplibs/mwrap.
- [docs/package-types.md](../../../docs/package-types.md): descriptor templates and example paths for the four package shapes.
- [docs/cn-mirror.md](../../../docs/cn-mirror.md): the CN mirror loop, with the fallback for when you have no `mcpp-res` access.
- [docs/automatic-updates.md](../../../docs/automatic-updates.md): when automatic updates apply, how to declare them, the daily bot
  PRs and the candidate CI.
- [docs/repository-and-schema.md](../../../docs/repository-and-schema.md): repository layout, schema, CI behaviour, key files, cautions.

## Scope

Use this procedure to add a new library, or a new version of one, to mcpp-index. A package comes from one of two sources:

- **(a) A third-party upstream library** with no mcpp support of its own (cJSON, Eigen, nlohmann): adapted here as a `compat` package.
- **(b) A library developed with mcpp**: the upstream is already an mcpp project (its own `mcpp.toml`, a descriptor from
  `mcpp emit xpkg`, its own releases) and only needs to be registered (`mcpplibs.*`, `tensorvia-cpu`). These usually use
  **Form A**: the descriptor declares metadata and download addresses only, with no inline build information.

It does not cover changes to mcpp itself, to the xlings engine, or documentation-only changes; those are outside this repository.

## First: source or binary

Decide this before anything else ([distribution policy](../../../docs/specs/distribution-policy.md), M2 and M3).

| The upstream offers | Write | Where the binary comes from |
|---|---|---|
| sources mcpp can build | a source descriptor (the shapes of step 2) | none |
| sources, and a prebuilt package worth offering | the same, plus `mcpp_prebuilt = "xim:<pkg>@<ver>"` on the version | xim ([prebuilt packages](../../../docs/prebuilt.md)) |
| only a binary: a vendor SDK, a Rust library with a C API, a Windows import library | a **binding** ([package types, J](../../../docs/package-types.md#j-binding-a-binary-of-xim-compatpdfium--compatslint)) | xim, published **first** |

A package of this index never downloads a library or a program it links, deploys or runs: not as its archive, not in
`install()`, not in a build script. When xim has no package yet, add it to
[xim-pkgindex](https://github.com/openxlings/xim-pkgindex) (its skill `xpkg-creater`; a third-party or community package
carries a `namespace`), wait for it to be merged and published, then bind it. A binding is accepted when

- the member test of the library passes unchanged against the binding, and
- the program of `mcpp pack` still runs after the package store has been moved away.

A download that holds binaries no build of the package reads (test data, examples, tools) is kept, and listed under
`[unused]` in [`tools/ci/binary-exceptions.txt`](../../../tools/ci/binary-exceptions.txt) with the reason; the
`binaries` job fails until it is.

## The twelve steps

Do them in order; each step's details are in the reference document it names. Track them with a todo list.

1. **Research the source and the shape** (the most important step: it decides the template).
   - Decide the source first: (a) a third-party upstream, or (b) a library developed with mcpp.
     - For (b) the shape is settled (a Form A module library) and the version and release come from the upstream, so this step is
       short: use the descriptor of the upstream's `mcpp emit xpkg`, or follow `pkgs/t/tensorvia-cpu.lua`; the work is in the mirror,
       the registration and the verification.
     - For (a), decide the shape as below.
   - Find the upstream repository and its **latest tag or version** (`git ls-remote --tags <repo>` with `sort -V | tail`; watch for
     major jumps, such as Eigen from 3.4 to 5.x).
   - Check the licence and the source layout: download the tarball and read it with `tar -tzf` (top-level wrapper directory and
     subdirectories), and decide whether it is **header-only, C source, ships its own `.cppm` module, or has optional components
     (which can become features)**.
   - Compute `sha256sum` **twice, to confirm it is stable**. Some archive hosts (GitLab, for one) repack, so the hash drifts and CI
     fails the check when it downloads through GLOBAL.
2. **Decide the shape and pick the template**: see [docs/package-types.md](../../../docs/package-types.md). The four shapes: C-source
   compat, header-only, C++23 module (generated wrapper), and an external Form-A module repository.
3. **Make the CN mirror**: with `gtc`, create the repository under the gitcode `mcpp-res` organization and publish a release that
   carries **the same tarball as GLOBAL**, so the bytes (and the sha256) are identical. **Without write access to `mcpp-res`, do
   not build a mirror table**: write the plain string `url = "<the upstream release>"` (lint allows it, CN users fall back to the
   upstream), and a maintainer adds the mirror later. See [docs/cn-mirror.md](../../../docs/cn-mirror.md).
4. **Write the descriptor.** Where it lives is decided by who maintains it:
   - a `compat.*` package this index maintains: `pkgs/compat/<name>.lua` (the file name is the package name);
   - the `compat.*` packages the mwrap collection needs are in `pkgs/mwrap-compat/`, a **mirror** of mcpplibs/mwrap (`mcpp/index`):
     never edit it here; send the change to mwrap (`tools/mwrap-compat/SYNC.toml` holds the hash, `tests/lint/check_compat_layout.py`
     checks it);
   - a `mcpplibs.mwrap` package: `pkgs/mwrap/<lib>.lua` (the collection's own package is `pkgs/mwrap/mwrap.lua`); a personal wrapper
     `pkgs/mwrap/<owner>.<lib>.lua`;
   - any other namespace: `pkgs/<x>/<name>.lua`, where `<x>` is **the first letter of the full package name** (`nlohmann.json` in
     `pkgs/n/`), not of the short name.
   - `xpm` covers the three platforms (linux, macosx, windows); each version has `url = { GLOBAL=…, CN=… }` (or the plain string)
     and `sha256`.
   - Versions are **bare** (`"1.2.3"`, no leading `v`); the download URL may keep the upstream's `…/v1.2.3.tar.gz`.
5. **Find the gateable components and implement features** (below). Check the pinned mcpp's sources, defines, flags, implies,
   dependency forwarding and feature-deps; do not carry over the 0.0.68 sources-only limit.
6. **Write the test project (a workspace member).** mwrap members are in `tests/members/mwrap/<member>/`; traditional packages in
   `tests/members/<short>/` (`short` is the package name without `compat.`/`mcpplibs.`; a public module package uses
   `<name>-module`). Add it to `[workspace].members` of the root `mcpp.toml`.
   - It has an `mcpp.toml` and `tests/*.cpp` with **assertions that can fail** (`return ok ? 0 : 1`).
   - An ordinary member redirects the namespace it consumes to the checkout with one line, `[indices] <ns> = { path = "../../.." }`
     (a member that consumes compat writes `compat`); the root has no `[indices]`. Never register one full index path under two
     namespaces: mcpp refuses it (`index-location-named-twice`). mwrap workspace members have no `[indices]`:
     `tools/ci/run_members.sh` puts the complete, byte-identical checkout index into the test home as its single built-in index
     (`target/mwrap-test-home` when `MCPP_HOME` is unset). Namespace views are only for isolated single-project consumers; a
     passing stand-alone project does not prove a mixed workspace order. The normal published layout is checked separately by
     `tools/ci/check_installed_template.py` in its own `MCPP_HOME` with one full index. For runtime, plugin and host-module
     couplings across namespaces, prefer `tools/ci/prepare_builtin_index.py --home <separate test home>` to install the one full
     built-in index, with no `[indices]` in the member. The automatic-update candidate CI does the same, so that project-alias
     caches do not pollute each other; this is test preparation, not release staging or a layout conversion.
   - A package that is not on every platform gates its dependencies with `[target.'cfg(...)'.dependencies]`, and the test source
     compiles to a no-op `main` on the gated platforms (`#ifdef __linux__ … #else int main(){return 0;} #endif`).
   - To test a feature, declare the dependency in the long form `name = { version = "…", features = ["…"] }`.
   - The layout and what each change runs are in `tests/README.md`. A member builds one version; a package whose other
     versions must keep building gets a project under `tests/standalone/versions/<namespace.name>/`. An installed-archive
     check is a row of `tests/data/installed-templates.tsv`, not a workflow step.
7. **Verify locally**, with the same mcpp version as CI (see "Local verification"). You must really run `mcpp test -p <member>` and it must pass.
8. **Wire in automatic updates**: check the conditions below; a package that qualifies must add `extensions.autoupdate` and verify it.
   An ordinary package PR changes neither root README, nor the site configuration for a new package: the site finds descriptors itself.
9. **Write the design note** `.agents/docs/<YYYY-MM-DD>-add-<lib>-plan.md`: the shape decision, the mirror, the feature assessment, the
   verification, and the cautions.
10. **Lint locally**: reproduce the lint checks of `validate.yml` (syntax, required fields, no leading `v`, the mirror table check).
    See [docs/repository-and-schema.md](../../../docs/repository-and-schema.md).
11. **Commit and open the pull request**: branch from `main`, commit, and open it on your fork first, then on the index from the
    same branch (never push `main`): the skill [`pr-workflow`](../pr-workflow/SKILL.md). The description follows the template and
    states the shape, the mirror, the features, the verification, and the reason for any `install()`.
12. **Confirm CI is green.** The selective `workspace (linux|macos|windows)` jobs should select only this library's member and pass
    (`selected members: <member>` in the log); `lint` (including `mcpp xpkg parse`), `binaries` and `mirror-cn-reachable` cover the
    new descriptor, its download and its CN url; `required` sums them up. A maintainer merges.

A Linux consumer that loads a C++ SDK must verify the runtime and the typed-catch contract, even when the interface is a C API.
A verified SDK scenario declares `cxx_runtime = "toolchain-coupled"` in its template; a successful inference alone must not hide an
exception-ABI clash. A module-adapter generator writes only the files that actually changed: check the public headers, the manifest
and the facade for timestamp idempotence and incremental builds.

## Automatic updates and PR scope

- For a public GitHub release or numeric tag, a stable download template, and a package whose build recipe does not change per
  version, add `package.extensions.autoupdate = { tag = "v${version}", url = "https://github.com/acme/foo/archive/refs/tags/${tag}.tar.gz" }`.
  When the real tag has no `v`, use `${version}`; follow the upstream's real rule, do not copy the example.
- A shared URL or a per-platform map both work. A new version may use GitHub directly; a mirror is not required for it. Do not
  declare a CN template that does not exist yet.
- Do not force it for a commit snapshot, a separate source/package version map, a non-GitHub source, or an upgrade that needs a
  recipe change; say why in the PR.
- With the tools pinned by the workflow, run `inspect --package <namespace:name>` and `check --package <namespace:name> --output plan.json`;
  when a candidate really exists, `apply` it in a clean worktree and review the patch. A new version needs a real build, run and
  lock-file verification: a test that still depends on the old version does not prove the upgrade.
- Existing versions, URLs, mirrors, SHA256 values and comments stay as they are; old inline entries are not migrated. The same new
  resource may be defined once above and referenced by the platforms.
- The daily default-branch Action opens PRs as `github-actions[bot]` and dispatches candidate, consumer, site and openkal CI
  explicitly. It neither approves nor merges; an ordinary PR or an update branch creates no further PRs.
- **A package PR does not change a README**: no "Additional example", package list, update log or agent prompt. Change the entry
  documents only when asked to tidy the documents, or when what they say really changed. A new package usually leaves
  `.xpkgindex.json` alone too.
- Fields, exceptions and the authentication mechanism: [automatic updates](../../../docs/automatic-updates.md).

A new wrapper uses the full `mcpplibs.mwrap.<lib>` identity; the descriptor's short name is `pkgs/mwrap/<lib>.lua`, and the file
declares the full namespace. Every dependency, template and import shows the full prefix; do not promote a `mwrap.<lib>` shorthand.
Godot is `godot_cpp`. mwrap repositories are official or personal, and the identity prefix must match where it is hosted:
official wrappers live under the mcpplibs organization as `<lib>-m` (identity `mcpplibs.mwrap.<lib>`, descriptor `<lib>.lua`);
personal or third-party wrappers are hosted by the author's own account or organization, with the identity `<owner>.mwrap.<lib>`
(owner in lower case) and a descriptor file name that carries the owner prefix, `pkgs/mwrap/<owner>.<lib>.lua`.
`tests/lint/check_mwrap_repo_identity.lua` enforces the repo and GLOBAL url ownership of official packages and the file names of both
kinds; for personal packages the repo/URL ownership is a recommendation (a warning). The two identities cannot be migrated into each
other; see "Official and personal mwrap repositories" in docs/mwrap.md. A new identity's first version equals the upstream version;
an independent tag is `mwrap-${version}`, and only a later wrapper revision adds a single numeric suffix. Never move an old tag or
backfill a new release onto an old identity; the updater must keep the two tag series apart.

## The README of an -m repository

Use the [mwrap / xxx-m README layout](../../../docs/mwrap-readme.md): English `README.md` by default, and a Chinese `README.zh.md`
is required, with the one-line navigation at the top (languages, Upstream, Releases, mcpp, Index). A one-sentence introduction is
followed by badges; a longer introduction goes below the badges and before Modules, with no "Characteristics" heading. Keep other
useful parts of the existing layout. A table explains only real mcpp manifest feature switches; do not invent a Features section when
there is no switch. Leave out repeated fixed tool-version and index-publication notes; each language is usually within about 100–150
lines, or shorter. Check that the commands, versions, platform limits and links agree in both languages; link long examples and full
matrices to docs, and do not hide a necessary precondition.

## Local test resources

All local tests and their child processes together must stay within 80% of the machine's effective CPU and memory; leave more
headroom by default. Check the load first, limit build concurrency and the number of heavy tasks (`MCPP_JOBS`; a shared cgroup or
slice when needed to bound the whole process tree). Do not give each concurrent task its own 80%. Near the limit, reduce this
task's concurrency; do not stop the user's other processes, and do not skip the verification.

## Features and templates

The manifest features support sources, defines, flags, implies, forward and requires/provides. Optional dependencies go in
`[feature-deps.<feature>]`; deps is not a valid member of the manifest feature table. The same kind of dependency in an inline index
descriptor still uses the deps field of its Lua schema. The parser of the mcpp pinned by CI decides: run `mcpp xpkg parse` first.

A feature only adds capability, and a dependency graph's requests are unioned. A dependency may say `default-features = false`; an
explicit feature still activates, and another edge's default request is not cancelled. The root project has no `--no-default-features`
CLI. Gate an optional large dependency with a named feature. Name backends after the upstream module and the official provider, as in
`highgui-gtk3`, `videoio-ffmpeg`, `dnn-onnxruntime`. A capability choice does not remove another provider's objects, so it cannot
hide two copies of one runtime library with the same symbols.

Verify the real behaviour when a feature is on, and that the optional dependency is neither compiled nor fetched when it is off. A
symbol constant or a configuration name proves nothing about a backend. Run Linux locally; use native CI for Windows and macOS, and
report build-only or not-run items plainly when there is no real device.

A shared SDK must also pass relocation after `mcpp pack` and the runtime-library closure; deploy the notices (LICENSE,
ThirdPartyNotices and so on) explicitly with `runtime.deploy`, and compare them byte for byte with the files of the resolved SDK. A
run inside the install directory does not prove a distributable package, and the engine of mcpp must not be modified to get around a
library's deployment declaration.

Every new or restructured -m library provides at least one default mcpp quick template. Actually run
`mcpp new --template <full package identity>@<version>`, then build and run the generated project. `{{self.name}}` is the full
package selector today: write `"{{self.name}}"` as a single dependency key, not inside another namespace table; the version is
`self.version`, and the features you need are declared explicitly. An unpublished candidate may use an isolated installed-package
fixture, but check the rendered identity and version first, and only then apply a local dependency override. See the
[mwrap specification](../../../docs/mwrap.md).

## Local verification (same version as CI)

The mcpp version CI uses is `env.MCPP_VERSION` of `.github/workflows/validate.yml`. Verify locally with that version, not whichever one
happens to be installed.

```bash
MV=$(grep -oP 'MCPP_VERSION:\s*"\K[0-9.]+' .github/workflows/validate.yml)
curl -L -fsS -o mcpp.tgz "https://github.com/mcpp-community/mcpp/releases/download/v$MV/mcpp-$MV-linux-x86_64.tar.gz"
tar -xzf mcpp.tgz
root="$PWD/mcpp-$MV-linux-x86_64"
export MCPP_HOME="$PWD/target/package-validation-home"
mkdir -p "$MCPP_HOME/registry" && cp -a "$root/registry/." "$MCPP_HOME/registry/"
export MCPP="$root/bin/mcpp"
export MCPP_VENDORED_XLINGS="$root/registry/bin/xlings"
export MCPP_INDEX_MIRROR=GLOBAL          # CI uses GLOBAL; mirror-cn-reachable checks CN separately
bash tools/ci/run_members.sh <member>
```

- The output should end with `test result ok` (a non-zero exit of the test binary is a failure).
- Verify cold in a separate worktree with a fresh test home; keep existing logs and do not delete build directories of unknown
  ownership.
- To read headers or sources, the unpacked tree is at `tests/members/<member>/.mcpp/.xlings/data/xpkgs/<idx>-x-<name>/<ver>/<wrap>/`.

## Common mistakes

| Mistake | Do this instead |
|---------|-----------------|
| Putting mwrap in first-letter buckets, or adding `pkgs/mwrap/o` levels | mwrap is flat in `pkgs/mwrap`; a `compat.*` package is `pkgs/compat/<name>.lua`; other namespaces use the first letter of the full name |
| Editing `pkgs/mwrap-compat/` here | It is a mirror of mcpplibs/mwrap (`mcpp/index`): change it there |
| A url that downloads a prebuilt `.so`, `.dll`, `.a`, `.lib` or SDK archive | Publish it with xim and bind it (package types, J) |
| An `install()` that downloads, builds with another build system, or patches a vendor's binary | That work belongs to the xim recipe; the hook only links or copies the payload, and the PR says why |
| A reference without its version (`xim:foo`) | `<namespace>:<name>@<version>` |
| A version written `"v1.2.3"` | A bare `"1.2.3"`; lint rejects a leading v |
| Uploading a modified package to the CN mirror (not the same as GLOBAL) | Upload the same tarball as GLOBAL, same sha, so that GLOBAL and CN agree |
| A CN table (or url) that does not exist or that you cannot maintain | A plain-string upstream url; a maintainer adds the mirror |
| Running `mcpp build` without `run`, or an example with no real assertion | Really run it, and assert with `return ok ? 0 : 1` |
| Claiming a feature without a negative check | Verify that the default build really lacks the component |
| A local mcpp version that differs from CI's | Read `MCPP_VERSION` and use that one |
| Pushing `main` directly | Branch and open a PR |
| A build plugin names its modules `mcpp.rules.*`, `mcpp.plugins.*` or another reserved name, or takes a namespace like `rules` or `tools` | Name modules `mcpp.<own namespace>.*`; the reserved second segment belongs to the mcpp project (docs/package-types.md §I), and a member that builds with an engine reserved name fails on the warning |

Before declaring "passed" or "done", follow `verification-before-completion`: give real command output as the evidence.

README navigation uses `[Upstream](upstream address)` throughout. Modules come before Getting started, each core module listed as a
full import, with a `> More Modules API` link to the documentation below.

### mwrap / xxx-m licence

Follow the [mwrap licensing specification](../../../docs/mwrap-licensing.md): the wrapper is Apache-2.0 by default, with the
attribution label mcpp-community; the top-level LICENSE/NOTICE, the README badge, the manifest and a new wrapper's descriptor agree.
The upstream README and licence are kept under `upstream/<lib>/` with their original bytes and copyright; a compat provider's
original licence is not rewritten. Release and deployment carry the notices that apply; a published correction adds a revision
suffix and never overwrites an old tag, asset or hash.

At the first-release convergence, when the user has explicitly authorised replacing a problem candidate, replace the candidate release
with the upstream's original version, keeping the tag, assets, mirror and hash in step and re-verifying; do not ask again for a suffix
or for the authorisation under the default immutable policy. This does not imply permission to overwrite any other published
historical resource.

An overwrite of the same version must also deal with real old caches: use the index packaging revision (and a floor where needed), and
test that an old home swaps in the new payload and runs; do not replace a user's explicit request for version alignment with a higher
package version suffix.

The repository ownership check includes the GitHub topic `mcpp-community`: keep the other topics when updating it, in line with the
README and the manifest's authorship.
