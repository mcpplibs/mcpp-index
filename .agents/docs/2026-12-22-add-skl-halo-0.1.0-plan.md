# Add `skl.halo.*` packages from HALO 0.1.0

## Summary

- **Upstream**: https://github.com/Sukanle/HALO
- **Tag / version**: `v0.1.0` / `0.1.0` (tag commit `87d06beb3cf7f5d752a192d9d07f8b2953f8bbb9`)
- **Archive**: `https://github.com/Sukanle/HALO/archive/refs/tags/v0.1.0.tar.gz`
- **SHA256**: `56ed4b3e7d979ef6733bdfe9d2176a6b78d18ca8724b1afba70cad4826e9890e`
- **Shape**: Form A (`mcpp = "*/packages/<member>/mcpp.toml"`), one tag archive
  backing all three public package entries
- **Namespace**: the host kernel is `skl.halo` (`namespace = "skl"`,
  `name = "halo"`); the C ABI and plugin adapter use `namespace = "skl.halo"`
  with member names `capi` and `plugin`. This matches the upstream manifests
  and exported modules (`export module skl.halo;`, `skl.halo.plugin`).
- **Autoupdate**: `tag = "v${version}"`, URL
  `https://github.com/Sukanle/HALO/archive/refs/tags/${tag}.tar.gz`
- **Mirror**: GLOBAL only (plain URL string). No `mcpp-res` release exists, so
  the CN mirror is deferred to the maintainer.

## Entries

- `pkgs/s/skl.halo.lua` — HALO host logging kernel and host function API
  (`packages/core/mcpp.toml`)
- `pkgs/s/skl.halo.capi.lua` — HALO stable C ABI shared library
  (`packages/capi/mcpp.toml`)
- `pkgs/s/skl.halo.plugin.lua` — HALO ABIX plugin adapter and LogState bridge
  (`packages/plugin/mcpp.toml`)

The three test plugins under `packages/plugins/` are workspace fixtures
(`skl.halo.test.*`) and are not published. The `skl.halo.host` module is part
of `skl.halo` and is not a separate entry; `abi/exports.txt` belongs to the
same package as `skl.halo.capi`.

## Dependencies

- `skl.halo` depends on `odygrd.quill = "13.1.0"` and `skl.epcd = "0.2.1"`.
- `skl.halo.capi` depends on `skl.halo = "0.1.0"`; it uses mcpp's exact export
  map (`exports = "abi/exports.txt"`) for Unix and `windows_auto_export = true`
  for MSVC. The 23 exported symbols are exactly the `HALO_CAPI_API`
  declarations in `SKL/HALO/CABI/Halo.h`.
- `skl.halo.plugin` depends on `skl.halo.capi = "0.1.0"`,
  `'skl.halo' = "0.1.0"`, `skl.abix.plugin = "0.7.1"`,
  `skl.abix.utils = "0.7.1"`.
  The published plugin manifest requests `skl.abix.plugin` with
  `linkage = "shared"` because the workspace also carries dynamic test plugins;
  a root consumer that links only `skl.halo.plugin` gets mcpp's informational
  notice that the root project controls link forms, while the static link of
  one executable still succeeds.
- `skl.halo` shared target exports its own `*skl*` module symbols plus the
  Quill operators required by the inline `skl.halo.host` templates (`*quill*`);
  `skl.halo.plugin` exports `*skl*`.
- Internal cross-package dependencies use index versions in the release archive
  so Form A extracts resolve one copy of each HALO package, matching the ABIX
  0.7.1 / EPCD 0.2.1 release pattern.

## Consumer members

Added to the root workspace and `tests/examples/`:

- `halo-module` — depends on `skl.halo`; imports `skl.halo` and
  `skl.halo.host`, creates a runtime, registers a null sink/logger, writes a
  host log line, flushes, and shuts down.
- `halo-capi` — depends on `skl.halo.capi`; includes only
  `SKL/HALO/CABI/Halo.h`, checks version/domain, runs the C ABI lifecycle with a
  null sink and formatted log, flushes and shuts down.
- `halo-plugin-module` — depends on `skl.halo.plugin`; includes
  `SKL/HALO/Plugin/Plugin.h`, imports `skl.halo.plugin`/`skl.abix.plugin`,
  checks the HALO.PLUGIN error domain and an invalid bridge attach, proving the
  module, headers, ABIX shared dependency and HALO C ABI dependency link.

## Verification

Run with the mcpp pinned by `validate.yml` (`mcpp 2026.12.13.2`):

- `mcpp xpkg parse pkgs/s/skl.halo*.lua --all-os` — `parse OK`; each platform
  lists `0.1.0`.
- `lua tests/check_package_name.lua`, `check_xpm_form.lua`,
  `check_mirror_urls.lua`, `check_reserved_namespace.lua`,
  `check_platform_version_parity.lua`, `check_duplicate_versions.lua` on the
  three descriptors and `check_cross_package_refs.lua pkgs/*/*.lua` — all pass.
- Fresh copy + fresh home: `bash tests/run_members.sh halo-module halo-capi
  halo-plugin-module` — all three pass (only the root-linkage informational
  warning on `halo-plugin-module`).
- Fresh home with built-in candidate index: `python3
  tests/install_every_version.py --mcpp <pinned> pkgs/s/skl.halo.lua
  pkgs/s/skl.halo.capi.lua pkgs/s/skl.halo.plugin.lua` —
  `skl.halo@0.1.0: ok`, `skl.halo.capi@0.1.0: ok`,
  `skl.halo.plugin@0.1.0: ok`.
- The GitHub tag archive was downloaded twice; both copies have SHA256
  `56ed4b3e7d979ef6733bdfe9d2176a6b78d18ca8724b1afba70cad4826e9890e`.
  It contains the deduplicated license headers, the C-safe `1000U`/`4096U`
  constants, and `packages/capi/abi/exports.txt`.
