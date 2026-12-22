# Module wrappers: mcpplibs.mwrap

`mcpplibs.mwrap` contains C++ module interfaces for existing C and C++ header
libraries. Native module projects remain directly under their own namespace.
A wrapper changes how a library is imported while preserving its upstream
public names, namespaces, type identities, overloads and behavior.

[简体中文](zh/mwrap.md)

## Names and ownership

| Artifact | Convention | Example |
|---|---|---|
| Repository | `<upstream-name>-m` | `mcpplibs/opencv-m` |
| Package namespace (official) | `mcpplibs.mwrap` | official wrappers, hosted under the mcpplibs org |
| Package namespace (personal) | `<owner>.mwrap` | personal/third-party-style wrappers, hosted under the owner's own account or org |
| Package short name | upstream library name, one atomic segment, hyphenated | `opencv`, `mysql-connector-cpp` |
| Root module | complete package identity, hyphens written as underscores | `mcpplibs.mwrap.opencv`, `mcpplibs.mwrap.mysql_connector_cpp` |
| Submodule | upstream module grouping | `mcpplibs.mwrap.opencv.core` |
| Public API | original upstream spelling | `cv::Mat`, `Ort::Session` |
| Macro mapping module | `<root>.macros` | `mcpplibs.mwrap.opencv.macros` |

### Official and personal mwrap repositories

mwrap wrappers come in two hosting classes. The enforced core is the
**official-keyword boundary**: the `mcpplibs.mwrap` namespace and
mcpplibs-org hosting belong to official wrappers only. A package declaring
`mcpplibs.mwrap.<lib>` must have its repo and GLOBAL download URLs actually
under the mcpplibs org (`github.com/mcpplibs/<...>-m`);
`tests/lint/check_mwrap_repo_identity.lua` rejects violations in lint, so
non-official wrappers cannot squat the official package names, namespaces or
module names. Personal/third-party-style wrappers isolate themselves by using
their own prefix `<owner>.mwrap.<lib>` (owner lower-case). Their descriptor
file name MUST carry the owner prefix (`pkgs/mwrap/<owner>.<lib>.lua`,
enforced — the prefix is the visible non-official marker in the flat
directory). Everything else in the personal shape — repo `<owner>/<...>-m`,
URL ownership — is a RECOMMENDATION: reported as `::warning`, never failing
lint. CN mirrors point at gitcode `mcpp-res` and are exempt:

| | official | personal / third-party |
|---|---|---|
| Repository hosting | `mcpplibs/<lib>-m` (the org, enforced) | `<owner>/<lib>-m` (the owner's own account or org, recommended) |
| Package identity | `mcpplibs.mwrap.<lib>` | `<owner>.mwrap.<lib>` (owner lower-case, disjoint from official keywords) |
| Descriptor file | `pkgs/mwrap/<lib>.lua` (enforced) | `pkgs/mwrap/<owner>.<lib>.lua` (owner prefix, enforced) |
| GLOBAL download URLs | `github.com/mcpplibs/<...>-m/…` (enforced) | `github.com/<owner>/<...>-m/…` (recommended) |
| Root module / C++ namespace | `mcpplibs.mwrap.<lib>` / `mcpplibs::mwrap::<lib>` | `<owner>.mwrap.<lib>` / `<owner>::mwrap::<lib>` |

- Package names and the files named after them (the descriptor, the module
  interface source, `include/mwrap/<lib>/`, the licence directory) keep the
  hyphens of the upstream name. A module name and a C++ namespace are
  identifiers, so there a hyphen is an underscore. Packages already published
  with underscores keep their names.
- The short name and the repo slug may keep legacy variants (`llamacpp` ↔
  `llama.cpp-m`, `basis_universal` ↔ `basis-universal-m`); the check binds
  ownership, not the slug spelling.
- The CN mirror of an official wrapper's release is
  `gitcode.com/mcpp-res/mwrap-<slug>`, `<slug>` being the repository name
  without `-m` (`llama.cpp-m` is mirrored as `mwrap-llamacpp`), and its release
  tag is the version alone (the GitHub tag is `mwrap-<version>`).
  `mcpp-res/<lib>` without the prefix is the mirror of the source package.
- A personal wrapper's repo and release assets stay owned by its author; the
  index only registers the identity and download addresses. Squatting the
  `mcpplibs.` prefix is rejected, and so is an official wrapper pointing
  `repo` at a personal account (both fail lint).
- The two classes must not be migrated into each other: published identities,
  versions and content stay immutable. A package with the wrong hosting class
  can only be renamed inside a convergence window with maintainer approval,
  together with the wrapper repo's internal identity (module names, C++
  namespace, manifest) and a re-release.

The upstream name is the library's own name, without a repository suffix that
only marks the language: Abseil's repository is abseil-cpp, the wrapper is
`abseil-m` and the package `mcpplibs.mwrap.abseil`.
Do not add `-m` to package/module names or relocate ordinary upstream entities
into a new C++ namespace. Preserve legacy published package identities and bytes;
publish a new mwrap identity rather than rewriting old releases.

Use `compat.<library>` for an independently reusable traditional implementation.
A wrapper should depend on it when its configuration and ABI are sufficient.
Complex implementations may instead vendor pinned sources under `upstream/`.
Each implementation has one owner in a program: do not link both a vendored copy
and a compat copy of the same library.
The C standard library is the third source: its implementation is the target's
C library, which mcpp selects with the target (glibc, musl, the Windows CRT,
macOS libSystem, openkal-musl, mingw-w64). `mcpplibs.mwrap.libc` links nothing;
its version names the standard (17.0.0 for ISO/IEC 9899:2018), recorded with
`standard` in `[package.metadata.mwrap]`.

## Where a wrapper lives

- **Your own repository first.** `<owner>/<lib>-m`, package `<owner>.mwrap.<lib>`, with this specification's layout, README, sheet and
  CI. It is maintained independently and may be submitted to mcpp-index as it is. For a developer's own repository this
  specification is guidance, and [the skill `mwrap-new-wrapper`](https://github.com/mcpplibs/mwrap/blob/main/.agents/skills/mwrap-new-wrapper/SKILL.md) lets an AI create one; under `mcpplibs` it is enforced.
- **The `mcpplibs.mwrap` collection** takes a wrapper that is not complex when its upstream is known. As a reference, not a check:
  about 1000 stars, or the standing of an older infrastructure project that is not on GitHub; or the developer's own `-m` repository
  at about 100 stars over an upstream that ships headers only. An upstream that already ships modules goes to mcpp-index directly.
- **A complex wrapper stays a repository of its own** (`mcpplibs/<lib>-m` by default). The collection lists it in its README and
  its sheet and does not build it in, wire it as a feature or re-export it, so no version crosses repositories.
- **Every `-m` repository ships a sheet** (below); the collection points to it with `mcpp info <package> --agent-skill-doc`.
- A new wrapper in the collection comes with an issue and a pull request. Its author reviews the content by hand at least once,
  whoever wrote it, runs the tests locally and says so in a comment ([the collection's rules](https://github.com/mcpplibs/mwrap/blob/main/docs/collection.md)).

## Recognising a mwrap repository

People and AI can tell one at a glance:

- the name `<lib>-m`, and the GitHub topics `mcpp`, `mwrap` and `cpp-modules` (with the upstream's name);
- `mcpp.toml` with the namespace `<owner>.mwrap` (`mcpplibs.mwrap` under mcpplibs) and the layout below;
- English and Chinese READMEs in the README layout, and `docs/skill.md` named by `[package] agent_skill_doc`;
- a runnable `templates/<name>/`, and tests that import the module;
- CI that builds and tests on Linux, macOS and Windows with GCC and Clang, renders and runs the templates and checks the sheet;
- releases tagged `mwrap-<version>`.

References: [mcpplibs/mwrap](https://github.com/mcpplibs/mwrap) (a built-in wrapper's layout under `modules/`, a collection sheet,
the CI), [mcpplibs/cmdline](https://github.com/mcpplibs/cmdline) (`docs/skill.md`) and [Sunrisepeak/sqlite3-m](https://github.com/Sunrisepeak/sqlite3-m)
(a personal wrapper).

## Repository layout

```text
<library>-m/
  mcpp.toml
  build.mcpp                 # only when generation/adaptation needs it
  .xlings.json               # exact tested mcpp release
  upstream/                  # source pins, checksums, licenses; sources if vendored
  patches/                   # minimal reproducible patches and their reasons
  port/                      # compatibility implementation, headers and config templates
  src/<library>.cppm         # public lib root
  src/macros.cppm
  generated/                 # reproducible stable outputs, if needed
  templates/<name>/          # mcpp quickstart templates
  tests/                     # API, behavior, header/module and installed consumers
  tools/                     # upstream import, generation and auditing
```

Separate upstream code from wrapper and platform adaptations. Record source
URL, tag/commit, SHA256, pruning and licenses. Keep feature/target-specific
generated files in the build output directory, so concurrent configurations
cannot overwrite shared source files. Build-time downloads belong to package
providers, not module compilation or an undeclared build script.

## Versions

Package versions follow the upstream version, with at most one numeric wrapper
revision appended: `5.0.0`, `5.0.0.1`, `5.0.0.2`. A new upstream `5.0.1` starts
again at `5.0.1`. Revisions start at **1**: never publish both `5.0.0` and
`5.0.0.0`, which compare equally. Do not use an unrelated wrapper `0.x` version
or change the upstream patch number to describe a wrapper fix.

The first release of a new mwrap identity uses the upstream version without a
wrapper suffix. Existing legacy package identities keep their published bytes.
Use the independent repository tag series `mwrap-${version}` (for example,
`mwrap-8.1.2`); it does not alter the package version. Never move an existing tag.
Select this exact tag series in automatic updates rather than GitHub latest.

Record upstream identity separately in `[package.metadata.mwrap]` and source
pins. A wrapper revision does not excuse undocumented breaking interface changes.
Non-numeric/prerelease upstream schemes need an explicit mapping preserving
their meaning. Build metadata (`+...`) is not a sortable wrapper revision.

A fourth segment has two meanings in this index: an upstream version of four
parts (the Vulkan SDK's `1.4.321.0`) and a wrapper revision (`1.19.0.2`). The
command line reads both by the written prefix (mcpp 2026.11.21.1 and later):
`--template mcpplibs.mwrap.slint@1.19.0` selects the newest `1.19.0.x`, and
`@=1.19.0.1` selects that one key. A revision only increases and is never
reused for other bytes.

## Public interfaces and macros

Prefer exporting the upstream entities with `export using`. Each entity has one
export owner; the root re-exports the enabled public module closure. Audit public
C/C++ headers, including templates and overloads. Language-binding annotations
alone are not a complete C++ API inventory. Record unsupported/internal-linkage
adaptations and test their semantics instead of silently pruning failed exports.

Named modules cannot export preprocessing macros. A `.macros` module may map
object constants to `inline constexpr` and suitable computation macros to
functions. Put these additions in
`mcpplibs::mwrap::<library>::macros`, retaining the original macro name.
Token concatenation, stringification, conditional compilation and control-flow
macros stay in `<mwrap/<library>/macros.hpp>`, included before imports.
Preserve argument evaluation and call-site behavior; an assertion macro is not
automatically equivalent to a function. Active macros expand even in qualified
names, so test and document raw-header versus mapped-constant usage.

A translation unit that both includes upstream headers and imports a wrapper
puts every `#include` before the first `import` (GCC rejects a header after an
import of a module that already declared its entities); state this in the README.
Clang requires an operator found by argument-dependent lookup at namespace scope
to be exported too, so audit the surface with Clang. A surface too large to keep
by hand is derived by a tool into a compact record committed to the repository,
and `build.mcpp` renders the module units from it at build time, so nothing
generated is committed (openssl-m: `src/surface.tsv`, `tools/surface.py`).

## Features

Use lowercase kebab-case and recognizable upstream vocabulary:

- Modules: `dnn`, `highgui`, `stitching`.
- Implementations: `<module>-<backend>`, such as `highgui-gtk3`,
  `videoio-ffmpeg`, `dnn-onnxruntime`.
- Formats: `imgcodecs-png`, `imgcodecs-tiff`.
- Cross-module dependencies: `opencl`, `tbb`, `lapack`.
- Extras: `contrib-<upstream-module>`.
- A module-only aggregate: `all-modules`; explicitly state its expansion.

Features are additive and unify across dependency edges. Use `implies`,
dependency feature forwarding, `[feature-deps.<feature>]` and target conditions.
Consumers may use `default-features = false` on a dependency edge. Explicit
features still activate, and another edge may request defaults again. Keep
heavyweight or replaceable providers behind named features. A module API and its runtime backend are different
capabilities. Reject unavailable targets and incompatible provider combinations
explicitly; do not silently skip a requested backend.

Capabilities select and validate providers; they do **not** remove another
provider's object files from the link. Avoid duplicate implementations before
they enter the graph. Record ABI, runtime, CPU baseline and SDK constraints.

## README style

Follow the [mwrap / xxx-m README layout](mwrap-readme.md): English README.md,
required Chinese README.zh.md, one navigation line for languages/upstream/releases/mcpp/index, and
roughly 100–150 lines per language (shorter is welcome). Preserve useful existing
sections; keep one introductory sentence and place longer detail below badges, followed by Modules and quickstart.
Show actual mcpp manifest feature switches in a small table when applicable.
Omit the fixed tool-version/index-publication boilerplate; keep necessary
command-specific prerequisites in their relevant section.

## Agent sheet

Every `-m` repository ships the sheet an agent reads to use it (required under `mcpplibs`, recommended elsewhere): `docs/skill.md`, named in `[package] agent_skill_doc`
(mcpp 2026.12.6.1 and later), which `mcpp info <package> --agent-skill-doc` prints whole. It is written for the
agent, not copied from the README, and stays short (under about 100 lines):

- front matter with `name` and `description` (when to use the library);
- the dependency line with its features, one complete program that uses the real module names, the
  macro rules, and a features table;
- related pages by relative path; no claim the package cannot back.

A package has one sheet. A collection of libraries (one package, one feature per library) therefore makes
it the way in: how to turn a feature on, the list of features, where each library's page, tests and
template are. Prompts for agents, the sheet and technical terms are English in both languages. A wrapper should check in CI that
the named file exists and that the pinned mcpp knows the key.

## Every -m package ships a runnable template

At least one default `templates/<name>/template.toml` and project skeleton is
required. A default template runs without a GPU, camera, desktop session or a
separate model/data download. Advanced templates may declare those requirements.

```sh
mcpp new vision --template mcpplibs.mwrap.opencv@5.0.0
mcpp new --list-templates mcpplibs.mwrap.opencv@5.0.0
mcpp new viewer --template mcpplibs.mwrap.opencv@5.0.0:window
```

Templates are data, without execution hooks. With the pinned current mcpp,
`{{self.name}}` is the **qualified package selector**, not merely its short name:

```toml
[dependencies]
{{self.name}} = { version = "{{self.version}}", features = ["imgproc", "imgcodecs-png"] }
```

Write the selector unquoted, as a dotted key; do not place it under another namespace table.
A quoted key that needs no quotes is deprecated from mcpp 2026.11.8.1 (`--strict` refuses it) and
is removed in 2027.2. `tools/ci/check_installed_template.py` refuses a template that writes it,
and builds the rendered project with `--strict`.
Declare required features explicitly and keep the library version tied to
`{{self.version}}`. Test actual `mcpp new`, then build and run the generated
project. A source candidate may use an isolated preseeded installed-package
fixture, but must verify the rendered identity/version before applying local
dependency overrides. Also test the release archive includes the templates.

## Local test resource budget

Local tests must collectively stay below **80%** of the machine's effective CPU
and memory resources, accounting for affinity and container/cgroup limits.
Reserve additional desktop headroom by default. This covers concurrent tests,
dependency builds, code generation, compilers and AST subprocesses together.

Check load and available memory before heavy work, limit build jobs and concurrent
heavy tasks, and monitor usage. A task-specific cgroup/systemd slice can enforce
aggregate limits on Linux; MCPP_JOBS controls build concurrency. Reduce this
task's concurrency near the budget, without stopping unrelated user processes
or dropping validation gates.

## Index and verification

Descriptors live directly in `pkgs/mwrap/<lib>.lua`; consumers live in
`tests/members/mwrap/<member>/`. Do not add an extra alphabetic directory level. The
existing client scans immediate subdirectories of `pkgs` by declared identity,
and publication copies `pkgs` unchanged: no staging path conversion is needed.
The category already identifies wrappers: use short filenames such as
`pkgs/mwrap/ffmpeg.lua`, while declaring `namespace = "mcpplibs.mwrap"` and
`name = "ffmpeg"`. Filenames do not define identity. Dependencies, template
selectors and module imports display the complete `mcpplibs.mwrap.ffmpeg`.
`mwrap.ffmpeg` is a different namespace, not a supported abbreviation.
Godot uses `mcpplibs.mwrap.godot_cpp`; the repository remains godot-cpp-m.

Register consumers as workspace members and cover them in selection/sharding,
lint, mirrors, search and the site. Traditional providers remain under compat.

Use the latest tested stable mcpp release, pinned consistently across manifests,
CI, examples and templates. Check current remote main before relying on source.
Run Linux tests locally and repeat release gates in CI; cover Windows/macOS in
native CI. Distinguish build-only checks from executed GUI, provider and hardware
tests. Validate cold index consumption and runtime deployment, including libraries
loaded dynamically rather than appearing on a link line.
When a runtime SDK ships LICENSE and third-party notices, declare their deployment
alongside the runtime files. Verify those bytes in a relocated consumer bundle;
automatic license discovery may copy LICENSE while omitting additional notices.
Use `runtime.deploy` for explicit relative destinations without changing the engine.
Vendored static implementations need this too: shared-library discovery does not
find their notices. Preserve retained license/copyright files under distinct source
paths so unrelated LICENSE basenames cannot overwrite one another.

Each repository's PR retains checkpoint commits. Record commands and actual
results, inspect the final dependency/ABI/API graph, and wait for every relevant
CI check before reporting merge/release readiness.

## Candidate index tests across namespaces

The pinned client can report duplicate candidates when a workspace mixes full project indices and namespace views. Mwrap workspace members state no `[indices]`, and the workspace root states none for them: each other member states the index it tests through (`compat = { path = "<to the root>" }` for this checkout), since mcpp removes the positional reading of a root's `[indices]` in 2027.1 and `[workspace.indices]` merges with a member's entries. `tools/ci/run_members.sh` prepares one complete unchanged built-in candidate index before their tests; an unset MCPP_HOME uses the task-owned target/mwrap-test-home. CI prepares that candidate after refreshing the published registry.

Namespace views created by tools/ci/prepare_mwrap_indices.py remain available for isolated single-project consumers. Their descriptors preserve source bytes and SHA256 provenance. A standalone success does not certify a mixed workspace sequence. Views are ignored outputs, not a publication format.

Normal installed consumers are tested independently by tools/ci/check_installed_template.py: it copies the complete pkgs/index.toml publication layout into one isolated built-in index, downloads the real checksummed source archive, runs mcpp new and builds/runs the generated manifest without a path substitution. Its home downloads from the GLOBAL mirror unless `--mirror CN` names the other (the CN acceptance of a release). The Git and published pkgs/mwrap directory layout remains identical.

`--package mcpplibs.mwrap.<lib>` names no version: the check tests the newest numeric version this checkout's `pkgs/mwrap/<lib>.lua` declares, so releasing a wrapper edits its descriptor and consumer, not `validate.yml`. A step that must stay on one release names it (`--package <identity>@<version>`), as the llama.cpp step does for its nonnumeric upstream key.

Coupled runtime/plugin/build-module consumers may require several candidate namespaces at once. Use `python3 tools/ci/prepare_builtin_index.py --home <isolated-test-home>` to install the complete unchanged candidate layout as the test home's single built-in index; the member states no `[indices]`. Updater candidate CI uses this mode too. Do not register the same full checkout through multiple project aliases. This is test-home preparation only: no publication staging, path conversion or mcpp engine change is required.

For Linux consumers loading a C++ SDK through a C API, verify the C++ runtime contract as well as successful calls. The OpenCV/ORT integration exposed uncaught typed exceptions when a static runtime was embedded alongside the shared SDK runtime; `cxx_runtime = "toolchain-coupled"` fixed the same test. Templates must encode the verified contract and exercise a typed error path.

Generated files are build inputs. Preserve their timestamps when content is unchanged, including manifests, module facades and configuration headers; touching an unchanged common header can rebuild the entire vendored implementation. Verify both byte idempotence and incremental behavior.

README navigation uses `[Upstream](upstream-url)`. Modules precedes Getting started with complete import bullets and a `> More Modules API` documentation link.

## Wrapper licensing

All mwrap / xxx-m repositories follow the [licensing policy](mwrap-licensing.md):
Apache-2.0 for wrapper contributions, mcpp-community attribution, original
upstream README/licenses retained under upstream/, and immutable release corrections.

Initial-publication exception: when the user explicitly authorizes replacing a
problematic first release before index publication, retain the exact upstream
version and synchronize the replacement tag, source assets, mirrors and hashes.
This execution has that authorization for its first mwrap releases; no revision
suffix is added. Re-run current-commit CI and actual installed consumption.
