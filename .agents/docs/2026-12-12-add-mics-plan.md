# Add `skl.mics` (`0.1.1`)

## Summary

- **Package**: `skl.mics` (`0.1.1`) — the MICS umbrella: `import skl.mics;`
  (utils, comptime and runtime) plus the `MICS.h` registration macros
- **Descriptor**: `pkgs/s/skl.mics.lua`
- **Form**: Form A (`mcpp = "*/packages/mics/mcpp.toml"`). The release asset
  `mics-mcpp-v0.1.1.tar.gz` is the upstream mcpp workspace snapshot; the glob
  selects the umbrella member inside it
- **Mirror**: GLOBAL only, written as a plain string URL. No
  `mcpp-res` release exists, so the CN entry is deferred to the maintainer
- **Features**: upstream declares `std-reflection`; nothing is restated in the
  descriptor, the manifest carries it
- **Autoupdate**: not connected. The tag is `v0.1.1-mcpp` and the asset name
  is `mics-mcpp-v0.1.1.tar.gz`, which the `tag = "v${version}"` /
  `refs/tags/${tag}.tar.gz` templates cannot express. A new mcpp-branch
  artefact is registered by hand, with its tag cut rather than moved

## Why one entry, not two

The snapshot also carries a header-only `macros` member. It is not a separate
index package: `skl.mics` path-depends on it (`mics.macros`) and that member's
`include_dirs = {"."}` reaches consumers, so `#include <MICS.h>` works with
only `skl.mics` in the consumer manifest — which is exactly what the consumer
test does. A second descriptor over the same archive would add no reachable
API, would repeat the same sha256, and would put a header-only member in a
non-`compat` namespace.

## Identity

- `namespace = "skl"` — the author prefix the modules are exported under
  (`export module skl.mics;`). The project name is the atomic `name`
  (`mics`), not `all`.
- The upstream umbrella manifest was renamed to `namespace = "skl"`,
  `name = "mics"`, `version = "0.1.1"` and released as `v0.1.1-mcpp`. The
  rename is required, not cosmetic: mcpp compares the manifest's package name
  against the index descriptor, and an `all`/`mics` disagreement fails at
  prepare time with
  `dependency 'skl.mics' resolved to package 'all' (mismatch with declared name 'mics')`.
- The v0.1.1 tag is new; `v0.1.0-mcpp` and its asset stay untouched. The
  workspace-internal members keep their path identities.

## Verification

- `mcpp xpkg parse pkgs/s/skl.mics.lua --all-os` — `parse OK`
- `bash tests/run_members.sh mics-module` — `mcpp test -p mics-module`
  builds the archive's five members plus the umbrella and runs the consumer
  test
- The same descriptor was fetched over a local HTTP index before the release
  was announced: both `import skl.mics;` and `#include <MICS.h>` compiled and
  the probe exited 0
