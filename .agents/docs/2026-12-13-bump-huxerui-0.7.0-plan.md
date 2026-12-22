# Design doc: bump `huxerui.huxerui` to 0.7.0

Date: 2026-12-13

This follows the 0.5.5 bump (`mcpplibs/mcpp-index#837`). Upstream `HuxerUI/HuxerUI`
published `v0.7.0` (following `v0.6.0` and `v0.6.1`), fixing the Linux runtime
closure defect introduced when the 36 Linux `xlings.workspace` payloads were
switched to `provision = "on-request"`.

## Source and versions

| | `0.7.0` |
|---|---|
| Upstream | `https://github.com/HuxerUI/HuxerUI` |
| Tag | `v0.7.0` |
| Tarball | `archive/refs/tags/v0.7.0.tar.gz` |
| sha256 (downloaded twice) | `0497e60aff5f6f2f323732c76da7d58f1d6a322b5f436e7bb2c4ecfd9323b309` |
| Wrap directory | `HuxerUI-0.7.0/` |
| CN mirror | None yet (plain GitHub URL per CN-mirror fallback SOP) |
| License | `MIT` (kept in descriptor; upstream `mcpp.toml` still says `Apache-2.0`) |

## Why `0.6.0` / `0.6.1` are skipped

- Starting in `0.6.0`, upstream marked the 36 `xim:*` entries under
  `[target.'cfg(all(os = "linux", not(env = "android")))'.xlings.workspace]` with
  `provision = "on-request"` so `--sysroot path:/` builds skip downloading xlings
  GTK payloads.
- Without eager SubOS provisioning, those shared libraries are absent from
  `subos/default/lib`, while `0.6.0`/`0.6.1` `build.mcpp` only emitted
  `mcpp::link_search(dir)` without `mcpp::runtime_search_dir(dir)`. Under CI's
  pinned `mcpp` (`2026.12.12.1` / `2026.12.13.2`), both `0.6.0` and `0.6.1` failed
  `runtime closure validation failed` on `tests/examples/huxerui-module`.
- `0.7.0` (`HuxerUI/HuxerUI#236`, commit `a49c2c3`) updates `build.mcpp` to emit
  `mcpp::runtime_search_dir()` for resolved `-L` directories and shared-library
  payload directories in default xlings mode (`!libdir.empty()`).

## Descriptor and workspace changes

- `pkgs/h/huxerui.huxerui.lua`: adds `["0.7.0"]` under `xpm.linux` (shared by
  `macosx` and `windows` via `ref = "linux"`). Earlier versions (`0.3.0`,
  `0.4.0`, `0.5.5`), `xpm.linux.deps`, and `extensions.autoupdate` are unchanged.
- `tests/examples/huxerui-module/mcpp.toml`: moves `huxerui = "0.5.5"` to `"0.7.0"`.

## Verification

- `mcpp xpkg parse pkgs/h/huxerui.huxerui.lua` (`mcpp 2026.12.13.2`): `parse OK`,
  listing `0.3.0, 0.4.0, 0.5.5, 0.7.0` on `linux`, `macosx`, and `windows`.
- Descriptor Lua syntax and repo-wide lint checks (`check_mirror_urls.lua`,
  `check_package_name.lua`, `check_reserved_namespace.lua`,
  `check_mplugin_layout.lua`, `check_cross_package_refs.lua`,
  `check_platform_version_parity.lua`, `check_duplicate_versions.lua`,
  `check_xpm_form.lua`, `tools/platform_rows.py check`): all passed.
- `tests/install_every_version.py` (`mcpp 2026.12.13.2`, isolated `MCPP_HOME`):
  `0.3.0`, `0.4.0`, `0.5.5`, `0.7.0` all `ok`.
- `bash tests/run_members.sh huxerui-module` (`mcpp 2026.12.13.2`, isolated
  `MCPP_HOME`, `MCPP_INDEX_MIRROR=GLOBAL`): built and passed `runtime ... ok`
  (`1 passed; 0 failed`).
