# Add `llvm.dev` and `llvm.libclang` LLVM infrastructure development packages

Date: 2026-12-16
Scope: `pkgs/l/llvm.dev.lua`, `pkgs/l/llvm.libclang.lua`,
`docs/llvm-dev.md`, `docs/zh/llvm-dev.md`, the three workspace members
`tests/examples/llvm-dev/`, `tests/examples/llvm-libclang/`,
`tests/examples/llvm-libclang-cmake/`, and their `mcpp.toml` workspace entries.

## Binding shape

Both descriptors are Form A (`spec = "1"` for the existing mcpp package
convention, `mcpp = "mcpp.toml"`) and bind the existing xim development kit
`xim:llvm-dev@23.1.3` as a build-only dependency:

- `llvm.dev@23.1.3` — `include/llvm`, `include/llvm-c`, `libLLVM.so*`,
  `LLVMConfig.cmake`, `llvm-config`, `llvm-tblgen`; links `-lLLVM`.
- `llvm.libclang@23.1.3` — `include/clang`, `include/clang-c`,
  `libclang-cpp.so*`, `libclang.so*`, `ClangConfig.cmake`, `clang`/`clang++`,
  Clang resource headers; depends on `llvm.dev@23.1.3`, links `-lclang-cpp`.

Each `install()` links the kit's development files into a symlink farm under
`mcpp_generated/llvm_dev` or `mcpp_generated/llvm_libclang`, writes a generated
`mcpp.toml` and `docs/skill.md` (`agent_skill_doc`), and asserts the exact
contract files in the kit. No LLVM/Clang binary is copied into this index.
Both generated manifests declare
`requires = ["mcpp:c++-abi=libstdc++", "mcpp:c-abi=glibc"]`, so a libc++ graph
such as `llvm.libcxx` is refused before compilation. Platform scope is Linux
x86_64/aarch64, matching the xim payload.

Anchor asset (LICENSE.TXT at `llvmorg-23.1.3`, sha256
`8d85c1057d742e597985c7d4e6320b015a9139385cff4cbae06ffc0ebe89afee`):

- GLOBAL: `https://raw.githubusercontent.com/llvm/llvm-project/llvmorg-23.1.3/LICENSE.TXT`
- CN: `https://gitcode.com/mcpp-res/llvm-dev/releases/download/23.1.3/llvm-dev-23.1.3.txt`
  (GitCode release asset, read back byte-identical)

## Acceptance members

- `llvm-dev`: native LLVM tool parsing and verifying a `square` IR module;
  checks `LLVM_VERSION_MAJOR/MINOR == 23.1`, `LLVMContext`/`Module` and the
  verifier. `DT_NEEDED`: `libLLVM.so.23.1`, no `libclang-cpp.so.23.1`.
- `llvm-libclang`: native Clang tooling AST test (`buildASTFromCode`,
  `FunctionDecl` lookup, `CLANG_VERSION_MAJOR/MINOR == 23.1`, transitive
  `llvm.dev`), then loads the mcpp-built Clang plugin into the kit's own
  `clang` with `-Xclang -load` and `-Werror=unknown-pragmas` on a source using
  `#pragma llvm_dev_check`. The test locates the kit clang beside the loaded
  `libclang-cpp` (`dladdr`) and the plugin beside its executable; it runs under
  `mcpp test` on Linux.
- `llvm-libclang-cmake`: CMake exception lane through `mcpp.plugins` 0.29.0
  `deps-cmake`; `find_package(LLVM 23.1 CONFIG REQUIRED)` and
  `find_package(Clang CONFIG REQUIRED)` from the two farms, exported `LLVM`
  and `clang-cpp` targets, `LLVM_PACKAGE_VERSION` 23.1.3 and targets
  `X86;AMDGPU;SPIRV`, installed static library linked and run by a native
  mcpp test.

## Findings recorded during implementation

- **Check actions under `mcpp test`**: `mcpp test` invokes ninja with an
  explicit test goal (`mcpp-requested-goals`), so a non-blocking
  `role = check` action in `build.mcpp` is not in that goal set. The plugin
  load check therefore lives in `clang_api.cpp`; `build.mcpp` was removed from
  the member. Both plugin loading and ABI host compatibility are verified by
  the test run.
- **`deps-cmake` GCC toolset**: `mcpp.plugins.toolset` resolves the Linux GCC
  row as `detected` (the GCC payload needs mcpp's `--sysroot` and `-B`
  binutils flags). On a host whose `c++` is clang/libc++ this compiles the
  CMake subproject with the wrong C++ ABI. The member passes the mcpp-resolved
  tools (`mcpp::tool("cc"/"cxx"/"ar")`), `mcpp::ninja_program()`,
  `mcpp::toolchain_sysroot()` and `mcpp::toolchain_binutils_dir()` through
  `cache_args`; the generated cache then uses the xim GCC 16.2.0 driver and
  mcpp's Ninja. Still the existing plugin, no private runner.
- **`deps-cmake` clang over graph libstdc++**: the plugin names clang++ and
  Ninja but does not forward the graph's `-stdlib=libstdc++`/include flags,
  so the CMake subproject builds with clang's default libc++ and fails to link
  against the root libstdc++ ABI. Native `llvm@23.1.3` + `gcc.libstdcxx`
  builds pass. Reported as `mcpp-community/mcpp-plugins#79`.

## Verification (Linux x86_64, isolated homes)

- Descriptor lints: `check_mirror_urls`, `check_package_name`,
  `check_reserved_namespace`, `check_mplugin_layout`, `check_cross_package_refs`,
  `check_platform_version_parity`, `check_duplicate_versions`, `check_xpm_form`,
  `check_capability_providers`, `check_mwrap_repo_identity` pass;
  `mcpp xpkg parse --all-os` parse OK for both descriptors.
- `mcpp test -p llvm-dev`, `mcpp test -p llvm-libclang`,
  `mcpp test -p llvm-libclang-cmake` pass in an isolated `MCPP_HOME` (fresh
  package install from this checkout; tests also pass with the home default
  toolchain set to llvm because the manifests pin `gcc@16.2.0`).
- ABI rejection: a throwaway `llvm@23.1.3` libc++ graph depending on
  `llvm.dev@23.1.3` exits before compiling with
  `requires the c++-abi to be libstdc++`.
- Native `llvm@23.1.3` + `gcc.libstdcxx` probe builds and runs; no libc++
  `DT_NEEDED`.
- C API probe with `clang-c/Index.h` and `-lclang` links and runs; `DT_NEEDED`
  includes `libclang.so.23.1`.
- `mcpp pack` probe (`--mode vendored --pkg-format dir`) stages `libLLVM.so.23.1`
  with `closure = walked`, `$ORIGIN` RUNPATH, and no `xim:llvm-dev` reference
  in the staged package.
- Generated `mcpp.toml` and `docs/skill.md` under the installed package stores
  contain no local absolute paths, usernames, hostnames, e-mail addresses or
  tokens; `docs/skill.md` files are 80 and 79 lines (under the 300-line limit).
- Privacy scan of all new/changed repository files is clean.

Not run locally: macOS/Windows CI legs (packages and members are Linux-only;
non-Linux members compile a no-op test and build the plugin placeholder as a
static library), Linux aarch64 (no aarch64 runner in mcpp-index CI; the xim
payload contract is tested in xim-pkgindex), and `mcpp info` from a published
index (the local checkout index is not searchable by `mcpp info` before
publication; verify after merge against the published index).
