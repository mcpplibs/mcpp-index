# Bump `skl.mics` to 0.1.2

## Summary

- **Package**: `skl.mics` (`0.1.2`) — the MICS umbrella: `import skl.mics;`
  (utils, comptime and runtime) plus the `MICS.h` registration macros
- **Descriptor**: `pkgs/s/skl.mics.lua`
- **Form**: Form A (`mcpp = "*/packages/mics/mcpp.toml"`). The release asset
  `mics-mcpp-v0.1.2.tar.gz` is the upstream mcpp workspace snapshot; the glob
  selects the umbrella member inside it
- **Mirror**: GLOBAL only, written as a plain string URL. No `mcpp-res` release
  exists, so the CN entry remains deferred to the maintainer
- **Autoupdate**: already declared as `tag = "v${version}-mcpp"` and
  `url = ".../releases/download/${tag}/mics-mcpp-v${version}.tar.gz"`; the
  existing rule matches `v0.1.2-mcpp` and `mics-mcpp-v0.1.2.tar.gz`
- **Issue**: https://github.com/mcpplibs/mcpp-index/issues/1051

## Source and version

| | `0.1.2` |
|---|---|
| Upstream | `https://github.com/Sukanle/MICS` |
| Tag | `v0.1.2-mcpp` (commit `c5893d733063099b045070dcffd832fa2eaba6be`) |
| Tarball | `mics-mcpp-v0.1.2.tar.gz` |
| URL | `https://github.com/Sukanle/MICS/releases/download/v0.1.2-mcpp/mics-mcpp-v0.1.2.tar.gz` |
| SHA256 | `c77d3169d422f069afbc0ddb6f103233932a5d2101962326e15ec3d11770f4fb` |
| License | Apache-2.0 (unchanged) |

## What changed upstream

- Build the MICS package targets as shared libraries with exported symbols and
  Windows auto-export.
- Inline exported module constants for shared libraries.
- Add Windows exported anchors to the MICS utility and runtime DLLs so
  inline-only module libraries produce non-empty import libraries.

This is a patch release with no public API change. The previous `0.1.1` entry
and its digest are unchanged; `v0.1.2-mcpp` is a new tag, not a re-upload.

## Descriptor and workspace changes

- `pkgs/s/skl.mics.lua`: append `0.1.2` to `xpm.linux`; `macosx` and `windows`
  share it through `ref = "linux"`.
- `tests/examples/mics-module/mcpp.toml`: move the consumer dependency to
  `skl.mics = "0.1.2"`.

## Verification

- `mcpp xpkg parse pkgs/s/skl.mics.lua --all-os` — `parse OK`,
  linux/macosx/windows list `0.1.1, 0.1.2`.
- `lua tests/check_package_name.lua pkgs/s/skl.mics.lua`,
  `check_mirror_urls.lua`, `check_xpm_form.lua`,
  `check_reserved_namespace.lua`, `check_platform_version_parity.lua` and
  `check_duplicate_versions.lua` — all pass.
- `bash tests/run_members.sh mics-module` — `mics-module` resolves
  `skl.mics` 0.1.2 from this checkout and passes: 1 passed, 0 failed.

The release asset downloaded from the GitHub release URL has the SHA256 above
and matches the archive used by the consumer build.
