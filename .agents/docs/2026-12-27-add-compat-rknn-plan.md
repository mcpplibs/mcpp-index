# Add compat.rknn 2.5.0 (Rockchip RKNN runtime, Linux aarch64)

## Source and packaging

- Upstream: `airockchip/rknn-toolkit2` tag `v2.5.0` (2026-10-13). The C runtime lives at
  `rknpu2/runtime/Linux/librknn_api/` (headers `rknn_api.h`, `rknn_custom_op.h`,
  `rknn_matmul_api.h`; `aarch64/librknnrt.so`, `aarch64/librknnmrt.so`). The source tree of that
  tag is ~2.2 GB unpacked (examples, Python packages, docs); upstream publishes no standalone
  runtime release asset.
- The downloaded runtime at `/home/tz/下载/rknnrt` matches the upstream `v2.5.0` files
  byte-for-byte (`librknnrt.so` reports `librknnrt version: 2.5.0 (74ea630ce8@2026-09-30T09:41:17)`;
  sha256 `rknn_api.h` `2d4160cd…`, `rknn_custom_op.h` `af5983da…`, `rknn_matmul_api.h`
  `aaadd9a7…`, `aarch64/librknnrt.so` `4b6cc575…`, `aarch64/librknnmrt.so` `6283d5b9…`).
  The armhf / armhf-uclibc libraries in that download are not packaged (this package is Linux
  aarch64 only).
- Runtime-only public repository: `https://github.com/tz12323/rknpu2`, commit
  `9db9227b4b15865afa0090dd26f7dcd9bdd38bb1`, tag `v2.5.0`, holding only:
  - `include/{rknn_api.h,rknn_custom_op.h,rknn_matmul_api.h,Float16.h}` (`Float16.h` is the
    unchanged `rknpu2/examples/3rdparty/fp16/Float16.h`, sha256 `b394d317…`)
  - `Linux/aarch64/{librknnrt.so,librknnmrt.so}`
  - `LICENSE` (the upstream v2.5.0 RKNN SDK License; required as the licence notice)
- Download URL (immutable commit archive):
  `https://github.com/tz12323/rknpu2/archive/9db9227b4b15865afa0090dd26f7dcd9bdd38bb1.tar.gz`,
  sha256 `7d9a250abca4368ebf3f87c7d797ac087c3592caa5da5d87b9e77d1ecbd17bb0`
  (downloaded twice with identical digest; top-level directory
  `rknpu2-9db9227b4b15865afa0090dd26f7dcd9bdd38bb1/`).
- The full commit archive URL lets the updater scan audit (`tools/ci/autoupdate/ci.py`) classify
  the descriptor as a manual snapshot without `extensions.autoupdate`; an earlier PR commit with
  the tag URL failed `scan` with `missing autoupdate: compat:rknn`.
- History: the repository first carried `v2.3.2` (commit `4bf13255…`, archive sha256
  `c7af64af…`); that tag remains in `tz12323/rknpu2`, and the package was moved to `v2.5.0`
  before merging (v2.5.0 headers carry Rockchip's ordinary copyright notice instead of the
  older "confidential" header notice).

## Descriptor (`pkgs/compat/rknn.lua`)

- **Shape**: prebuilt SDK compat package, C API (`#include <rknn_api.h>`).
- **Platform**: Linux aarch64 only (`platform_versions_diverge = true`). `xpm` has no
  per-architecture entry, so the anchor TU rejects non-aarch64 and non-glibc targets with
  `#error`, and `linux.requires = { "mcpp:c-abi=glibc" }`. The consumer member declares the
  dependency only under `[target.'cfg(all(linux, arch = "aarch64"))'.dependencies.compat]`.
- **Install layout**: the archive's top-level directory (`rknpu2-<version>` for tags,
  `rknpu2-<commit>` for commit archives) is discovered with `fs.list` and moved to a fixed
  `rknn/` directory in the package prefix, so the descriptor paths (`rknn/include`,
  `rknn/LICENSE`, `rknn/Linux/aarch64`) do not depend on the archive's name or version.
- **Linux runtime**: `librknnrt.so` has SONAME `librknnrt.so`, no RUNPATH, NEEDED
  `libstdc++.so.6`, `libgcc_s.so.1`, `libpthread.so.0`, `libdl.so.2`, `libm.so.6`, `libc.so.6`
  (symbol versions need only `GLIBC_2.17`, `GLIBCXX_3.4.22`); `librknnmrt.so` has SONAME
  `librknnmrt.so` and needs only `libm.so.6`/`libc.so.6`. `install()` calls `elfpatch.skip()`,
  links `libstdc++.so.6`/`libgcc_s.so.1` from `xim:gcc-runtime@15.1.0` and the compatibility
  stubs `libdl.so.2`/`librt.so.1`/`libpthread.so.0` from `xim:glibc@2.44.3` beside the
  libraries, and sets `DT_RPATH=$ORIGIN` on both `.so` files with `patchelf --force-rpath` so
  one directory resolves the closure. `libraries = { "rknnrt" }`, link and runtime search dirs
  point at `rknn/Linux/aarch64`.
- **Licence**: upstream `v2.5.0` `LICENSE` is the RKNN SDK License (not SPDX);
  `licenses = { "LicenseRef-Rockchip-RKNN-License" }` and `license_files = { "rknn/LICENSE" }`.
  Redistribution/repackaging was requested by the repository owner; maintainers should confirm
  the licence before mirroring.
- **No autoupdate** (the repackaged runtime archive is versioned by hand in `tz12323/rknpu2` and a
  new version needs a new archive + hash); the full commit archive URL makes the updater audit
  classify the descriptor as a manual snapshot. **No CN mirror** yet (plain upstream url).

## Consumer test

`tests/members/rknn/` (`rknn-tests`, registered in root `mcpp.toml`): on Linux aarch64 it
includes all RKNN headers plus `Float16.h`, asserts `RKNN_QUERY_SDK_VERSION == 5` and
`sizeof(rknpu2::float16) == 2`, and calls `rknn_init(&ctx, nullptr, 0, 0, nullptr)` expecting a
non-zero error code (no model supplied); other targets build a no-op `main`.

## Verification

- Local: `mcpp 2026.12.27.1 xpkg parse pkgs/compat/rknn.lua` -> `parse OK`; descriptor lints
  (syntax, mirror url, package name, reserved namespace, mwrap identity, xpm form, platform
  parity, compat layout) pass; `tools/ci/autoupdate/ci.py audit` with the pinned updater
  classifies `compat:rknn` as an immutable commit snapshot.
- `bash tools/ci/run_members.sh rknn` on x86_64 Linux -> `test result ok. 1 passed; 0 failed`
  (the gated no-op path; the aarch64 branch is not built by this host).
- Install hook exercised through `mcpp fetch` in a temporary project with the local index:
  `compat.rknn@2.5.0` downloaded (sha256 checked), `install()` created `rknn/` with `LICENSE`,
  `include/`, `Linux/aarch64/`, the symlinks, and both libraries show `DT_RPATH=$ORIGIN`.
- Cross-compilation (not execution): `aarch64-linux-gnu-g++ -std=c++23
  tests/members/rknn/tests/rknn_test.cpp -I /home/tz/下载/rknnrt/include -L
  /home/tz/下载/rknnrt/aarch64 -lrknnrt` (or the earlier 2.3.2 copy) succeeds and the binary
  NEEDs `librknnrt.so`.
- Not verified: running the aarch64 binary and calling `rknn_init` requires Linux aarch64, and
  real inference requires a Rockchip NPU board/driver. The workspace CI has no Linux aarch64 leg,
  so the aarch64 member path is unexecuted there; add an `ubuntu-24.04-arm` workspace leg or
  test on a board before claiming runtime support.

## Cautions

- The upstream v2.5.0 `LICENSE` is the full RKNN SDK License (limited, non-exclusive licence to
  use, reproduce, modify and create derivative works and to redistribute your modifications or
  derivative works solely for Rockchip-compatible products; redistribution of the unmodified
  binary is not stated explicitly). Confirm terms with maintainers before mirroring.
- `librknnrt.so` is compiled against libstdc++ (GCC/libstdc++ ABI), while mcpp's Linux aarch64
  default toolchain is LLVM/libc++; the symlink closure puts `libstdc++.so.6` on the library's
  RPATH, which should satisfy a libc++ consumer for the C API, but this has not been run on an
  aarch64 host.
- No CPU fallback: without `/dev/rknpu` (or the board's NPU driver) `rknn_init` fails.
