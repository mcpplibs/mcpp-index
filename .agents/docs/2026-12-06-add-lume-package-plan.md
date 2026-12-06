# weiwei201906.lume 0.1.3

Lume is a library-only C++23 widget/layout/render framework. The v0.1.3
release archive contains the native `mcpp.toml`; the descriptor is Form A and
only names the archive, its SHA-256, the `weiwei201906` namespace, and the
`v<version>` autoupdate pattern.

The archive is a source package. Its `.gitmodules` native stack (Tgfx,
Taitank, FreeType, PathKit, skcms, concurrentqueue, highway, gflags, glog)
is not vendored in the archive; a source build needs an initialized repository
or a prebuilt native install tree supplied through `LUME_THIRDPARTY_DIR` and
`LUME_INSTALL_DIR`.

The descriptor uses one GitHub release URL for all three platform blocks. The
autoupdater follows the `v<version>` tag. Lume removed its example binary in
v0.1.3, so consumers are library applications that import `lume` and own their
window.

Validation: `mcpp xpkg parse --all-os` reports Form A and parses OK; the
descriptor SHA-256 matches the release asset. Lume CI runs
`scripts/check-package.sh`, which publishes the archive, emits this descriptor,
builds a downstream consumer on native Linux, and runs it. A fresh
`mcpp new` project with a path dependency on the archive also built and ran.
