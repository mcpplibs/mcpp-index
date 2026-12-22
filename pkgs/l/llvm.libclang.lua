-- llvm.libclang — the Clang development kit as an mcpp dependency.
--
-- THE SAME KIT, THE CLANG PART. `xim:llvm-dev@23.1.3` is one xim payload
-- carrying both LLVM and Clang development files. `llvm.dev` binds the LLVM
-- core; this package binds the Clang part from the same xim payload and
-- depends on `llvm.dev@23.1.3`, so Clang tooling/plugins get LLVM headers and
-- `libLLVM` transitively. Nothing is downloaded twice and no binary is copied
-- into this index.
--
-- NAMING. Namespace `llvm` is the upstream project (Clang is part of LLVM);
-- `libclang` follows `llvm.libcxx` and the industry `libclang-dev` convention.
-- The package covers Clang's C++ headers/tooling/plugins and `libclang-cpp`,
-- and the Clang C API (`clang-c`, `libclang`) published by the kit. A future
-- split into `llvm.libclang` (C API) + `llvm.libclang-cpp` (C++ API) is
-- possible if C-API-only and C++ users need separate link lines; v1 keeps one
-- Clang development package as the counterpart of the single xim kit.
--
-- ABI, per platform, the same as `llvm.dev` (the generated manifest is
-- written by install() for the host it runs on):
--   Linux x86_64/aarch64  GCC/libstdc++ kit, RTTI on:
--                         `mcpp:c++-abi=libstdc++`, `mcpp:c-abi=glibc`
--   macOS arm64           Apple Clang + Xcode's libc++ kit, RTTI on,
--                         deployment target 14.0:
--                         `mcpp:c++-abi=libc++`, `mcpp:c-abi=libSystem`
-- A graph resolving the other C++ ABI is refused. Clang plugins must be built
-- and loaded with the kit's own clang from this farm, not with a different
-- Clang build.
--
-- Platform scope and runtime: Linux x86_64/aarch64 and macOS arm64
-- development; no Windows kit yet. macOS shares the Linux version and anchor
-- (`macosx = { ref = "linux" }`, `tests/lint/check_xpm_form.lua` rule 2). The
-- package is build-time support; `xim:llvm-dev` is not a shipped runtime
-- dependency. Shipping a tool that links `libclang-cpp` has no separate xim
-- runtime package in this round (only `xim:libllvm@23.1.3` exists, for the
-- libLLVM shared library).
--
-- HOOK. install() uses libxpkg `fs`/`path` only (no POSIX shell: no `ln`,
-- `find`, `io.popen`), and asserts the contract files of its platform.
package = {
    spec        = "1",
    namespace   = "llvm",
    name        = "libclang",
    description = "Clang development kit from xim:llvm-dev@23.1.3 as an mcpp dependency (Clang C++ API/tooling/plugins via libclang-cpp, Clang C API libclang, ClangConfig.cmake, clang tool); Linux x86_64/aarch64 and macOS arm64",
    licenses    = {"Apache-2.0 WITH LLVM-exception"},
    repo        = "https://github.com/llvm/llvm-project",
    type        = "package",

    xpm = {
        linux = {
            deps = { build = { "xim:llvm-dev@23.1.3" } },
            ["23.1.3"] = {
                url = {
                    GLOBAL = "https://raw.githubusercontent.com/llvm/llvm-project/llvmorg-23.1.3/LICENSE.TXT",
                    CN = "https://gitcode.com/mcpp-res/llvm-dev/releases/download/23.1.3/llvm-dev-23.1.3.txt",
                },
                sha256 = "8d85c1057d742e597985c7d4e6320b015a9139385cff4cbae06ffc0ebe89afee",
            },
            ["latest"] = { ref = "23.1.3" },
        },
        -- Same version, anchor and build-only xim kit; xim resolves the macOS
        -- arm64 payload of `xim:llvm-dev@23.1.3` itself.
        macosx = { ref = "linux" },
    },

    mcpp = "mcpp.toml",
}

import("xim.libxpkg.pkginfo")
import("xim.libxpkg.log")
import("xim.libxpkg.fs")

local KIT_VERSION = "23.1.3"

-- The platform this install runs for: the pkginfo answer, else the host's.
local function platform()
    local name = pkginfo.platform and pkginfo.platform() or nil
    if name == nil or name == "" then name = os.host() end
    return name
end

-- What the xim kit must hold for this binding, per platform. The shared
-- library names differ (ELF `.so` versioned by suffix, Mach-O `.dylib`
-- versioned in the middle); headers, CMake package, tools and resource
-- headers do not.
local CONTRACT = {
    linux = {
        files = {
            "include/clang/Basic/Version.h",
            "include/clang-c/Index.h",
            "lib/libclang-cpp.so",
            "lib/libclang-cpp.so.23.1",
            "lib/libclang.so",
            "lib/libclang.so.23.1",
            "lib/libclang.so.23.1.3",
            "lib/cmake/clang/ClangConfig.cmake",
            "bin/clang",
            "bin/clang++",
            "lib/clang/23/include/stddef.h",
        },
        -- The shared libraries the farm must hold after linking.
        libraries = { "libclang-cpp.so.23.1", "libclang.so.23.1" },
        -- Farmed from the kit's lib/: `libclang-cpp.so*`, `libclang.so*`.
        wanted = function(name)
            return name:find("^libclang%-cpp%.so") ~= nil or name:find("^libclang%.so") ~= nil
        end,
        requires = '["mcpp:c++-abi=libstdc++", "mcpp:c-abi=glibc"]',
    },
    macosx = {
        files = {
            "include/clang/Basic/Version.h",
            "include/clang-c/Index.h",
            "lib/libclang-cpp.dylib",
            "lib/libclang-cpp.23.1.dylib",
            "lib/libclang.dylib",
            "lib/cmake/clang/ClangConfig.cmake",
            "bin/clang",
            "bin/clang++",
            "lib/clang/23/include/stddef.h",
        },
        libraries = { "libclang-cpp.23.1.dylib", "libclang-cpp.dylib", "libclang.dylib" },
        -- `libclang-cpp.dylib`, `libclang-cpp.23.1.dylib`, `libclang.dylib`
        -- and their versioned names.
        wanted = function(name)
            -- `libclang-cpp.dylib` is the name `-lclang-cpp` finds: the
            -- earlier `[%.%-].*%.dylib` needed a character before `.dylib`.
            return name:find("^libclang%-cpp.*%.dylib$") ~= nil
                or name:find("^libclang%..*dylib$") ~= nil
        end,
        requires = '["mcpp:c++-abi=libc++", "mcpp:c-abi=libSystem"]',
    },
}

local function kit_dir()
    local dep = pkginfo.build_dep("llvm-dev") or pkginfo.build_dep("xim:llvm-dev")
    if dep and dep.path and os.isdir(dep.path) then return dep.path end
    local dir = pkginfo.install_dir("xim:llvm-dev", KIT_VERSION)
    if dir and os.isdir(dir) then return dir end
    local roots = {}
    local pfx = pkginfo.install_dir()
    if pfx then roots[#roots + 1] = path.directory(path.directory(pfx)) end
    local home = (os.getenv and os.getenv("XLINGS_HOME")) or ""
    if home == "" then home = ((os.getenv and os.getenv("HOME")) or "") .. "/.xlings" end
    roots[#roots + 1] = path.join(home, "data/xpkgs")
    roots[#roots + 1] = path.join((os.getenv and os.getenv("HOME")) or "",
                                  ".mcpp/registry/data/xpkgs")
    for _, root in ipairs(roots) do
        for _, store in ipairs({ "xim-x-llvm-dev", "local-x-llvm-dev" }) do
            local cand = path.join(root, store, KIT_VERSION)
            if os.isdir(cand) then return cand end
        end
    end
    return nil
end

local function need_file(root, rel)
    local full = path.join(root, rel)
    if not os.isfile(full) then
        log.error("llvm.libclang: xim:llvm-dev %s payload lacks %s", KIT_VERSION, rel)
        return nil
    end
    return full
end

local function need_dir(root, rel)
    local full = path.join(root, rel)
    if not os.isdir(full) then
        log.error("llvm.libclang: xim:llvm-dev %s payload lacks directory %s", KIT_VERSION, rel)
        return nil
    end
    return full
end

local function link(target, linkpath)
    fs.symlink(target, linkpath)
end

-- Link every entry of `src` whose name `wanted` accepts into `dst`.
local function link_matching(src, dst, wanted)
    local count = 0
    for _, entry in ipairs(fs.list(src)) do
        if wanted(entry.name) then
            link(path.join(src, entry.name), path.join(dst, entry.name))
            count = count + 1
        end
    end
    return count
end

local SKILL = [==[
# llvm.libclang — Clang development kit (mcpp binding of xim:llvm-dev)

`llvm.libclang@23.1.3` binds the Clang part of `xim:llvm-dev@23.1.3` and
depends on `llvm.dev@23.1.3`, so one dependency provides Clang headers,
`libclang-cpp`, `libclang` and the LLVM core headers/libs.

## What you get

- `include/clang` and `include/clang-c`
- `lib/libclang-cpp.so` (`libclang-cpp.so.23.1`) on Linux,
  `lib/libclang-cpp.dylib` (`libclang-cpp.23.1.dylib`) on macOS, for the Clang
  C++ API/tooling/plugins
- `lib/libclang.so` (`libclang.so.23.1`) on Linux, `lib/libclang.dylib` on
  macOS, for the Clang C API
- `lib/cmake/clang/ClangConfig.cmake`
- `bin/clang` and `bin/clang++` from the same kit build
- `llvm.dev@23.1.3` transitively: LLVM headers, `libLLVM`, `LLVMConfig.cmake`
- RTTI on, shared libraries, targets X86;AMDGPU;SPIRV

| Platform | Kit built with | ABI contract |
|---|---|---|
| Linux x86_64/aarch64 | GCC/libstdc++ (glibc >= 2.44, gcc-runtime >= 15) | `mcpp:c++-abi=libstdc++`, `mcpp:c-abi=glibc` |
| macOS arm64 | Apple Clang, Xcode's libc++ (deployment target 14.0) | `mcpp:c++-abi=libc++`, `mcpp:c-abi=libSystem` |

Use `llvm.dev` alone for LLVM-only tools. Use `llvm.libclang` for Clang AST,
tooling, Clang plugins and Clang C API. `llvm.libcxx` is the C++ standard
library source package and is not compatible with this kit's C++ ABI (on
Linux; on macOS the kit already uses libc++).

## Smallest manifest

```toml
[package]
name = "my-clang-tool"
version = "0.1.0"

[toolchain]
linux = "gcc@16.2.0"       # libstdc++ ABI; or llvm@23.1.3 + gcc.libstdcxx
macos = "llvm@23.1.3"      # libc++ / libSystem

[dependencies]
llvm.libclang = "23.1.3"
```

```cpp
#include <clang/Basic/Version.h>
#include <clang/Tooling/Tooling.h>
#include <clang/AST/ASTContext.h>
```

Build with `mcpp build`, test with `mcpp test`, run with `mcpp run`.

## Clang plugins and ABI

A Clang plugin must be built against this package's headers and
`libclang-cpp` with the kit's C++ ABI (mcpp GCC/libstdc++ on Linux, libc++ on
macOS, or the kit's clang) and loaded with the kit's own `clang` (`mcpp_generated/llvm_libclang/bin/clang`
through `mcpp::dep_dir("llvm.libclang")`). That clang and `libclang-cpp` are
one build; a different Clang build is not an ABI guarantee.

## C API link flag

The C++ API is linked by default (`-lclang-cpp`). For a project using only the
C API (`clang-c/Index.h`), add `-lclang` to the project's link flags; the
library is in the package farm when published by the kit.

## CMake

Use CMake only for a strong reason (existing CMake project using
`find_package(Clang CONFIG)` / `add_clang_plugin` / LLVM CMake modules). Drive
it from `build.mcpp` with the existing `mcpp.plugins` `deps-cmake` feature;
pass `Clang_DIR` from this package farm and `LLVM_DIR` from the `llvm.dev`
farm. Do not use CMake just to find headers or libraries.

For the GCC toolset, pin the mcpp-resolved tools in `cache_args` (`-G Ninja`,
`-DCMAKE_MAKE_PROGRAM`, `CMAKE_C_COMPILER`, `CMAKE_CXX_COMPILER`, `CMAKE_AR`,
and `--sysroot`/`-B` from `mcpp::toolchain_sysroot()` and
`mcpp::toolchain_binutils_dir()` in `CMAKE_C_FLAGS`/`CMAKE_CXX_FLAGS`: see
`llvm.dev` for the exact helper) so CMake does not select a host compiler with
a different C++ ABI. The CMake lane is verified with GCC/libstdc++ on
Linux; native builds also work with `llvm@23.1.3` + `gcc.libstdcxx`. On macOS
the toolset is mcpp's resolved `llvm@23.1.3` (Clang/libc++).

## Not in scope

- Linux x86_64/aarch64 and macOS arm64 only; targets X86;AMDGPU;SPIRV; no
  cross-target link
- a Windows kit (not published yet); MLIR/lld/lldb development libraries;
  building LLVM itself
- shipping `xim:llvm-dev` in an artifact runtime closure; shipping
  `libclang-cpp` has no separate runtime package in this round
]==]

function install()
    os.tryrm(pkginfo.install_dir())
    os.mkdir(pkginfo.install_dir())
    local root = pkginfo.install_dir()

    local plat = platform()
    local contract = CONTRACT[plat]
    if not contract then
        log.error("llvm.libclang: no xim:llvm-dev %s kit for platform %s (Linux and macOS arm64 only)", KIT_VERSION, plat)
        return false
    end

    local kit = kit_dir()
    if not kit then
        log.error("llvm.libclang: xim:llvm-dev %s payload was not found; declare the xim index and retry", KIT_VERSION)
        return false
    end

    for _, rel in ipairs(contract.files) do
        if not need_file(kit, rel) then return false end
    end
    for _, rel in ipairs({ "include/clang", "include/clang-c", "lib/cmake/clang", "lib/clang" }) do
        if not need_dir(kit, rel) then return false end
    end

    local generated = path.join(root, "mcpp_generated")
    local farm = path.join(generated, "llvm_libclang")
    local inc = path.join(farm, "include")
    local lib = path.join(farm, "lib")
    local cmake = path.join(lib, "cmake")
    local bin = path.join(farm, "bin")
    fs.mkdir(generated)
    fs.mkdir(farm)
    fs.mkdir(inc)
    fs.mkdir(lib)
    fs.mkdir(cmake)
    fs.mkdir(bin)

    for _, name in ipairs({ "clang", "clang-c" }) do
        link(path.join(kit, "include", name), path.join(inc, name))
    end

    link_matching(path.join(kit, "lib"), lib, contract.wanted)
    for _, name in ipairs(contract.libraries) do
        if not os.isfile(path.join(lib, name)) then
            log.error("llvm.libclang: farm has no %s after linking the xim kit", name)
            return false
        end
    end

    -- Clang's builtin resource headers travel with the kit; expose them
    -- beside the farm's libraries for tooling that resolves them relative to
    -- the payload.
    link(path.join(kit, "lib", "clang"), path.join(lib, "clang"))

    link(path.join(kit, "lib", "cmake", "clang"), path.join(cmake, "clang"))
    link(path.join(kit, "bin", "clang"), path.join(bin, "clang"))
    link(path.join(kit, "bin", "clang++"), path.join(bin, "clang++"))

    io.writefile(path.join(farm, "anchor.c"),
        "int mcpp_llvm_libclang_anchor(void) { return 0; }\n")

    local docs = path.join(root, "docs")
    os.mkdir(docs)
    io.writefile(path.join(docs, "skill.md"), SKILL)

    io.writefile(path.join(root, "mcpp.toml"), string.format([[
[package]
namespace = "llvm"
name      = "libclang"
version   = "%s"
description = "Clang development kit from xim:llvm-dev@%s as an mcpp dependency (libclang-cpp C++ API/tooling/plugins, libclang C API, ClangConfig.cmake, clang tool)"
license   = "Apache-2.0 WITH LLVM-exception"
repo      = "https://github.com/llvm/llvm-project"
mcpp      = ">=2026.12.6.1"
requires  = %s
agent_skill_doc = "docs/skill.md"

[dependencies]
llvm.dev = "%s"

[build]
sources      = ["mcpp_generated/llvm_libclang/anchor.c"]
targets      = { llvm_libclang = { kind = "lib" } }
include_dirs = ["mcpp_generated/llvm_libclang/include"]
ldflags      = ["-Lmcpp_generated/llvm_libclang/lib", "-lclang-cpp"]

[runtime]
runtime_search_dirs = ["mcpp_generated/llvm_libclang/lib"]
link_library_dirs   = ["mcpp_generated/llvm_libclang/lib"]
]], pkginfo.version(), pkginfo.version(), contract.requires, pkginfo.version()))

    return true
end
