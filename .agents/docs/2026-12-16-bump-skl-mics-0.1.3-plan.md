# Bump `skl.mics` to 0.1.3

## Summary

- **Package**: `skl.mics` (`0.1.3`) — the MICS umbrella: `import skl.mics;`
  (utils, comptime and runtime) plus the `MICS.h` registration macros
- **Descriptor**: `pkgs/s/skl.mics.lua`
- **Form**: Form A (`mcpp = "*/packages/mics/mcpp.toml"`). The release asset
  `mics-mcpp-v0.1.3.tar.gz` is the upstream mcpp workspace snapshot; the glob
  selects the umbrella member inside it
- **Mirror**: GLOBAL only, written as a plain string URL. No `mcpp-res` release
  exists, so the CN entry remains deferred to the maintainer
- **Autoupdate**: already declared as `tag = "v${version}-mcpp"` and
  `url = ".../releases/download/${tag}/mics-mcpp-v${version}.tar.gz"`; the
  existing rule matches `v0.1.3-mcpp` and `mics-mcpp-v0.1.3.tar.gz`

## Source and version

| | `0.1.3` |
|---|---|
| Upstream | `https://github.com/Sukanle/MICS` |
| Tag | `v0.1.3-mcpp` (commit `db9efdb0c0610c4747e8d71f50f8b3ea5c0a2c49`) |
| Tarball | `mics-mcpp-v0.1.3.tar.gz` |
| URL | `https://github.com/Sukanle/MICS/releases/download/v0.1.3-mcpp/mics-mcpp-v0.1.3.tar.gz` |
| SHA256 | `d701990ee790ecde6c8062b768be8275d0eb617547f72ceadb84eb3439117c77` |
| License | Apache-2.0 (unchanged) |

## What changed upstream

- `packages/mics/mcpp.toml` now declares `version = "0.1.3"`; the `0.1.2`
  archive still declared `0.1.1`, which drifted from the index descriptor.
- No source or public API change.
- `v0.1.3-mcpp` is a new tag, not a re-upload; the `0.1.1` and `0.1.2` entries
  and their digests remain unchanged.

## Descriptor and workspace changes

- `pkgs/s/skl.mics.lua`: append `0.1.3` to `xpm.linux`; `macosx` and `windows`
  share it through `ref = "linux"`.
- `tests/examples/mics-module/mcpp.toml`: move the consumer dependency to
  `skl.mics = "0.1.3"`.

## Verification

- `mcpp xpkg parse pkgs/s/skl.mics.lua --all-os` — `parse OK`,
  linux/macosx/windows list `0.1.1, 0.1.2, 0.1.3`.
- `lua tests/check_package_name.lua pkgs/s/skl.mics.lua`,
  `check_mirror_urls.lua`, `check_xpm_form.lua`,
  `check_reserved_namespace.lua`, `check_platform_version_parity.lua` and
  `check_duplicate_versions.lua` — all pass.
- `bash tests/run_members.sh mics-module` — `mics-module` resolves
  `skl.mics` 0.1.3 from this checkout and passes: 1 passed, 0 failed.
- The extracted `packages/mics/mcpp.toml` in the fetched 0.1.3 archive declares
  `version = "0.1.3"`.
