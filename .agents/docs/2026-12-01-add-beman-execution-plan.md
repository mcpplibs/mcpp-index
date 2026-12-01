# Add beman.execution 0.3.0

## Source and package shape

Pin the requested upstream tag `v0.3.0` of `bemanproject/execution`
(commit `4547d215acbbd2e5bea06e9fdd0c47c5655961ec`).
The release archive contains C++23 headers and 222 native module units.
The upstream license is `Apache-2.0 WITH LLVM-exception`.

Register two consumption contracts:

- `compat.beman-execution@0.3.0`: upstream's header-only interface,
  exposing `*/include` and a generated C anchor for mcpp's library target.
- `beman.execution@0.3.0`: upstream's native `beman.execution` and
  `beman.execution.detail` modules, compiling the 221 module units listed by
  upstream CMake and the upstream `execution.cpp` translation unit. Set
  `BEMAN_HAS_MODULES`, `BEMAN_HAS_IMPORT_STD`, the default parallel backend
  and disabled GCD support for package compilation, as in upstream's CMake setup.

No handwritten facade or renamed upstream module is introduced. Examples and
upstream tests are not library sources.

## Module scanner adaptation

Mcpp's M1 scanner forbids imports inside preprocessor conditionals and does not
discover dependencies imported by included headers. Three upstream units have
conditional `import std`; their enabled branch must be selected. The install
hook reads upstream's CMake source list (xlings' restricted Lua has no
`os.files`) and writes adapted module units to `mcpp_generated/`. The original
source and headers remain intact.

The hook gathers module dependencies from each unit and its directly included
upstream headers, strips comments and disabled `#if 0` blocks from dependency
discovery, and inserts explicit imports after the original global-fragment
headers. Keeping that order matters: importing `std` before `<version>` can
produce libstdc++ redefinitions. The module declaration and every subsequent
export remain unchanged. The empty generated-source set invokes the hook on a
fresh installation. No Python or host compiler is required by the hook.

The archive's extra `split.cppm` is not in upstream's CMake target and is not
built; the umbrella unit mentions its import only in a TODO comment.

## Integrity, mirrors and updates

Official archive:
`https://github.com/bemanproject/execution/archive/refs/tags/v0.3.0.tar.gz`

SHA256 (computed twice):
`0d39803334acca5177ce5bde306a4260eed5b4d1df8c690d4cd50144e793ac28`

Linux, macOS and Windows use the same upstream source archive. No verified
GitCode mirror is available; use the permitted plain upstream URL instead of
declaring a speculative CN endpoint.

Both descriptors declare the upstream numeric `v` tag rule and archive URL
for automatic updates. The workflow-pinned updater
`6c0bee2941e36132bc2ac3d1f7edbef8b5790320` reports `up-to-date` at `0.3.0`
for both packages. The initial unauthenticated API request hit GitHub's rate
limit; the authenticated read-only check succeeded.

## Features

Keep the upstream default parallel scheduler backend enabled. The library is
header-only in the compat contract, so its default backend needs no separately
compiled source feature. GCD support remains at upstream's default (off);
adding a libdispatch dependency and platform feature is outside this change.
Exceptions and RTTI retain upstream defaults.

## Consumers

Register `beman-execution` and `beman-execution-module` as workspace members.
Both pin exactly `=0.3.0` and redirect only their own dependency namespace to
this checkout. Each consumer checks transformed values, `when_all`, stopped
completion, exception propagation, stop callback delivery and execution on a
parallel scheduler worker. Any failed condition makes the executable fail.

## Validation environment

Container: `mcpp-index-beman-execution`, based on the locally available
`coio:latest` Arch Linux image. Limit the entire container to four CPUs and
6 GiB RAM, with build concurrency `MCPP_JOBS=2`. Mount the checkout at
`/workspace/mcpp-index`. Use CI-pinned mcpp `2026.11.23.1` and an isolated
home `/opt/mcpp/home`, using the GLOBAL index mirror and GCC `16.2.0`.

Windows bind-mount metadata operations were slow. The complete tracked baseline
and byte-identical candidate files were copied to `/work/mcpp-index` on the
container's Linux filesystem for module verification and the final combined run.
The original mounted checkout retains all changes and validation logs. The
container has a `mcpp` command and persistent shell environment configured.

The Windows checkout has CRLF shell scripts. Run the unchanged shared runner
through `bash <(tr -d '\r' < tests/run_members.sh)` inside the container.

Validation completed on December 1, 2026:

- Both descriptors pass `mcpp xpkg parse`, Lua syntax, mirror URL, package name,
  reserved namespace, platform version parity and duplicate-version checks.
- The full index passes Lua syntax and cross-package-reference lint.
- `tests/select_members.py` selects exactly `beman-execution` and
  `beman-execution-module`. It also reports existing unrelated upstream manifest
  warnings; neither new package is missing a consumer.
- The header consumer passes: `1 passed; 0 failed`.
- A fresh project package store invokes the module install hook and the module
  consumer passes: `1 passed; 0 failed`.
- The shared runner then executes both consumers in sequence successfully;
  the module package reuses 222 compiled units (221 modules plus execution.cpp).
- Both locks select exactly `0.3.0`; both authenticated updater checks report
  `up-to-date`.

Reproduce inside the running container:

```sh
docker exec -it -w /work/mcpp-index mcpp-index-beman-execution bash
mcpp test -p beman-execution
mcpp test -p beman-execution-module
```

Logs are in the mounted checkout's `target/package-validation/` directory,
especially `header-test.log`, `module-test-native.log` and `combined-test.log`.
Windows and macOS runtime tests require their native CI runners.
