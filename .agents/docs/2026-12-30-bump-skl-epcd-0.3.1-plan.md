# Bump `skl.epcd.*` to 0.3.1

## Summary

EPCD 0.3.1 updates its mcpp dependency set and adapts the package family to
mcpp 2026.12.29.1: `cxx_runtime` is owned by the build root (mcpp#1168), so the
shared C ABI libraries no longer hard-code `cxx_runtime = { shared = "self-contained" }`.

- Tag: `v0.3.1`
- Commit: `1789087e70ee4045ed0621fe52568198c8ff382b` (`fix(deps): keep MICS 0.1.2 for ABIX 0.7.1 compatibility`, following `18169d5`)
- Archive: `https://github.com/Sukanle/EPCD/archive/refs/tags/v0.3.1.tar.gz`
- SHA256: `e87ba71dd584edf335050747a6528e611b5585e694da690750a6fe10f209ce44`
- 4 Form A descriptors under `pkgs/s/skl.epcd*.lua`

## What changed upstream

- `cxx_runtime` is read from the build root since mcpp 2026.12.29.1
  (mcpp#1168). `packages/capi/mcpp.toml` and
  `packages/interface-capi/mcpp.toml` drop their hard-coded
  `cxx_runtime = { shared = "self-contained" }`; a consuming program states the
  contract for every shared library it loads (for example
  `[target.'cfg(os = "macos")'] cxx_runtime = "host-coupled"`).
- Consuming the 0.3.1 archive therefore needs mcpp 2026.12.29.1 or newer.
- `mcpplibs.mtest` moves from 0.11.3 to 0.11.8 and `mcpp.lock` is refreshed
  (`openkal` 0.27.6, `openkal-linux` 0.28.13, `os` 0.4.27).
- `skl.mics` stays at 0.1.2: ABIX 0.7.1 pins `skl.mics = "0.1.2"`, so a
  standalone consumer of `skl.epcd.interface` cannot resolve MICS 0.1.3 without
  a workspace override.
- CI pins mcpp and xlings at 2026.12.29.1. `scripts/check_abi_surfaces.py` and
  the Windows test PATH follow the new
  `target/<target>/<profile>/bin/<package>/` layout.
- The package family version is bumped to 0.3.1.

## Descriptor and workspace changes

- `pkgs/s/skl.epcd*.lua`: append `0.3.1` to `xpm.linux` using the plain-string
  GitHub tag archive URL; preserve `0.2.0`, `0.2.1` and `0.3.0` with their CN
  mirrors unchanged. No CN mirror is added for `0.3.1` because this session has
  no `mcpp-res` write access; the `autoupdate` template still matches
  `v${version}`.
- Consumer members `epcd-module`, `epcd-interface-module`, `epcd-capi` and
  `epcd-interface-capi` move to `0.3.1`.

## Verification

- `mcpp xpkg parse pkgs/s/skl.epcd.lua pkgs/s/skl.epcd.capi.lua
  pkgs/s/skl.epcd.interface.lua pkgs/s/skl.epcd.interface-capi.lua --all-os` —
  all four parse OK and list `0.2.0, 0.2.1, 0.3.0, 0.3.1` on Linux, macOS and
  Windows.
- `lua tests/lint/check_package_name.lua`, `check_mirror_urls.lua`,
  `check_xpm_form.lua`, `check_reserved_namespace.lua`,
  `check_mplugin_layout.lua` on all four descriptors — pass.
- `lua tests/lint/check_cross_package_refs.lua`, `check_platform_version_parity.lua`
  and `check_duplicate_versions.lua` over `pkgs/*/*.lua` — pass.
- `PYTHONPATH=<xpkgindex-update>/src python3 tools/ci/autoupdate/ci.py audit
  --base origin/main --output coverage.json` — all 40 updateable GitHub-direct
  descriptors declared; 43 immutable snapshots; existing versions preserved.
- `bash tools/ci/run_members.sh epcd-module epcd-interface-module epcd-capi
  epcd-interface-capi` — all four members pass.
