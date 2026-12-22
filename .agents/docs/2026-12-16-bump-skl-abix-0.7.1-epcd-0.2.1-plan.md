# Bump `skl.abix.*` to 0.7.1 and `skl.epcd.*` to 0.2.1

## Summary

Patch releases of the ABIX and EPCD package families remove the Form A
dependency-source override warnings: package manifests now declare
cross-package dependencies by index version instead of archive-relative
`path` dependencies.

- **ABIX**: `0.7.1` (tag `v0.7.1`, commit `b9d035f8540ecd8b6b9267af3c4d00acb41f3b10`)
  - Archive: `https://github.com/Sukanle/ABIX/archive/refs/tags/v0.7.1.tar.gz`
  - SHA256: `7a0fb4dc27b5d2efa92624c5b4c129bd277c54ebecd0c945ac3eabdca2b4bfb0`
  - 23 Form A descriptors under `pkgs/s/skl.abix*.lua`
- **EPCD**: `0.2.1` (tag `v0.2.1`, commit `0148872e599c19d7065ac73acbf19194e9962fae`)
  - Archive: `https://github.com/Sukanle/EPCD/archive/refs/tags/v0.2.1.tar.gz`
  - SHA256: `bd4000afffa1b8218b983aa006f79148e3f66c6bfa99be2b514d5ffa69b921a1`
  - 4 Form A descriptors under `pkgs/s/skl.epcd*.lua`
  - First tagged EPCD release; `extensions.autoupdate` is now present and follows
    `v${version}` plus the tag archive URL. The `0.2.0` entry keeps its original
    commit-snapshot URL and digest.

## What changed upstream

- ABIX `0.7.1` changes every public member's cross-package dependency from
  `{ path = "../sibling" }` to `"0.7.1"`. The header-only `skl.abix.cabi` and
  `skl.abix.macros` members remain path dependencies of `skl.abix.error`, the
  single package that owns their headers. The local development branch keeps
  path dependencies and drops the root `[build]` table warning.
- EPCD `0.2.1` changes `skl.epcd`, `skl.epcd.capi`, `skl.epcd.interface` and
  `skl.epcd.interface-capi` internal dependencies to `"0.2.1"` and moves its
  ABIX dependency to `0.7.1`. Only `skl.epcd` keeps `skl.epcd.macros` as a path
  dependency (the header-only member has no index entry). Its root `[build]`
  table is removed as well.
- This prevents each Form A package extraction from resolving a sibling to a
  different copy of the shared archive in `~/.mcpp/xpkgs`, which triggered
  `dependency/source-override` (path-vs-path and version-vs-path) warnings in
  consumers.

## Descriptor and workspace changes

- `pkgs/s/skl.abix*.lua`: append `0.7.1` to `xpm.linux`; preserve `0.7.0`
  with the upstream `revision = 1` refreshed archive digest. Add a note
  explaining the version-dependency manifest change.
- `pkgs/s/skl.epcd*.lua`: append `0.2.1` to `xpm.linux`; keep `0.2.0` and its
  digest. Add `extensions.autoupdate` and update the snapshot comment.
- Consumer members under `tests/examples/abix-*` and `tests/examples/epcd-*`
  move to `0.7.1` / `0.2.1`.

## Related issues

- New engine issue: https://github.com/mcpp-community/mcpp/issues/1098
  (Form A descriptors sharing one archive extract it under different roots and
  resolve internal path dependencies to different directories).
- Previous package-addition issues:
  https://github.com/mcpplibs/mcpp-index/issues/1054 (ABIX 0.7.0) and
  https://github.com/mcpplibs/mcpp-index/issues/1056 (EPCD 0.2.0).

## Verification

- `mcpp xpkg parse pkgs/s/skl.abix*.lua --all-os` and
  `mcpp xpkg parse pkgs/s/skl.epcd*.lua --all-os` — `parse OK`; linux/macosx/windows
  list `0.7.0, 0.7.1` and `0.2.0, 0.2.1` respectively.
- `lua tests/check_package_name.lua`, `check_mirror_urls.lua`,
  `check_xpm_form.lua`, `check_reserved_namespace.lua`,
  `check_cross_package_refs.lua`, `check_platform_version_parity.lua` and
  `check_duplicate_versions.lua` on all 27 descriptors — pass.
- `bash tests/run_members.sh abix-module abix-plugin-module abix-binary-capi
  abix-interface-capi abix-loader-capi epcd-module epcd-interface-module
  epcd-capi epcd-interface-capi` — all nine members pass with zero `warning:`
  lines.
- `python3 tests/install_every_version.py --mcpp mcpp <new-version descriptors>`
  — all 27 new entries (`skl.abix.*@0.7.1`, `skl.epcd.*@0.2.1`) install. The
  `0.7.0`/`0.2.0` entries keep their existing URLs; ABIX `0.7.0` retains
  upstream's refreshed archive digest and `revision = 1`.
