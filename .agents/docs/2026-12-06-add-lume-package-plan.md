# weiwei201906.lume 0.1.7

Lume is a library-only C++23 widget/layout/render framework. The v0.1.7
release archive contains the native `mcpp.toml`, the Taitank sources under
`taitank-src`, and two native install trees: the Linux OpenGL payload in
`thirdparty/_install` and the Windows MinGW payload in
`thirdparty/_install-windows`. `build.mcpp` selects the matching tree.

This release fixes Windows package consumers: v0.1.5 and v0.1.6 embedded only
the Linux payload, so a clean Windows `mcpp add weiwei201906.lume` project
failed at link time. v0.1.7 was verified by building and running a clean
Windows consumer against the published archive.

The descriptor is Form A and names the archive, its SHA-256, the
`weiwei201906` namespace, and the `v<version>` autoupdate pattern. Existing
published version 0.1.5 is preserved alongside 0.1.7; the scan gate rejects
any update that removes an existing version. macOS is declared for version
parity only and remains experimental; a macOS consumer must supply its own
native tree.

The index consumer test imports Lume and runs on Linux and Windows (with the
mcpp MinGW GCC toolchain); macOS compiles a no-op. Validation: `mcpp xpkg parse
--all-os` reports Form A and parses OK; the descriptor SHA-256 matches the
release asset. Lume CD runs preflight, builds the Windows payload with mcpp
MinGW GCC 16.2, and packs both payloads into the release archive.
