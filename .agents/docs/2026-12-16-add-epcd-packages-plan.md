# Add `skl.epcd.*` packages from EPCD 0.2.0

## Summary

- **Upstream**: https://github.com/Sukanle/EPCD
- **Version**: `0.2.0` (workspace member manifests)
- **Archive**: `https://github.com/Sukanle/EPCD/archive/963762976c2cbf0afb9c434f48ee2b9c4a67b5f3.tar.gz`
- **SHA256**: `b434ad6cfc841d48e6623ded7a326cd9595cb99a147300f805f06e55098692be`
- **Shape**: Form A (`mcpp = "*/packages/<member>/mcpp.toml"`), one archive backing
  all four public package entries
- **Namespace**: the umbrella package is `skl.epcd` (`namespace = "skl"`,
  `name = "epcd"`); the public subpackages use `namespace = "skl.epcd"` and the
  member's `[package] name`. This matches the upstream manifests and the
  exported modules (`export module skl.epcd;`, `skl.epcd.interface`).
- **Autoupdate**: intentionally absent — EPCD has no release tag yet and the
  descriptor pins a commit snapshot. Add `extensions.autoupdate` when a tagged
  release exists.
- **Mirror**: GLOBAL only (plain URL string). No `mcpp-res` release exists, so
  the CN mirror is deferred to the maintainer.
- **Archive snapshot commit**: `9637629` (`fix(package): avoid mixed ABIX path
  and version dependencies`). It was needed so `skl.epcd.interface` consumes
  ABIX 0.7.0 cleanly from the index: ABIX Form A archives use path dependencies
  internally, and declaring `skl.abix.error`, `skl.abix.model` or
  `skl.abix.state` as direct version dependencies in EPCD conflicted with those
  path dependencies. `skl.epcd.interface` now declares only
  `skl.abix.interface` and `skl.mics`; `state` remains a dev-dependency for the
  registry tests.

## Entries

- `pkgs/s/skl.epcd.lua` — `skl.epcd` C++23 module package
- `pkgs/s/skl.epcd.capi.lua` — `skl.epcd.capi` stable C ABI shared library
- `pkgs/s/skl.epcd.interface.lua` — `skl.epcd.interface` ABIX Interface adapter
- `pkgs/s/skl.epcd.interface-capi.lua` — `skl.epcd.interface-capi` stable C ABI registry library

`packages/macros` is a header-only path dependency of `skl.epcd`; its include
directory propagates through that package, so it does not need its own entry
(the same treatment as ABIX's `cabi` and `macros` members). `packages/test-support`
is an internal `skl.epcd.test.support` test fixture and is not published.

All four descriptors declare the Linux archive and use `macosx = { ref = "linux" }`
and `windows = { ref = "linux" }`, since the archive is pure source.

## Dependencies

- `skl.abix.interface = "0.7.0"` and `skl.mics = "0.1.2"` for
  `skl.epcd.interface` (the other ABIX members come from the interface
  package's internal path dependencies).
- EPCD's internal members use relative path dependencies inside the archive.

## Consumer members

Added to the root workspace and `tests/examples/`:

- `epcd-module` — depends on `skl.epcd`; checks `Error`, `Status`,
  `StaticCategory`, static-domain macros and the C ABI error record layout.
- `epcd-interface-module` — depends only on `skl.epcd.interface`; checks
  `ErrorCategoryProxy`, `CategoryRegistry`, handles and provider dispatch
  through ABIX. `bind_provider` receives an lvalue provider because its rvalue
  overload is intentionally deleted.
- `epcd-capi` — depends on `skl.epcd.capi`; checks static category providers,
  category refs, text writing and truncation.
- `epcd-interface-capi` — depends on `skl.epcd.interface-capi`; creates a
  registry, adds a static domain, acquires a handle and checks messages.

## Verification

- `mcpp xpkg parse pkgs/s/skl.epcd*.lua --all-os` — `parse OK`, all three
  platforms list `0.2.0`.
- `lua tests/check_package_name.lua`, `check_mirror_urls.lua`,
  `check_xpm_form.lua`, `check_reserved_namespace.lua`,
  `check_mwrap_repo_identity.lua`, `check_cross_package_refs.lua`,
  `check_platform_version_parity.lua`, `check_duplicate_versions.lua` on the
  new descriptors — pass.
- `bash tests/run_members.sh epcd-module epcd-interface-module epcd-capi
  epcd-interface-capi` with a fresh `MCPP_HOME` — all four members pass.
- `python3 tests/install_every_version.py --mcpp mcpp pkgs/s/skl.epcd*.lua` —
  all four descriptors install `0.2.0` successfully.
- The GitHub archive was downloaded twice from the pinned commit URL; both
  copies have the SHA256 above.
