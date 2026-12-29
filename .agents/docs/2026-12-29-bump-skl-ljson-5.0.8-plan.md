# Bump `skl.ljson` to 5.0.7 and 5.0.8

## Summary

- **Package**: `skl.ljson` (`5.0.7`, `5.0.8`) — LJSON as C++23 modules
- **Descriptor**: `pkgs/s/skl.ljson.lua`
- **Form**: Form A (`mcpp = "*/mcpp.toml"`). The release asset is the package
  archive produced by `mcpp publish --workspace`, with `mcpp.toml` at its root
- **Mirror**: GLOBAL only for `5.0.7` and `5.0.8`, written as plain string URLs.
  The `5.0.6` entry and its CN mirror stay unchanged
- **Autoupdate**: already declared as `tag = "v${version}"` and
  `url = "https://github.com/Sukanle/LJSON/releases/download/${tag}/skl.ljson-${version}.tar.gz"`;
  both new release assets follow the template

## Source and versions

| | `5.0.7` | `5.0.8` |
|---|---|---|
| Upstream | `https://github.com/Sukanle/LJSON` | `https://github.com/Sukanle/LJSON` |
| Tag | `v5.0.7` (commit `66ec077f3f470910388d9191acba9455525232e4`) | `v5.0.8` (commit `d99e50c60e44d4cbe1fad6c2a2ba0cee0420d073`) |
| Tarball | `skl.ljson-5.0.7.tar.gz` | `skl.ljson-5.0.8.tar.gz` |
| URL | `https://github.com/Sukanle/LJSON/releases/download/v5.0.7/skl.ljson-5.0.7.tar.gz` | `https://github.com/Sukanle/LJSON/releases/download/v5.0.8/skl.ljson-5.0.8.tar.gz` |
| SHA256 | `effdbd394951ab312c00cfe26a4e0cfbcfb743987f908abd19151089df268faf` | `33f6fd0caef79ccbfc1bb794f1dde64d225b4d06be0e19cc35b0f5ecb00f80ae` |
| License | Apache-2.0 (wrapper) / MIT (upstream) | Apache-2.0 (wrapper) / MIT (upstream) |

The tags were pushed earlier without GitHub Releases; the two release assets
were uploaded on 2026-12-29 so the release-based discovery in
`xpkgindex-update` can see them.

## What changed

- `5.0.7` vendors LJSON 5.0.7 (`bff7749`, "Fix coredump when parsing key
  failed"): `JSON_VERSION` is `0x050007`; the malformed-input abort note is
  removed from the wrapper docs.
- `5.0.8` vendors LJSON 5.0.8 (`63c8284`, "Fix memory issues under certain
  abnormal conditions"): `JSON_VERSION` is `0x050008`;
  `pjson_memory_statistics()` now returns `unsigned int`, and the C++ wrapper
  adapts.
- Public modules and identities are unchanged: `skl.ljson` re-exports
  `skl.mwrap.ljson` and `skl.mwrap.ljson.macros`.

## Descriptor and workspace changes

- `pkgs/s/skl.ljson.lua`: append `5.0.7` and `5.0.8` to `xpm.linux`;
  `macosx` and `windows` share them through `ref = "linux"`. Preserve `5.0.6`
  and its CN mirror untouched. Update the header/description version to `5.0.8`.
- `tests/members/ljson-module/mcpp.toml`: move the consumer dependency to
  `ljson = "5.0.8"`.
- `tests/members/ljson-module/tests/ljson.cpp`: assert
  `JSON_VERSION == 0x050008`.

## Verification

- `mcpp xpkg parse pkgs/s/skl.ljson.lua --all-os` — parse OK; `linux`, `macosx`
  and `windows` list `5.0.6, 5.0.7, 5.0.8`.
- `lua tests/lint/check_package_name.lua`, `check_mirror_urls.lua`,
  `check_xpm_form.lua`, `check_reserved_namespace.lua`,
  `check_platform_version_parity.lua` and `check_duplicate_versions.lua` on
  `pkgs/s/skl.ljson.lua` — all pass.
- `python3 tools/ci/autoupdate/ci.py audit --base origin/main` — "All 36
  updateable GitHub-direct descriptors declared; 43 immutable snapshots require
  manual updates; all existing versions preserved."
- Updater `check_package` on the previous descriptor — `status: update-ready`,
  `discovery: releases`, candidate `5.0.8` (asset SHA256 matches
  `33f6fd0c...`).
- `bash tools/ci/run_members.sh ljson-module` — resolves `skl.ljson` `5.0.8`
  from this checkout, downloads, builds and passes: `1 passed, 0 failed`.
