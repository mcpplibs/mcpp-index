# LLVM 基础设施开发（llvm.dev 与 llvm.libclang）

[English](../llvm-dev.md) | **简体中文**

`llvm.dev@23.1.3` 和 `llvm.libclang@23.1.3` 是 xim 开发套件
`xim:llvm-dev@23.1.3` 的薄 mcpp 绑定：把 LLVM/Clang 的头文件、共享库、CMake
包和 kit 工具暴露成普通 mcpp 依赖。本索引不复制任何 LLVM 二进制。

| 包 | 用途 | 内容 |
|---|---|---|
| `llvm.dev` | LLVM IR、Pass、JIT、后端、TableGen 等 `libLLVM` API 开发 | `include/llvm`、`include/llvm-c`、`libLLVM.so*`（Linux）/`libLLVM*.dylib`（macOS）、`LLVMConfig.cmake`、`llvm-config`、`llvm-tblgen`；链接 `-lLLVM` |
| `llvm.libclang` | Clang AST/tooling/frontend、Clang 插件与 Clang C API | `include/clang`、`include/clang-c`、`libclang-cpp.so*`/`libclang.so*`（Linux）或 `libclang-cpp*.dylib`/`libclang.dylib`（macOS）、`ClangConfig.cmake`、`clang`/`clang++`、Clang resource headers；依赖 `llvm.dev`，链接 `-lclang-cpp` |

两个包共享同一个 xim 载荷 `xim:llvm-dev@23.1.3`，并以 `build` 依赖声明，因此
`xim:llvm-dev` 不会进入发布产物的运行时闭包。发运只链接 libLLVM 共享库
（Linux 为 `libLLVM.so.23.1`，macOS 为 `libLLVM.23.1.dylib`）的工具
使用 `xim:libllvm@23.1.3`；本轮没有 `libclang-cpp` 的独立运行时包。

## 平台与 ABI 范围

- Linux glibc x86_64/aarch64 与 macOS arm64（与 `xim:llvm-dev@23.1.3` 的资产一致）。
  macOS 描述符与 Linux 共用版本和锚点（`macosx = { ref = "linux" }`）；生成的清单和
  farm 由执行安装的宿主平台写出。
- LLVM 后端 `X86;AMDGPU;SPIRV`；共享 `libLLVM`/`libclang-cpp`；RTTI on。
- 版本锁定：两个包、`xim:llvm-dev@23.1.3`、`xim:libllvm@23.1.3` 均为 `23.1.3`；
  xim 没有 23.1.6 kit，因此不提供 23.1.6 绑定。
- 各平台的 ABI：

  | 平台 | kit 构建方式 | 生成的 `requires` |
  |---|---|---|
  | Linux x86_64/aarch64 | GCC/libstdc++，RTTI on（实测下限 `glibc >= 2.44`、`gcc-runtime >= 15`） | `["mcpp:c++-abi=libstdc++", "mcpp:c-abi=glibc"]` |
  | macOS arm64 | Apple Clang + Xcode 的 libc++，RTTI on，部署目标 14.0，kit 工具带 rpath `@loader_path/../lib` | `["mcpp:c++-abi=libc++", "mcpp:c-abi=libSystem"]` |

  Linux 上 libc++ 图（包括 `llvm.libcxx`）会在编译前被拒绝：使用 GCC，或 clang 配
  `gcc.libstdcxx`。macOS 使用 `llvm@23.1.3` 工具链（libc++）；libstdc++ 图会被拒绝。
- 两个平台的 farm 相同（`mcpp_generated/llvm_dev/{include,lib,lib/cmake,bin}` 与
  `mcpp_generated/llvm_libclang/...`），由安装钩子通过 libxpkg `fs`/`path` 生成指向
  xim kit 的符号链接，不使用 POSIX shell。
- 不支持用宿主 kit 交叉编译；Windows kit 尚未发布（后续变更再加）；本轮也不含
  MLIR/lld/lldb 开发库。

## mcpp 原生（首选）

```toml
[package]
name    = "my-llvm-tool"
version = "0.1.0"

[toolchain]
linux = "gcc@16.2.0"       # libstdc++；或 llvm@23.1.3 + gcc.libstdcxx
macos = "llvm@23.1.3"      # libc++ / libSystem

[dependencies]
llvm.dev = "23.1.3"         # 只用 LLVM
# llvm.libclang = "23.1.3"  # Clang tooling/插件，自动带入 llvm.dev
```

```cpp
#include <llvm/IR/LLVMContext.h>
#include <llvm/IR/Module.h>
#include <llvm/IRReader/IRReader.h>
#include <llvm/Support/SourceMgr.h>
```

`mcpp build` / `mcpp test` / `mcpp run` 直接使用包 farm 的 include、链接参数和
运行目录，不需要 `LLVM_DIR`、`LD_LIBRARY_PATH`/`DYLD_LIBRARY_PATH` 或手写 `-I`/`-L`。LLVM/Clang 头文件
是传统文本 C++ 头文件，不是模块：用普通 `.cpp` 或在模块 global module fragment
中 `#include`，不要写 `import llvm`/`import clang`。

Clang 插件必须用本包的头部和 `libclang-cpp`、以 kit 的 C++ ABI（mcpp 的
GCC/libstdc++ 工具链或 kit 自己的 `clang`）构建，并用 `llvm.libclang` farm 里的
kit 自己的 `clang`（`mcpp::dep_dir("llvm.libclang")`）加载，因为该 clang 与
`libclang-cpp` 是同一次构建。只用 C API 的项目在链接参数中加 `-lclang`。

## CMake 例外通道

只有强理由才用 CMake：已有工程/依赖以 LLVM CMake targets/modules 为构建契约
（`find_package(LLVM CONFIG)`、`find_package(Clang CONFIG)`、
`add_llvm_pass_plugin`、`add_clang_plugin`、`tablegen(LLVM ...)`），或 CMake-only
的生成/安装逻辑无法用单个 mcpp action 表达。不要只为找 LLVM 头文件/库而用 CMake。

在 `build.mcpp` 中用现有 `mcpp.plugins` 的 `deps-cmake` 能力驱动：

```toml
[build-dependencies.mcpp]
plugins = { version = "0.30.1", features = ["deps-cmake"], host-module = true }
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

    mcpp::deps::cmake::options o;
    o.source      = "cmake";
    o.prefix_path = { llvm_kit.generic_string(), clang_kit.generic_string() };
    o.cache_args  = {
        "-DLLVM_DIR=" + (llvm_kit / "lib/cmake/llvm").generic_string(),
        "-DClang_DIR=" + (clang_kit / "lib/cmake/clang").generic_string(),
    };
    o.libraries   = { "llvm_cmake_probe" };
    return mcpp::deps::cmake::use(o) ? 0 : 1;
}
```

`LLVM_DIR`/`Clang_DIR` 只指向包 farm，CMake 不会回退到宿主 LLVM。`deps-cmake`
0.30.1 会把子项目固定在 mcpp 解析出的 C++ 工具链上：在 Linux GCC 行指定 GCC 载荷并
传入 mcpp 的 sysroot/binutils 参数，在 clang+`gcc.libstdcxx` 下传入依赖图的
libstdc++ 头文件与运行时。该例外通道在 Linux 上已用 GCC/libstdc++ 工具链验证；原生构建也可使用
`llvm@23.1.3` 配 `gcc.libstdcxx`。macOS 上该成员用 `llvm@23.1.3`（libc++）运行同一通道。见 `mcpp-community/mcpp-plugins#79`。

## 面向 agent 的契约

每个包生成自己的 `docs/skill.md`（`agent_skill_doc`）：

```bash
mcpp info llvm.dev --agent-skill-doc
mcpp info llvm.libclang --agent-skill-doc
```

`llvm.dev` 用于 LLVM API；`llvm.libclang` 用于 Clang API/插件；
`xim:llvm@23.1.3` 是编译器工具链；`xim:llvm-tools@23.1.3` 是
clangd/clang-tidy/clang-format；`xim:libllvm@23.1.3` 是 `libLLVM` 运行时；
`llvm.libcxx@23.1.3` 只用于 libc++/libc++abi 源码层；clang 需要 libstdc++ 时加
`gcc.libstdcxx`。

## 验证

- `tests/examples/llvm-dev/`：原生 LLVM IR 解析/校验工具。
- `tests/examples/llvm-libclang/`：原生 Clang tooling AST 测试，以及用 kit 自己的
  clang 加载 mcpp 构建的 Clang 插件（Linux 为 `.so`，macOS 为 `.dylib`）。
- `tests/examples/llvm-libclang-cmake/`：通过 `deps-cmake` 插件的 CMake 例外通道。
- CMake 子项目断言 `LLVM_PACKAGE_VERSION`、导出 targets 和内置 targets；原生成员断言
  kit 版本与运行加载。Linux CI 覆盖 x86_64，macOS leg 覆盖 arm64；Linux aarch64 依赖 xim kit 契约测试与可用的原生
  主机（mcpp-index CI 没有 Linux aarch64 leg）。
