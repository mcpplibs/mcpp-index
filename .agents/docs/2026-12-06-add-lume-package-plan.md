# weiwei201906.lume 0.2.0 and 0.2.1

Lume is a library-only C++23 widget/layout/render framework. The release
archives contain the native `mcpp.toml`, Taitank sources under `taitank-src`,
and native install trees. The default archive carries Linux OpenGL in
`thirdparty/_install` and Windows MinGW OpenGL in `thirdparty/_install-windows`;
`build.mcpp` selects the matching tree with `mcpp::target_os()` and imports
`mcpplibs.os`; the build-only `tools/mcpp-os-link` helper supplies Windows link
flags for an upstream mcpp 2026.12.18.1 cfg-env bug.

v0.2.0 adds keyed retained reconciliation and multi-child build, per-tree state
and thread ownership, incremental layout bounds, Windows logical-DIP DPI
scaling, input/accessibility foundations (hover, selection, IME preedit,
per-pointer capture, semantics, TextField scrolling), and the mcpp 2026.12.18.1
toolchain.

v0.2.1 keeps the default OpenGL archive and adds per-platform/per-backend
archives: `-linux-x64-gl`, `-windows-x64-gl`, `-windows-x64-vulkan`, and
`-windows-x64-d3d12`, plus `release-matrix.json` and `SHA256SUMS`. Linux Vulkan
and macOS are excluded by design. The mcpp-index descriptor points at the
default combined OpenGL archive; backend variants are additional release assets.

The descriptor is Form A and names the archive, its SHA-256, the
`weiwei201906` namespace, and the `v<version>` autoupdate pattern. Existing
published versions 0.1.5, 0.1.7, 0.1.8, and 0.1.9 are preserved alongside
0.2.0 and 0.2.1; the scan gate rejects any update that removes an existing
version.

The index consumer test imports Lume and runs on Linux and Windows (with the
mcpp MinGW GCC toolchain); macOS compiles a no-op. Validation: `mcpp xpkg parse
--all-os` reports Form A and parses OK; each descriptor SHA-256 matches the
release asset. Lume CD runs preflight, OpenGL validation builds, Vulkan/D3D12
payload builds, and publishes the matrix.
