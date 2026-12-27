# Design doc: bump `compat.websocket` to 13.0.0 (IXWebSocket)

Date: 2026-12-25

Upstream `machinezone/IXWebSocket` published `v13.0.0` (2026-11-20), a major
release with 53 merged pull requests since 12.1.0. This adds `13.0.0` to
`pkgs/compat/websocket.lua` and moves the three websocket consumers to it.

## Source and versions

| | `13.0.0` |
|---|---|
| Upstream | `https://github.com/machinezone/IXWebSocket` |
| Tag | `v13.0.0` |
| Tarball | `archive/refs/tags/v13.0.0.tar.gz` |
| sha256 (downloaded twice) | `39620f5b7f85f806e8189cffde9c3ffbb37f8374fccf57d3e5aaced929690ea3` |
| Wrap directory | `IXWebSocket-13.0.0/` |
| CN mirror | `mcpp-res/websocket` 13.0.0, byte-identical with the GitHub archive |
| License | `BSD-3-Clause` (LICENSE.txt; descriptor previously said `MIT` and is corrected here) |

## What changed in the descriptor

- `xpm.linux` gains `["13.0.0"]` with a plain upstream URL; `macosx` and
  `windows` refer to `linux`. The `12.0.1` and `12.1.0` entries are unchanged.
- Upstream CMake's `IXWEBSOCKET_SOURCES` grew from 36 to 37 TUs: `IXSocks5.cpp`
  is added to the client base (33 client TUs after the four server TUs remain
  excluded).
- 13.0.0's public `IXWebSocketPerMessageDeflateCodec.h` includes the
  CMake-generated `<ixwebsocket/IXWebSocketCodecConfig.h>`, whose only content
  is `IXWEBSOCKET_CODEC_USE_ZLIB`. The descriptor ships one snapshot under
  `mcpp_generated/ixwebsocket/` whose value is derived from the package's own
  `IXWEBSOCKET_USE_ZLIB` feature define; feature defines are interface
  contributions in mcpp, so the package TUs and consumers see the same layout.
  Older versions never include this header, so one file serves every version.
- Windows `ldflags` add `-lcrypt32` for the 13.0.0 OpenSSL backend's
  `loadWindowsSystemCertificates()` calls, unconditionally (mcpp has no
  platform-local feature ldflags; harmless for the base build).
- The existing `extensions.autoupdate` declaration is kept; this upgrade needed
  a manual recipe update (new TU and generated config header), which candidate
  CI will catch on future bumps.

## Consumer changes

- `tests/members/websocket/mcpp.toml`: `13.0.0` (base, zero features).
- `tests/members/websocket-features/mcpp.toml`: `13.0.0` with `server`, `zlib`.
- `tests/members/websocket-tls/mcpp.toml`: `13.0.0` with `tls`, `server` on
  linux/macos/windows.

## Verification (mcpp 2026.12.13.2, isolated `MCPP_HOME`, `MCPP_INDEX_MIRROR=GLOBAL`)

- `mcpp xpkg parse pkgs/compat/websocket.lua`: `parse OK`, 3 versions on all
  three platforms, 33 sources, 2 include dirs, 1 generated file, 3 features.
- Descriptor lint (`check_xpm_form`, `check_mirror_urls`, `check_package_name`,
  `check_reserved_namespace`, `check_mplugin_layout`,
  `check_platform_version_parity`, `check_duplicate_versions`,
  `tools/platform_rows.py check`): all passed.
- `bash tests/run_members.sh websocket`: built and passed, 11 assertions
  (`test result ok. 1 passed; 0 failed`).
- `bash tests/run_members.sh websocket-features`: built and passed, including
  `per-message-deflate compressed the wire (wireSize=80 << 65536)`
  (`test result ok. 1 passed; 0 failed`).
- `bash tests/run_members.sh websocket-tls`: built and passed with the `tls`
  and `server` features (`test result ok. 1 passed; 0 failed`).
- Negative check: the base build cache for `compat.websocket@13.0.0` contains
  `IXSocks5.o` and `IXWebSocketPerMessageDeflateCodec.o` only — no server TU
  and no `IXSocketOpenSSL.o`; the `tls` build contains `IXSocketOpenSSL.o`.
- Platform coverage: Linux (gcc 16.2.0) verified locally; macOS and Windows
  are covered by this PR's workspace jobs.

12.x stays built: `tests/standalone/versions/compat.websocket` builds and runs every listed version.
