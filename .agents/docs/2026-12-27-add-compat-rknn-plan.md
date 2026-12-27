# Add compat.rknn 2.5.0 and 2.3.2 (Rockchip RKNN runtime, Linux aarch64)

## Source and packaging

Both versions are retained and selectable by consumers (`compat.rknn = "2.5.0"` or `"2.3.2"`).

| Version | Upstream tag | Runtime-repo commit | Runtime-repo tag | Archive sha256 | Aarch64 libraries |
|---|---|---|---|---|---|
| `2.5.0` | `airockchip/rknn-toolkit2` `v2.5.0` | `9db9227b4b15865afa0090dd26f7dcd9bdd38bb1` | `v2.5.0` | `7d9a250abca4368ebf3f87c7d797ac087c3592caa5da5d87b9e77d1ecbd17bb0` | `librknnrt.so`, `librknnmrt.so` |
| `2.3.2` | `airockchip/rknn-toolkit2` `v2.3.2` | `4bf13255ebb2db4d0342f07a53f383ae506622ac` | `v2.3.2` | `c7af64af8d2894528d9564194ee0f78bb5843a15e0a9e57d148ee9e78534a02d` | `librknnrt.so` |

- Upstream `airockchip/rknn-toolkit2` publishes no standalone runtime release: at these tags its
  working tree is ~2.2 GB unpacked (examples, Python packages, docs) while the C runtime lives at
  `rknpu2/runtime/Linux/librknn_api/` (headers `rknn_api.h`, `rknn_custom_op.h`,
  `rknn_matmul_api.h`; Linux aarch64 shared libraries). Upstream publishes no runtime release
  asset.
- The files are byte-identical to the upstream runtime subtree at each tag, plus the unchanged
  `Float16.h` from `rknpu2/examples/3rdparty/fp16/Float16.h` (sha256 `b394d317…`), and each
  tag's upstream `LICENSE`:
  - `2.5.0` was checked against the downloaded `/home/tz/下载/rknnrt` (`librknnrt.so` reports
    `librknnrt version: 2.5.0 (74ea630ce8@2026-09-30T09:41:17)`; sha256 `rknn_api.h`
    `2d4160cd…`, `rknn_custom_op.h` `af5983da…`, `rknn_matmul_api.h` `aaadd9a7…`,
    `aarch64/librknnrt.so` `4b6cc575…`, `aarch64/librknnmrt.so` `6283d5b9…`). The
    armhf / armhf-uclibc libraries in that download are not packaged (Linux aarch64 only).
  - `2.3.2` was checked against the original `/home/tz/car_fighter/3rdparty/rknpu2` folder
    (`librknnrt.so` reports `2.3.2 (429f97ae6b@2025-04-09)`; `rknn_api.h` `c48e11a6…`,
    `rknn_custom_op.h` `af5983da…`, `rknn_matmul_api.h` `aaadd9a7…`,
    `aarch64/librknnrt.so` `d31fc19c…`).
- Runtime-only public repository: `https://github.com/tz12323/rknpu2` has tags `v2.3.2` and
  `v2.5.0`; each holds `include/{rknn_api.h,rknn_custom_op.h,rknn_matmul_api.h,Float16.h}`,
  `Linux/aarch64/...` and that tag's `LICENSE` (v2.3.2: Copyright Statement with the old
  proprietary header notice; v2.5.0: RKNN SDK License with ordinary header copyright).
- Download URLs are immutable full-commit archives:
  `https://github.com/tz12323/rknpu2/archive/<commit>.tar.gz` (downloaded twice with identical
  digests, top-level directories `rknpu2-<commit>/`). The full commit URL lets the updater scan
  audit (`tools/ci/autoupdate/ci.py`) classify the descriptor as a manual snapshot without
  `extensions.autoupdate`; an earlier PR commit with the tag URL failed `scan` with
  `missing autoupdate: compat:rknn`.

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
- **Licence**: neither version's `LICENSE` is an SPDX licence (v2.5.0: RKNN SDK License;
  v2.3.2: Copyright Statement); `licenses = { "LicenseRef-Rockchip-RKNN-License" }` and
  `license_files = { "rknn/LICENSE" }` deploy each archive's file. Redistribution/repackaging
  was requested by the repository owner; maintainers should confirm the licence before
  mirroring.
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
  `include/`, `Linux/aarch64/`, the symlinks, and both libraries show `DT_RPATH=$ORIGIN`;
  the `2.3.2` entry is verified the same way and by the CI `every-listed-version` job, which
  installs every listed version.
- Cross-compilation (not execution): `aarch64-linux-gnu-g++ -std=c++23
  tests/members/rknn/tests/rknn_test.cpp -I /home/tz/下载/rknnrt/include -L
  /home/tz/下载/rknnrt/aarch64 -lrknnrt` (or the earlier 2.3.2 copy) succeeds and the binary
  NEEDs `librknnrt.so`.
- Not verified: running the aarch64 binary and calling `rknn_init` requires Linux aarch64, and
  real inference requires a Rockchip NPU board/driver. The workspace CI has no Linux aarch64 leg,
  so the aarch64 member path is unexecuted there; add an `ubuntu-24.04-arm` workspace leg or
  test on a board before claiming runtime support.

## Cautions

- v2.3.2 headers carry Rockchip's "confidential / no part may be … copied … without express
  written permission" notice; v2.5.0 headers carry the ordinary copyright notice and its
  repository LICENSE is the full RKNN SDK License (limited, non-exclusive licence to use,
  reproduce, modify and create derivative works and to redistribute your modifications or
  derivative works solely for Rockchip-compatible products; redistribution of the unmodified
  binary is not stated explicitly). Confirm terms with maintainers before mirroring.
- `librknnrt.so` is compiled against libstdc++ (GCC/libstdc++ ABI), while mcpp's Linux aarch64
  default toolchain is LLVM/libc++; the symlink closure puts `libstdc++.so.6` on the library's
  RPATH, which should satisfy a libc++ consumer for the C API, but this has not been run on an
  aarch64 host.
- No CPU fallback: without `/dev/rknpu` (or the board's NPU driver) `rknn_init` fails.
