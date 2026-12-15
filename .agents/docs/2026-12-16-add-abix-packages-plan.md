# Add `skl.abix.*` packages from ABIX 0.7.0

## Summary

- **Upstream**: https://github.com/Sukanle/ABIX
- **Tag / version**: `v0.7.0` / `0.7.0`
- **Archive**: `https://github.com/Sukanle/ABIX/archive/refs/tags/v0.7.0.tar.gz`
- **SHA256**: `10f82d9396ffe16fb9a0dba9744a18297733fe679d51fa2d21d0caf2680b188b`
- **Shape**: Form A (`mcpp = "*/packages/<member>/mcpp.toml"`), one archive backing
  all 23 public package entries
- **Namespace**: the umbrella package is `skl.abix` (`namespace = "skl"`,
  `name = "abix"`); every public subpackage uses `namespace = "skl.abix"` and
  the member's `[package] name`. This matches the upstream manifests and the
  exported modules (`export module skl.abix;`, `skl.abix.<member>`).
- **Autoupdate**: `tag = "v${version}"`, URL
  `https://github.com/Sukanle/ABIX/archive/refs/tags/${tag}.tar.gz`
- **Mirror**: GLOBAL only (plain URL string). No `mcpp-res` release exists, so
  the CN mirror is deferred to the maintainer
- **Issue**: https://github.com/mcpplibs/mcpp-index/issues/1054

## Entries

`pkgs/s/skl.abix.lua` for the umbrella and
`pkgs/s/skl.abix.<name>.lua` for:

- `binary`, `binary-capi`, `bridge`, `config`, `dll`,
  `error`, `interface`, `interface-capi`, `lifetime`, `loader`, `loader-capi`,
  `metadata`, `model`, `plugin`, `proxy`, `rcu`, `runtime`, `runtime-capi`,
  `state`, `std`, `utils`, `utils-core`

The header-only `cabi` and `macros` members are path dependencies inside the
archive; their include directories propagate through the C ABI and module
packages, so they do not need separate entries. `rcu-stats`, `test-anchor` and
`test-support` are test fixtures (`abix.test.*`) and are not public packages.

## Dependencies

ABIX `0.7.0` consumes MICS as the external index package
`skl.mics = "0.1.2"` (already published in `mcpp-index`). The release archive's
package manifests state the dependency explicitly rather than using
workspace-inherited entries, so a Form A member resolved from the archive works
in a consumer graph.

## Consumer members

Added to the root workspace and `tests/examples/`:

- `abix-module` — depends on `skl.abix`; imports `skl.abix` and checks the
  umbrella types plus the transitive `SKL/ABIX/CABI/CAPI.h` header.
- `abix-plugin-module` — depends on `skl.abix.plugin`; checks plugin manifest
  validation and semantic-version comparison.
- `abix-binary-capi` — depends on `skl.abix.binary-capi`; calls the ABI version,
  format probes and parse failure path.
- `abix-interface-capi` — depends on `skl.abix.interface-capi`; creates/destroys a
  catalog and checks the version and fixed capacities.
- `abix-loader-capi` — depends on `skl.abix.loader-capi`; checks the ABI version
  and stable loader-id mapping.

## Verification

- `mcpp xpkg parse pkgs/s/skl.abix*.lua --all-os` — `parse OK`, all three
  platforms list `0.7.0`.
- `lua tests/check_package_name.lua`, `check_mirror_urls.lua`,
  `check_xpm_form.lua`, `check_reserved_namespace.lua`,
  `check_platform_version_parity.lua`, `check_duplicate_versions.lua` on the
  new descriptors — pass.
- `bash tests/run_members.sh abix-module abix-plugin-module abix-binary-capi
  abix-interface-capi abix-loader-capi` — all five members pass.
- The archive was downloaded twice from the tag URL; both copies have the
  SHA256 above.
