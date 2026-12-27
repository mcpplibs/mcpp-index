# Add compat.rknn 2.3.2 (Rockchip RKNN runtime, Linux aarch64)

## Source and packaging

- Upstream: `airockchip/rknn-toolkit2` tag `v2.3.2`. The C runtime lives at
  `rknpu2/runtime/Linux/librknn_api/` (headers `rknn_api.h`, `rknn_custom_op.h`,
  `rknn_matmul_api.h` and `aarch64/librknnrt.so`). The source tree of that tag is ~2.2 GB
  unpacked (examples, Python packages, docs); the runtime itself is ~8 MB and upstream publishes
  no standalone runtime release asset.
- The local `rknpu2/` folder supplied from `/home/tz/car_fighter/3rdparty/rknpu2` matches the
  `v2.3.2` runtime files byte-for-byte (plus `Float16.h` from
  `rknpu2/examples/3rdparty/fp16/Float16.h`). `librknnrt.so` reports
  `librknnrt version: 2.3.2 (429f97ae6b@2025-04-09)`.
- A runtime-only public repository was created at `https://github.com/tz12323/rknpu2`, tag
  `v2.3.2`, holding only:
  - `include/{rknn_api.h,rknn_custom_op.h,rknn_matmul_api.h,Float16.h}`
  - `Linux/aarch64/librknnrt.so`
  - `LICENSE` (the upstream v2.3.2 file; required as the licence notice)
- Download URL (immutable commit archive of the pushed commit
  `4bf13255ebb2db4d0342f07a53f383ae506622ac`):
  `https://github.com/tz12323/rknpu2/archive/4bf13255ebb2db4d0342f07a53f383ae506622ac.tar.gz`,
  sha256 `c7af64af8d2894528d9564194ee0f78bb5843a15e0a9e57d148ee9e78534a02d`
  (downloaded twice with identical digest; top-level directory
  `rknpu2-4bf13255ebb2db4d0342f07a53f383ae506622ac/`).
- The tag archive `https://github.com/tz12323/rknpu2/archive/refs/tags/v2.3.2.tar.gz`
  (sha256 `8417755ae74bccf84b51752bb07ca4a7515f4e397da2a77037f9746bae88b038`) is the
  same content; the descriptor uses the full commit archive because the updater scan audit
  (`tools/ci/autoupdate/ci.py`) accepts full 40/64-char commit archive URLs as manual snapshots
  when no `extensions.autoupdate` is declared. The first PR run failed with
  `missing autoupdate: compat:rknn` on the tag URL.

## Descriptor (`pkgs/compat/rknn.lua`)

- **Shape**: prebuilt SDK compat package, C API (`#include <rknn_api.h>`), like `compat.pdfium`
  and `compat.onnxruntime` minus the upstream release pipeline.
- **Platform**: Linux aarch64 only (`platform_versions_diverge = true`). `xpm` has no
  per-architecture entry, so the anchor TU rejects non-aarch64 and non-glibc targets with
  `#error`, and `linux.requires = { "mcpp:c-abi=glibc" }`. The consumer member declares the
  dependency only under `[target.'cfg(all(linux, arch = "aarch64"))'.dependencies.compat]`.
- **Install layout**: the archive's top-level directory (`rknpu2-<version>` for tags,
  `rknpu2-<commit>` for commit archives) is discovered with `fs.list` and moved to a fixed
  `rknn/` directory in the package prefix, so the descriptor paths (`rknn/include`,
  `rknn/LICENSE`, `rknn/Linux/aarch64`) do not depend on the archive's name.
- **Linux runtime**: `librknnrt.so` has SONAME `librknnrt.so`, no RUNPATH, NEEDED
  `libstdc++.so.6`, `libgcc_s.so.1`, `libpthread.so.0`, `libdl.so.2`, `libm.so.6`, `libc.so.6`
  (symbol versions need only `GLIBC_2.17`, `GLIBCXX_3.4.22`). `install()` calls
  `elfpatch.skip()`, moves the archive's `rknpu2-2.3.2` directory into the prefix, links
  `libstdc++.so.6`/`libgcc_s.so.1` from `xim:gcc-runtime@15.1.0` and the compatibility stubs
  `libdl.so.2`/`librt.so.1`/`libpthread.so.0` from `xim:glibc@2.44.3` beside `librknnrt.so`,
  and sets `DT_RPATH=$ORIGIN` with `patchelf --force-rpath` so one directory resolves the
  closure (the same pattern as `compat.openvino`'s Linux block). `libraries = { "rknnrt" }`,
  link and runtime search dirs point at `rknpu2-2.3.2/Linux/aarch64`.
- **Licence**: upstream `v2.3.2` `LICENSE` is Rockchip's Copyright Statement (not SPDX), while
  the v2.3.2 packaged headers carry Rockchip's older proprietary notice; `licenses` states
  `LicenseRef-Rockchip-RKNN-License` and `license_files = { "*/LICENSE" }` deploys the file.
  Redistribution/repackaging was requested by the repository owner; maintainers should confirm
  the licence before mirroring.
- **No autoupdate** (the repackaged runtime archive is versioned by hand in `tz12323/rknpu2`
  and a new version needs a new archive + hash); the full commit archive URL makes the updater
  audit classify the descriptor as a manual snapshot. **No CN mirror** yet (plain upstream url).

## Consumer test

`tests/members/rknn/` (`rknn-tests`, registered in root `mcpp.toml`): on Linux aarch64 it
includes all RKNN headers plus `Float16.h`, asserts `RKNN_QUERY_SDK_VERSION == 5` and
`sizeof(rknpu2::float16) == 2`, and calls `rknn_init(&ctx, nullptr, 0, 0, nullptr)` expecting a
non-zero error code (no model supplied); other targets build a no-op `main`.

## Verification

- Local: `mcpp 2026.12.27.1 xpkg parse pkgs/compat/rknn.lua` -> `parse OK`; descriptor lints
  (syntax, mirror url, package name, reserved namespace, mwrap identity, xpm form, platform
  parity, compat layout) pass.
- `bash tools/ci/run_members.sh rknn` on x86_64 Linux -> `test result ok. 1 passed; 0 failed`
  (the gated no-op path; the aarch64 branch is not built by this host).
- Install hook exercised through `mcpp fetch` in a temporary project with the local index:
  `compat.rknn@2.3.2` downloaded (sha256 checked), `install()` created `rknn/` with `LICENSE`,
  `include/`, `Linux/aarch64/`, the symlinks, and `librknnrt.so` shows `DT_RPATH=$ORIGIN`.
- Cross-compilation (not execution): `aarch64-linux-gnu-g++ -std=c++23
  tests/members/rknn/tests/rknn_test.cpp -I rknpu2/include -L rknpu2/Linux/aarch64 -lrknnrt`
  succeeds and the binary NEEDs `librknnrt.so`.
- Not verified: running the aarch64 binary and calling `rknn_init` requires Linux aarch64, and
  real inference requires a Rockchip NPU board/driver. The workspace CI has no Linux aarch64 leg,
  so the aarch64 member path is unexecuted there; add an `ubuntu-24.04-arm` workspace leg or
  test on a board before claiming runtime support.

## Cautions

- The v2.3.2 headers carry Rockchip's "confidential / no part may be … copied … without express
  written permission" notice; upstream v2.5.0 replaced the header notice and repository LICENSE
  with the RKNN SDK License. A future bump should use v2.5.0 and re-check licence terms.
- `librknnrt.so` is compiled against libstdc++ (GCC/libstdc++ ABI), while mcpp's Linux aarch64
  default toolchain is LLVM/libc++; the symlink closure puts `libstdc++.so.6` on the library's
  RPATH, which should satisfy a libc++ consumer for the C API, but this has not been run on an
  aarch64 host.
- No CPU fallback: without `/dev/rknpu` (or the board's NPU driver) `rknn_init` fails.
