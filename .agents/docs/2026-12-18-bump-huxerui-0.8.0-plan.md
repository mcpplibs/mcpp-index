# Design doc: bump `huxerui.huxerui` to 0.8.0

Date: 2026-12-18

This follows the 0.7.1 bump (`mcpplibs/mcpp-index#1050`). Upstream `HuxerUI/HuxerUI`
published `v0.8.0`, adding built-in controls (`SpinBox`, `RangeSlider`,
`Breadcrumb`), `PreventFocusChange`, `PopupStyle::motion`, desktop global
shortcuts, runtime window geometry and display queries, cross-platform external
opening, desktop single-instance enforcement, `Backdrop` partial repaint & GPU
filtering, and Windows/Linux/TextField/Overlay bug fixes. `mcpp.toml` only moves
`version` from `0.7.1` to `0.8.0`, `build.mcpp` is unchanged, and
`modules/huxerui.cppm` adds exports for the new public API symbols.

## Source and versions

| | `0.8.0` |
|---|---|
| Upstream | `https://github.com/HuxerUI/HuxerUI` |
| Tag | `v0.8.0` |
| Tarball | `archive/refs/tags/v0.8.0.tar.gz` |
| sha256 (downloaded twice) | `050f367fa52955b1143b61318893fbe7869a381cb169b6fdf733e292161089b5` |
| Wrap directory | `HuxerUI-0.8.0/` |
| CN mirror | None yet (plain GitHub URL per CN-mirror fallback SOP) |
| License | `MIT` (kept in descriptor; upstream `mcpp.toml` still says `Apache-2.0`) |

## Descriptor and workspace changes

- `pkgs/h/huxerui.huxerui.lua`: adds `["0.8.0"]` under `xpm.linux` (shared by
  `macosx` and `windows` via `ref = "linux"`). Earlier versions (`0.3.0`,
  `0.4.0`, `0.5.5`, `0.7.0`, `0.7.1`), `xpm.linux.deps`, and
  `extensions.autoupdate` are unchanged.
- `tests/examples/huxerui-module/mcpp.toml`: moves `huxerui = "0.7.1"` to `"0.8.0"`.
- `.github/workflows/validate.yml` & `.github/workflows/xpkgindex-update.yml`:
  seeds xlings' Windows download cache for `xim:curl@8.21.0`
  (`curl-8.21.0_7-win64-mingw.zip`, pinned SHA-256
  `e469dcdb219d0eca9236b01c7e4bb34fe04af3d4036d350829178dc60f241ae4`) from its
  Wayback snapshot when `curl.se/windows/dl-8.21.0_7/` returns HTTP 404 after
  upstream rotated to `8.24.0_1`. `mcpp.plugins` (`dist-wix`) provisions
  `xim:wix@5.0.2-1` on Windows, which depends on `xim:curl@8.21.0`.

## Verification

- `mcpp xpkg parse pkgs/h/huxerui.huxerui.lua` (`mcpp 2026.12.13.2`): `parse OK`,
  listing `0.3.0, 0.4.0, 0.5.5, 0.7.0, 0.7.1, 0.8.0` on `linux`, `macosx`, and
  `windows`.
- Descriptor Lua syntax and repo-wide lint checks (`check_capability_providers.lua`,
  `check_mirror_urls.lua`, `check_package_name.lua`,
  `check_reserved_namespace.lua`, `check_mplugin_layout.lua`,
  `check_cross_package_refs.lua`, `check_platform_version_parity.lua`,
  `check_duplicate_versions.lua`, `check_xpm_form.lua`,
  `check_mwrap_repo_identity.lua`, `check_compat_layout.py`,
  `tools/platform_rows.py check`): all passed.
- Autoupdate audit/inspect/check (`openxlings/xpkgindex-update@96f7bd33`):
  `tests/autoupdate/ci.py audit` passed; `inspect`/`check` for `huxerui:huxerui`
  confirmed `up-to-date` at `0.8.0`.
- `tests/install_every_version.py` (`mcpp 2026.12.13.2`, isolated `MCPP_HOME`):
  `0.3.0`, `0.4.0`, `0.5.5`, `0.7.0`, `0.7.1`, `0.8.0` all `ok`.
- `bash tests/run_members.sh huxerui-module` (`mcpp 2026.12.13.2`, isolated
  `MCPP_HOME`, `MCPP_INDEX_MIRROR=GLOBAL`): built `huxerui.huxerui v0.8.0` and
  passed `runtime ... ok` (`1 passed; 0 failed`).
