# Design doc: bump `huxerui.huxerui` to 0.7.1

Date: 2026-12-14

This follows the 0.7.0 bump (`mcpplibs/mcpp-index#1039`). Upstream `HuxerUI/HuxerUI`
published `v0.7.1`, fixing macOS double-click handling on custom title-bar drag
regions and updating Linux AppImage/runtime-dependency bundling and docs.
`mcpp.toml` only moves `version` from `0.7.0` to `0.7.1`, and `build.mcpp` is
unchanged from `0.7.0`.

## Source and versions

| | `0.7.1` |
|---|---|
| Upstream | `https://github.com/HuxerUI/HuxerUI` |
| Tag | `v0.7.1` |
| Tarball | `archive/refs/tags/v0.7.1.tar.gz` |
| sha256 (downloaded twice) | `675cdc082f8944a0b87e1414593df0cf0120a3c77fdc267267df514fe3020699` |
| Wrap directory | `HuxerUI-0.7.1/` |
| CN mirror | None yet (plain GitHub URL per CN-mirror fallback SOP) |
| License | `MIT` (kept in descriptor; upstream `mcpp.toml` still says `Apache-2.0`) |

## Descriptor and workspace changes

- `pkgs/h/huxerui.huxerui.lua`: adds `["0.7.1"]` under `xpm.linux` (shared by
  `macosx` and `windows` via `ref = "linux"`). Earlier versions (`0.3.0`,
  `0.4.0`, `0.5.5`, `0.7.0`), `xpm.linux.deps`, and `extensions.autoupdate` are
  unchanged.
- `tests/examples/huxerui-module/mcpp.toml`: moves `huxerui = "0.7.0"` to `"0.7.1"`.

## Verification

- `mcpp xpkg parse pkgs/h/huxerui.huxerui.lua` (`mcpp 2026.12.13.2`): `parse OK`,
  listing `0.3.0, 0.4.0, 0.5.5, 0.7.0, 0.7.1` on `linux`, `macosx`, and `windows`.
- Descriptor Lua syntax and repo-wide lint checks (`check_mirror_urls.lua`,
  `check_package_name.lua`, `check_reserved_namespace.lua`,
  `check_mplugin_layout.lua`, `check_cross_package_refs.lua`,
  `check_platform_version_parity.lua`, `check_duplicate_versions.lua`,
  `check_xpm_form.lua`, `tools/platform_rows.py check`): all passed.
- `tests/install_every_version.py` (`mcpp 2026.12.13.2`, isolated `MCPP_HOME`):
  `0.3.0`, `0.4.0`, `0.5.5`, `0.7.0`, `0.7.1` all `ok`.
- `bash tests/run_members.sh huxerui-module` (`mcpp 2026.12.13.2`, isolated
  `MCPP_HOME`, `MCPP_INDEX_MIRROR=GLOBAL`): built and passed `runtime ... ok`
  (`1 passed; 0 failed`).
