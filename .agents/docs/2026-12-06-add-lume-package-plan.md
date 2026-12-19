# weiwei201906.lume 0.1.9

Lume is a library-only C++23 widget/layout/render framework. The v0.1.9
release archive contains the native `mcpp.toml`, the Taitank sources under
`taitank-src`, and two native install trees: the Linux OpenGL payload in
`thirdparty/_install` and the Windows MinGW payload in
`thirdparty/_install-windows`. The modules-first `build.mcpp` selects the
matching tree with `mcpp::target_os()`.

This release fixes the callback-lifetime, engine shutdown, and macOS surface
threading gaps, adds incremental text-cache eviction, O(1) build queueing and
allocation-free captured pointer dispatch, and removes full frames for
unhandled moves. The runtime flags now use `mcpplibs.cmdline` 0.7.0; gflags was
removed. CI runs a reusable Linux+Windows build matrix, two sharded clang-tidy
jobs, and the isolated mcpp sandbox consumer check. macOS remains experimental
and needs its own native tree.

The descriptor is Form A and names the archive, its SHA-256, the
`weiwei201906` namespace, and the `v<version>` autoupdate pattern. Existing
published versions 0.1.5 and 0.1.7 are preserved alongside 0.1.8; the scan gate
rejects any update that removes an existing version.

The index consumer test imports Lume and runs on Linux and Windows (with the
mcpp MinGW GCC toolchain); macOS compiles a no-op. Validation: `mcpp xpkg parse
--all-os` reports Form A and parses OK; the descriptor SHA-256 matches the
release asset. Lume CD runs preflight, a Linux+Windows build/test matrix, and
packs both payloads into the release archive.

0.1.9 fixes the L-02..L-13 review items: disabled Button hit testing, clip-to-bounds painting, a growable text arena with bounded drop warnings, configurable presentation timeout, Tgfx-parity text metrics, deterministic coroutine/ring-queue contracts, rolling native payloads, and differential PR tidy. 0.1.8 remains listed and 0.1.5/0.1.7 are preserved.

