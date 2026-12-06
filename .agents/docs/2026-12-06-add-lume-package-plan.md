# weiwei201906.lume 0.1.5

Lume is a library-only C++23 widget/layout/render framework. The v0.1.5
release archive contains the native `mcpp.toml`, the Linux OpenGL install tree
under `thirdparty/_install`, and the Taitank sources under `thirdparty/taitank`.
The descriptor is Form A and only names the archive, its SHA-256, the
`weiwei201906` namespace, and the `v<version>` autoupdate pattern.

A clean Linux consumer can build `import lume` without external environment:
the bundled native tree supplies the headers and archives. Windows and macOS
consumers still need their own native tree; the index consumer test imports
Lume only on Linux and compiles an empty program elsewhere.

The descriptor uses one GitHub release URL for all three platform blocks. The
autoupdater follows the `v<version>` tag. Lume removed its example binary in
v0.1.3, so consumers are library applications that own their window.

Validation: `mcpp xpkg parse --all-os` reports Form A and parses OK; the
descriptor SHA-256 matches the release asset. Lume CI runs
`scripts/check-package.sh` and `scripts/package-release.sh` on native Linux.


