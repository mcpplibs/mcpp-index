# weiwei201906.lume 0.1.1

Lume is a C++23 modular UI framework. The package is a Form A entry: the
release archive contains the native `mcpp.toml`, so the descriptor only names
the published archive, its SHA-256, and the namespace.

The archive is a source package. Its `.gitmodules` native stack (Tgfx,
Taitank, FreeType, PathKit, skcms, concurrentqueue, highway, gflags, glog)
is not vendored in the archive; a source build needs an initialized repository
or a prebuilt native install tree supplied through `LUME_THIRDPARTY_DIR` and
`LUME_INSTALL_DIR`.

The descriptor uses one GitHub release URL for all three platform blocks. The
autoupdater follows the `v<version>` tag. The index workspace member
`tests/examples/lume-calendar` resolves the candidate descriptor through
`[indices] weiwei201906 = { path = "../../.." }` and builds a small widget tree
with the library module `lume`.

Validation: `mcpp publish --dry-run` produced the archive and the SHA-256 in
the descriptor matches it. `mcpp xpkg parse --all-os` reports Form A and
parses OK. A fresh `mcpp new calendar` consumer with a `{ path = ... }`
dependency on the release archive built and ran the D3D12 backend
(`calendar.exe --max_frames=3`, exit 0).
