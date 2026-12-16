# LLVM infrastructure development (llvm.dev and llvm.libclang)

**English** | [简体中文](zh/llvm-dev.md)

`llvm.dev@23.1.3` and `llvm.libclang@23.1.3` are thin mcpp bindings of the xim
development kit `xim:llvm-dev@23.1.3`. They expose LLVM and Clang headers,
shared libraries, CMake packages and kit tools as ordinary mcpp dependencies;
no LLVM binary is copied into this index.

| Package | Use it for | Content |
|---|---|---|
| `llvm.dev` | LLVM IR, passes, JIT, backends, TableGen and other `libLLVM` API work | `include/llvm`, `include/llvm-c`, `libLLVM.so*`, `LLVMConfig.cmake`, `llvm-config`, `llvm-tblgen`; links `-lLLVM` |
| `llvm.libclang` | Clang AST/tooling/frontend, Clang plugins and the Clang C API | `include/clang`, `include/clang-c`, `libclang-cpp.so*`, `libclang.so*`, `ClangConfig.cmake`, `clang`/`clang++`, Clang resource headers; depends on `llvm.dev`, links `-lclang-cpp` |

Both packages come from the one xim payload `xim:llvm-dev@23.1.3` as a build
dependency (`build` side of the xim dependency split), so `xim:llvm-dev` does
not enter a shipped artifact's runtime closure. `xim:libllvm@23.1.3` is the
runtime companion for a tool that ships `libLLVM.so.23.1`; shipping a tool that
links `libclang-cpp` has no separate runtime package in this round.

## Platform and ABI scope

- Linux glibc x86_64 and aarch64 only (the platforms and assets of
  `xim:llvm-dev@23.1.3`).
- LLVM targets `X86;AMDGPU;SPIRV`; shared `libLLVM`/`libclang-cpp`; RTTI on.
- Version lock: `23.1.3` for both packages, `xim:llvm-dev@23.1.3` and
  `xim:libllvm@23.1.3`. There is no 23.1.6 binding because xim publishes no
  23.1.6 `llvm-dev` kit.
- The kit is built with GCC/libstdc++; both packages declare
  `requires = ["mcpp:c++-abi=libstdc++", "mcpp:c-abi=glibc"]` and
  `glibc >= 2.44` / `gcc-runtime >= 15` is the measured floor. A libc++ graph
  (including `llvm.libcxx`) is refused before compilation. Use GCC or clang
  with `gcc.libstdcxx`.
- No cross-compilation against the host kit; no macOS/Windows kits; no
  MLIR/lld/lldb development libraries in this round.

## Native mcpp (preferred)

```toml
[package]
name    = "my-llvm-tool"
version = "0.1.0"

[toolchain]
linux = "gcc@16.2.0"       # libstdc++; or llvm@23.1.3 + gcc.libstdcxx

[dependencies]
llvm.dev = "23.1.3"         # LLVM-only tool
# llvm.libclang = "23.1.3"  # Clang tooling/plugins; brings llvm.dev
```

```cpp
#include <llvm/IR/LLVMContext.h>
#include <llvm/IR/Module.h>
#include <llvm/IRReader/IRReader.h>
#include <llvm/Support/SourceMgr.h>
```

`mcpp build`, `mcpp test` and `mcpp run` use the farm include dirs, link flags
and runtime dirs; no `LLVM_DIR`, `LD_LIBRARY_PATH` or manual `-I`/`-L` flags are
needed. LLVM/Clang headers are classic textual C++ headers, not modules: use
ordinary `.cpp` units or a module global fragment (`module; #include ...`),
never `import llvm` or `import clang`.

A Clang plugin must be built against this package's headers and
`libclang-cpp` with the kit's C++ ABI (mcpp's GCC/libstdc++ toolchain or the
kit's own `clang`) and loaded with the kit's own `clang` from the
`llvm.libclang` farm (`mcpp::dep_dir("llvm.libclang")`), which is the same
build as its `libclang-cpp`. C-API-only projects add `-lclang` to their link
line.

## CMake exception lane

Use CMake only for a strong reason: an existing CMake project or vendored
dependency whose contract is LLVM's CMake targets/modules (`find_package(LLVM
CONFIG)`, `find_package(Clang CONFIG)`, `add_llvm_pass_plugin`,
`add_clang_plugin`, `tablegen(LLVM ...)`), or CMake-only install/generation
logic that cannot be expressed as an mcpp action. Do not use CMake just to find
LLVM headers or libraries.

Drive the CMake subproject from `build.mcpp` with the existing `mcpp.plugins`
feature `deps-cmake`:

```toml
[build-dependencies.mcpp]
plugins = { version = "0.29.0", features = ["deps-cmake"], host-module = true }
```

```cpp
import std;
import mcpp;
import mcpp.deps.cmake;

int main() {
    const std::filesystem::path llvm_kit =
        std::filesystem::path(mcpp::dep_dir("llvm.dev")) / "mcpp_generated/llvm_dev";
    const std::filesystem::path clang_kit =
        std::filesystem::path(mcpp::dep_dir("llvm.libclang")) / "mcpp_generated/llvm_libclang";

    const std::string cc = mcpp::tool("cc");
    const std::string cxx = mcpp::tool("cxx");
    const std::string ar = mcpp::tool("ar");
    const std::string ninja = mcpp::ninja_program();
    std::string toolchain_flags;
    if (const char* sysroot = mcpp::toolchain_sysroot(); sysroot && *sysroot)
        toolchain_flags += "--sysroot=" + std::string(sysroot) + " ";
    if (const char* binutils = mcpp::toolchain_binutils_dir(); binutils && *binutils)
        toolchain_flags += "-B" + std::string(binutils) + " ";

    mcpp::deps::cmake::options o;
    o.source      = "cmake";
    o.prefix_path = { llvm_kit.generic_string(), clang_kit.generic_string() };
    o.cache_args  = {
        "-G", "Ninja",
        "-DCMAKE_MAKE_PROGRAM=" + ninja,
        "-DCMAKE_C_COMPILER=" + cc,
        "-DCMAKE_CXX_COMPILER=" + cxx,
        "-DCMAKE_AR=" + ar,
        "-DCMAKE_C_FLAGS=" + toolchain_flags,
        "-DCMAKE_CXX_FLAGS=" + toolchain_flags,
        "-DLLVM_DIR=" + (llvm_kit / "lib/cmake/llvm").generic_string(),
        "-DClang_DIR=" + (clang_kit / "lib/cmake/clang").generic_string(),
    };
    o.libraries   = { "llvm_cmake_probe" };
    return mcpp::deps::cmake::use(o) ? 0 : 1;
}
```

`LLVM_DIR` and `Clang_DIR` point at the package farms so CMake never falls
back to a host LLVM. The compiler pinning above is needed because
`deps-cmake` 0.29.0 hands the Linux GCC row to CMake's own compiler detection
(the GCC payload needs mcpp's sysroot/binutils flags); passing the resolved
tools and flags through `cache_args` keeps the CMake subproject on the same
GCC payload, libstdc++ ABI and Ninja as the root. The exception lane is
verified with the GCC/libstdc++ toolchain; native builds also work with
`llvm@23.1.3` plus `gcc.libstdcxx`. CMake subprojects under
clang+`gcc.libstdcxx` do not yet receive the graph's stdlib flags from
`deps-cmake`; tracked in `mcpp-community/mcpp-plugins#79`.

## Agent-facing contract

Each package carries its own `docs/skill.md` as `agent_skill_doc`:

```bash
mcpp info llvm.dev --agent-skill-doc
mcpp info llvm.libclang --agent-skill-doc
```

Use `llvm.dev` for LLVM APIs, `llvm.libclang` for Clang APIs/plugins,
`xim:llvm@23.1.3` for the compiler toolchain, `xim:llvm-tools@23.1.3` for
clangd/clang-tidy/clang-format, `xim:libllvm@23.1.3` for the `libLLVM` runtime,
`llvm.libcxx@23.1.3` only for the libc++/libc++abi source layer, and
`gcc.libstdcxx` when clang must use libstdc++ instead of the payload libc++.

## Verification

- `tests/examples/llvm-dev/`: native LLVM IR parse/verify tool.
- `tests/examples/llvm-libclang/`: native Clang tooling AST test and a Clang
  plugin loaded by the kit's own clang.
- `tests/examples/llvm-libclang-cmake/`: CMake exception lane through the
  `deps-cmake` plugin.
- The CMake subproject asserts `LLVM_PACKAGE_VERSION`, exported targets and
  targets built; the native members assert the kit versions and runtime
  loading. Linux CI covers x86_64; aarch64 relies on the xim kit contract tests
  and a native host when available (mcpp-index CI has no Linux aarch64 leg).
