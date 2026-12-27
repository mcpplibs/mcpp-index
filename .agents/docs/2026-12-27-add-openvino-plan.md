# Add compat.openvino 2026.5.1 (OpenVINO official runtime SDK)

## Source and shape

Upstream is [openvinotoolkit/openvino](https://github.com/openvinotoolkit/openvino), tag `2026.5.1`
(commit `ab249a03430353404a8946c3dca889f7a469d78f`; the toolkit's `runtime/version.txt` records
`2026.5.1-23908-ab249a03430-releases/2026/5/1`).

- **Shape: prebuilt official SDK compat package** (`pkgs/compat/openvino.lua`), the same treatment as
  `compat.onnxruntime` and `compat.paddle-inference`. OpenVINO's build is a CMake project (3.26+) that resolves
  dozens of third-party dependencies through FetchContent and generates headers, export maps and version files
  during configure; it cannot be transcribed into the inline descriptor's source globs. Upstream publishes no
  standalone source release apart from the GitHub tag archive, and no mcpp wrapper repository exists.
- The package wraps Intel's official prebuilt toolkit archives, which are built from that exact tag commit:
  `https://storage.openvinotoolkit.org/repositories/openvino/packages/2026.5.1/`. Each archive carries headers
  (`runtime/include`), the C/C++ runtime, the CPU plugin, frontends (IR, ONNX, Paddle, PyTorch, TensorFlow,
  TensorFlow Lite, GGUF), bundled oneTBB, and the licensing notices (`docs/licensing/`).
- Versions are stated bare (`2026.5.1`). The archive filename embeds the build number and commit hash
  (`2026.5.1.23908.ab249a03430`), so there is no per-version URL template: `extensions.autoupdate` is not declared
  and a new release updates this descriptor (same reasoning as `compat.onnxruntime`).

## Platform artifacts and SHA-256 (identical to the upstream `.sha256` files)

| Platform | Archive | SHA-256 | Status |
|---|---|---|---|
| Linux x86_64 | `linux/openvino_toolkit_ubuntu22_2026.5.1.23908.ab249a03430_x86_64.tgz` | `df010f3d9f592166884921520bc1474400cd921f0a267a3c9e00e4165c52b6cb` | wired |
| Windows x86_64 | `windows/openvino_toolkit_windows_2026.5.1.23908.ab249a03430_x86_64.zip` | `4a54ac06632cf29b26a9803c287e3a390975c1e6475a3eac94d5ab4e5f3bb6c7` | wired |
| macOS arm64 | `macos/openvino_toolkit_macos_12_6_2026.5.1.23908.ab249a03430_arm64.tgz` | `086451d1944be0b6be07ea3c38569ea90cf57f8b4deaa4ac43ae3c85ca09fda3` | withheld |

The archive hosts publish an Ubuntu 22 aarch64 Linux build too, but the `xpm` entry states one archive per system
and cannot name a per-architecture URL; the Linux artifact is therefore x86_64 only and the anchor TU rejects other
architectures at compile time. macOS x86_64 is not published upstream for this release.

**Why macOS is withheld (PR #1212 run 52096079146).**  The first CI run failed on the macOS leg before `install()`
ran: `download failed: certificate verification failed: The certificate is not correctly signed by the trusted
CA`. On macOS `mcpplibs.tinyhttps` reads `/etc/ssl/cert.pem`, which does not carry Sectigo Public Server
Authentication Root R46 — the root of `storage.openvinotoolkit.org` (certificate issued 2026-11-29, chain
`Sectigo Public Server Authentication CA OV R36` → `Sectigo Public Server Authentication Root R46`). Linux
(`ca-certificates.crt`) and Windows (system ROOT store) both verify it. The package therefore lands with
`platform_versions_diverge = true` for Linux x86_64 and Windows x86_64 only; macOS can be re-added unchanged once
a CN mirror (gitcode, trusted chain) exists or the macOS trust store/loader carries the root. The test member
depends on `compat.openvino` only for `cfg(linux)` / `cfg(windows)` and builds a no-op `main` on macOS.

## Descriptor decisions

- **Licence.** The binaries are Intel's OpenVINO Distribution License (`docs/licensing/EULA.txt`, redistributables
  listed in `redist.txt`); headers are Apache-2.0. `licenses` states both
  (`Apache-2.0`, `LicenseRef-Intel-OpenVINO-Distribution-License`), and `license_files = { "*/docs/licensing/*" }`
  deploys the EULA, Apache licence, `readme.txt`, `redist.txt` and the third-party notices with the package.
- **Include root** is `*/runtime/include` (`<openvino/openvino.hpp>`, `<openvino/c/openvino.h>`).
- **Linux runtime.** `libopenvino.so.2651` needs `libtbb.so.12` (bundled under `runtime/3rdparty/tbb/lib`) and the
  CPU plugin (`libopenvino_intel_cpu_plugin.so`, no `.so.N` suffix) is loaded by the core at run time from
  `runtime/lib/intel64`. `install()` consolidates the bundled oneTBB libraries into `runtime/lib/intel64`
  (`cp -a`, as `compat.paddle-inference` does), calls `elfpatch.skip()` so the host's automatic ELF pass does not
  stamp the glibc ABI directory onto every library's `DT_RUNPATH`, and sets `DT_RPATH=$ORIGIN` (`patchelf
  --force-rpath`) on every ELF library there. A `DT_RUNPATH` would neither be inherited nor let the libraries see
  the executable's search path (which is where the toolchain's `libstdc++`/`libgcc_s` come from), so `DT_RPATH` is
  deliberate — the same choice mcpp makes for its own executables. With that, one directory
  (`runtime/lib/intel64`) resolves the whole closure and the `dlopen_surface` check is clean (14/14 members, no
  findings). The linux block declares `requires = { "mcpp:c++-abi=libstdc++" }` (C++ API exposes `std::` types;
  official build is gcc/libstdc++) and the test member pins `gcc@16.1.0` on Linux, so the LLVM CI leg builds it
  with gcc. `deps = { "xim:gcc-runtime@15.1.0", "xim:glibc@2.44.3", "xim:patchelf@0.19.3" }` provides the declared
  runtime and the ELF editor; the anchor rejects musl.
- **macOS runtime (withheld, see above).** Dylibs use `@rpath/libopenvino.2651.dylib` and
  `@rpath/libtbb.12.dylib`; link dirs were `runtime/lib/arm64/Release` and `runtime/3rdparty/tbb/lib`, with
  `-Wl,-rpath,@loader_path` so `mcpp pack` can place the dylibs beside a relocated executable. Kept here for the
  re-add.
- **Windows runtime.** `openvino.lib` (Release) imports `openvino.dll` (which imports `tbb12.dll` and the MSVC
  runtime); import libs are under `runtime/lib/intel64/Release` and `runtime/3rdparty/tbb/lib`, DLLs under
  `runtime/bin/intel64/Release` and `runtime/3rdparty/tbb/bin`. The anchor rejects non-MSVC-ABI toolchains.
  `install()` patches one header for Clang + C++23: `openvino/core/except.hpp` returns `arg` from a lambda whose
  return type is `decltype(arg)&`; under P2266 (simpler implicit move) an rvalue-reference parameter returned as
  an id-expression is an xvalue, which Clang rejects for the prvalue `const char*` arguments of `OPENVINO_THROW`
  (CI Windows error: `non-const lvalue reference to type 'const char *' cannot bind to a temporary`). The branch
  is only compiled when `std::filesystem::path::string_type` is `wstring`, i.e. on Windows. The patch changes that
  single line to `return static_cast<decltype(arg)&>(arg);`; the Lua hook fails install if the expected line is
  not found exactly once.
- **Plugins and frontends are named in `runtime.libraries` (Linux).** OpenVINO loads them by name from the
  directory `libopenvino.so` is in. `mcpp pack` carries only the `DT_NEEDED` closure and `runtime.deploy`, which
  places below `bin/`, so a packed program had no CPU device (`CPU device not available`, measured with mcpp
  2026.12.22.1). Naming the CPU, AUTO, AUTO_BATCH and HETERO plugins and the frontends puts them in `lib/`; the
  packed program then runs with the SDK install hidden. `install()` adds `libopenvino_ir_frontend.so`, the one
  frontend without a name to link against. No binary is edited. Windows packing was not measured.
- **The C API** is the separate library `openvino_c`, linked on both platforms.
- **Features: none.** The archive is prebuilt; optional frontends/plugins are shared objects already in the
  package (CPU executes on any x86_64/arm64 host; GPU and NPU plugins need host OpenCL / Level Zero drivers that
  the package does not and should not vendor). There is no source component to gate.
- **CN mirror: none yet.** No write access to gitcode `mcpp-res`; `url` is a plain upstream string per
  `docs/cn-mirror.md`. A maintainer can later add `{ GLOBAL, CN }` with `revision = 1` once the same archive is
  mirrored byte-for-byte.
- **Install hook** moves the archive's top-level `openvino_toolkit_<platform>_<version>.<build>.<commit>_<arch>`
  directory into the package prefix unchanged, then applies the Linux one-directory `$ORIGIN` layout described
  above. The archive top-level directory names are hard-coded in `install()` (as in `compat.onnxruntime`), so a
  version bump updates them together with the URLs.

## Consumer test

`tests/members/openvino/` (`openvino-tests`, registered in the root `mcpp.toml`): asserts
`ov::get_openvino_version().buildNumber` starts with `2026.5.1-`, that `ov::Core::get_available_devices()` contains
`CPU`, and compiles/infers a two-element `Add(Parameter, Constant)` model on the CPU plugin, checking exact
outputs `2.5, 4.5`. It also asks the C API for the version (`openvino_c`), saves the model as IR and reads it back
(IR frontend), and catches an `ov::Exception` by its type. The dependency is stated for x86_64 only.

## Verification

- `mcpp xpkg parse pkgs/compat/openvino.lua` -> `parse OK` (mcpp 2026.12.27.1, CI pin).
- Descriptor lints (syntax, mirror url, package name, reserved namespace, mwrap identity, xpm form, platform
  version parity, compat layout): pass.
- Local workspace member test (`bash tools/ci/run_members.sh openvino` with mcpp 2026.12.27.1, fresh install
  after clearing the package payload): `test result ok. 1 passed; 0 failed`, output
  `OpenVINO: OpenVINO Runtime (2026.5.1-23908-ab249a03430-releases/2026/5/1)` / `result: 2.500000 4.500000`, no
  runtime-closure or `dlopen_surface` warnings.
- Manual smoke build of the Linux x86_64 archive on the host (not a substitute for the mcpp run): compiles and
  runs the same inference, output `2.500000 4.500000`.
- Windows was not run locally; its archive was downloaded and its layout, hash and DLL imports inspected. Native
  CI must cover it. The Windows header patch's pattern was reproduced against the same C++23 lambda shape with
  clang++ 23 and g++ 16 on Linux (the unpatched line fails, the patched line compiles and returns an lvalue).
  The OpenVINO headers were also syntax-checked with clang++ 23 on Linux.
- PR #1212 CI after the fix (run 52097455169, commit `ee24448`): `lint`, `every-listed-version`,
  `mirror-cn-reachable`, `workspace (linux default 0/1)`, `workspace (linux llvm 0/1)` and
  `workspace (windows default 0/1)` all pass. The macOS job was cancelled after 15 minutes with no runner
  assigned (`runner_name` empty, no steps), an infrastructure cancellation before any project step ran; the
  macOS member is now the no-op `main` so it has no package download.
- macOS is withheld for now (see above); its archive was hash- and layout-verified only.

## Cautions

- **Do not link `compat.openvino` and `compat.paddle-inference` in one process**: Paddle Inference's SDK bundles
  its own older `libopenvino.so`/`libopenvino_paddle_frontend.so` and `libtbb`, so both packages in one process
  would put two copies of the same runtime in one link map. Consumers needing Paddle models through OpenVINO
  should prefer this package's own `libopenvino_paddle_frontend`.
- **GPU/NPU plugins**: `libopenvino_intel_gpu_plugin.so` needs `libOpenCL.so.1` and the NPU plugin needs
  `libze_loader.so.1` from host drivers/other packages; only the CPU device is verified here.
- **Unsupported targets**: Linux aarch64 (official archive exists, not wired), Linux musl, macOS (withheld),
  and Windows arm64 are not supplied; the anchor rejects them.
