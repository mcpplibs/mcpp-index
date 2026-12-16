-- llvm.dev — the LLVM core development kit as an mcpp dependency.
--
-- THE BINDING, NOT A COPY. `xim:llvm-dev@23.1.3` is the prebuilt xim kit
-- (headers, libLLVM, CMake packages, llvm-config, llvm-tblgen). This package is
-- the mcpp-side binding: it declares the kit as a build-only xim dependency,
-- farms only the LLVM core files into the package tree, and writes the mcpp
-- manifest consumers compile against. No LLVM binaries or headers are copied
-- into this index; the xim payload stays the single artifact owner.
--
-- WHY `llvm.dev`. The namespace is the upstream project (`llvm`), as for
-- `llvm.libcxx` and `llvm.compiler-rt-builtins`; the name follows the industry
-- `-dev` / Nix `.dev` convention and maps directly to `xim:llvm-dev`.
-- Clang lives in `llvm.libclang` (same namespace, same xim kit), so an
-- LLVM-only consumer never links `libclang-cpp`.
--
-- ABI. The kit is GCC/libstdc++ built with RTTI on (`glibc >= 2.44`,
-- `gcc-runtime >= 15`). The generated manifest requires
-- `mcpp:c++-abi=libstdc++` and `mcpp:c-abi=glibc`; a libc++ graph (including
-- `llvm.libcxx`) is refused before compilation. `llvm.libcxx` remains the
-- standard-library source package and is not a substitute for this kit.
--
-- Platform scope. Linux x86_64/aarch64 only, matching the published
-- `xim:llvm-dev@23.1.3` assets and targets (X86;AMDGPU;SPIRV). The package is
-- build-time development support; `xim:llvm-dev` must not enter a shipped
-- artifact's runtime closure. `xim:libllvm@23.1.3` is the libLLVM runtime
-- companion.
--
-- NO AUTOUPDATE. A new version requires the matching xim `llvm-dev` asset, the
-- contract gate, and the mcpp binding together.
package = {
    spec        = "1",
    namespace   = "llvm",
    name        = "dev",
    description = "LLVM core development kit from xim:llvm-dev@23.1.3 as an mcpp dependency (headers, libLLVM, llvm-config, llvm-tblgen, LLVMConfig.cmake)",
    licenses    = {"Apache-2.0 WITH LLVM-exception"},
    repo        = "https://github.com/llvm/llvm-project",
    type        = "package",

    xpm = {
        linux = {
            -- Build-only: xlings installs the xim kit for this package's
            -- install() and the consumer's compile/link, but the kit is not
            -- published as a runtime dependency of the resulting artifact.
            deps = { build = { "xim:llvm-dev@23.1.3" } },
            ["23.1.3"] = {
                -- Stable inert anchor: the upstream license of the version.
                -- install() creates the package tree from xim:llvm-dev.
                url = {
                    GLOBAL = "https://raw.githubusercontent.com/llvm/llvm-project/llvmorg-23.1.3/LICENSE.TXT",
                    CN = "https://gitcode.com/mcpp-res/llvm-dev/releases/download/23.1.3/llvm-dev-23.1.3.txt",
                },
                sha256 = "8d85c1057d742e597985c7d4e6320b015a9139385cff4cbae06ffc0ebe89afee",
            },
            ["latest"] = { ref = "23.1.3" },
        },
    },

    -- Written by install(); the target directory is derived from the xim
    -- payload and the generated package root is machine-local.
    mcpp = "mcpp.toml",
}

import("xim.libxpkg.pkginfo")
import("xim.libxpkg.log")

local KIT_VERSION = "23.1.3"

local function sh_quote(value)
    return "'" .. tostring(value):gsub("'", "'\\''") .. "'"
end

-- The xim kit payload: the build dependency's own answer first, then the
-- registry stores a shared dependency may live in (same fallback as
-- compat.sycl-runtime). Never a host path.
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
        log.error("llvm.dev: xim:llvm-dev %s payload lacks %s", KIT_VERSION, rel)
        return nil
    end
    return full
end

local function need_dir(root, rel)
    local full = path.join(root, rel)
    if not os.isdir(full) then
        log.error("llvm.dev: xim:llvm-dev %s payload lacks directory %s", KIT_VERSION, rel)
        return nil
    end
    return full
end

local function link(target, linkpath)
    os.exec("ln -sfn " .. sh_quote(target) .. " " .. sh_quote(linkpath))
end

local function link_matching(src, dst, patterns)
    for _, pat in ipairs(patterns) do
        local p = io.popen(string.format([[find %s -maxdepth 1 -name %s 2>/dev/null]],
                                         sh_quote(src), sh_quote(pat)))
        if p then
            for line in p:lines() do
                local full = line:gsub("[\r\n]+$", "")
                if full ~= "" then
                    link(full, path.join(dst, path.filename(full)))
                end
            end
            p:close()
        end
    end
end

local SKILL = [==[
# llvm.dev — LLVM core development kit (mcpp binding of xim:llvm-dev)

`llvm.dev@23.1.3` binds `xim:llvm-dev@23.1.3` as an mcpp dependency for
projects that develop against LLVM's C/C++ libraries and tools.

## What you get

- `include/llvm` and `include/llvm-c` headers
- `lib/libLLVM.so` (`libLLVM.so.23.1`)
- `llvm-config` and `llvm-tblgen` through the package farm
- `lib/cmake/llvm/LLVMConfig.cmake`
- ABI contract: `mcpp:c++-abi=libstdc++`, `mcpp:c-abi=glibc`
  (the kit is GCC/libstdc++ built, RTTI on; glibc >= 2.44, gcc-runtime >= 15)

Use `llvm.dev` for LLVM IR / pass / backend / JIT / TableGen library work.
Use `llvm.libclang` for Clang AST / tooling / Clang plugins instead; it
depends on `llvm.dev`. For the compiler toolchain use `xim:llvm@23.1.3`, and
for runtime deployment of `libLLVM.so.23.1` use `xim:libllvm@23.1.3`.

## Smallest manifest

```toml
[package]
name = "my-llvm-tool"
version = "0.1.0"

[toolchain]
linux = "gcc@16.2.0"       # libstdc++ ABI; or llvm@23.1.3 + gcc.libstdcxx

[dependencies]
llvm.dev = "23.1.3"
```

```cpp
#include <llvm/IR/LLVMContext.h>
#include <llvm/IR/Module.h>
#include <llvm/IRReader/IRReader.h>
#include <llvm/Support/SourceMgr.h>
```

Build with `mcpp build`, test with `mcpp test`, run with `mcpp run`. No
`LLVM_DIR`, `LD_LIBRARY_PATH` or manual `-I`/`-L` flags are needed.

## ABI rule

The kit is built with libstdc++. A graph resolving `c++-abi=libc++` (for
example `llvm.libcxx` or a libc++ toolchain without `gcc.libstdcxx`) is
refused before compilation. Do not mix `llvm.libcxx` into a program linking
this kit. Use GCC, or Clang with `gcc.libstdcxx`.

## LLVM headers and mcpp modules

LLVM headers are classic textual C++ headers, not modules. Use ordinary
`.cpp` translation units, or include them in a module global fragment
(`module; #include ...`). Do not write `import llvm`.

## CMake

Use CMake only for a strong reason: an existing CMake project/dependency whose
contract uses LLVM CMake targets or modules (`find_package(LLVM CONFIG)`,
`add_llvm_pass_plugin`, `tablegen(LLVM ...)`). Drive it from `build.mcpp` with
the existing `mcpp.plugins` `deps-cmake` feature and pass `LLVM_DIR` from the
farm under `mcpp::dep_dir("llvm.dev")`. Do not use CMake just to find LLVM
headers or libraries.

For the GCC toolset, pass the mcpp-resolved tools and flags in `cache_args` so
CMake does not fall back to a host compiler: `-G Ninja`,
`-DCMAKE_MAKE_PROGRAM=mcpp::ninja_program()`,
`-DCMAKE_C_COMPILER=mcpp::tool("cc")`,
`-DCMAKE_CXX_COMPILER=mcpp::tool("cxx")`, `-DCMAKE_AR=mcpp::tool("ar")`, and
`--sysroot=<mcpp::toolchain_sysroot()> -B<mcpp::toolchain_binutils_dir()>` in
both `CMAKE_C_FLAGS` and `CMAKE_CXX_FLAGS` (empty values omitted). The CMake
lane is verified with GCC/libstdc++; native builds also work with
`llvm@23.1.3` + `gcc.libstdcxx`.

## Not in scope

- Linux x86_64/aarch64 only; targets X86;AMDGPU;SPIRV; no cross-target link
- macOS/Windows kits, MLIR/lld/lldb development libraries, building LLVM itself
- shipping `xim:llvm-dev` in an artifact runtime closure
]==]

function install()
    os.tryrm(pkginfo.install_dir())
    os.mkdir(pkginfo.install_dir())
    local root = pkginfo.install_dir()

    local kit = kit_dir()
    if not kit then
        log.error("llvm.dev: xim:llvm-dev %s payload was not found; declare the xim index and retry", KIT_VERSION)
        return false
    end

    local required = {
        "include/llvm/IR/Module.h",
        "include/llvm-c/Core.h",
        "lib/libLLVM.so",
        "lib/libLLVM.so.23.1",
        "lib/cmake/llvm/LLVMConfig.cmake",
        "bin/llvm-config",
        "bin/llvm-tblgen",
    }
    for _, rel in ipairs(required) do
        if not need_file(kit, rel) then return false end
    end
    for _, rel in ipairs({ "include/llvm", "include/llvm-c", "lib/cmake/llvm" }) do
        if not need_dir(kit, rel) then return false end
    end

    local generated = path.join(root, "mcpp_generated")
    local farm = path.join(generated, "llvm_dev")
    local inc = path.join(farm, "include")
    local lib = path.join(farm, "lib")
    local cmake = path.join(lib, "cmake")
    local bin = path.join(farm, "bin")
    os.mkdir(generated)
    os.mkdir(farm)
    os.mkdir(inc)
    os.mkdir(lib)
    os.mkdir(cmake)
    os.mkdir(bin)

    -- Headers: only LLVM's include roots.
    for _, name in ipairs({ "llvm", "llvm-c" }) do
        link(path.join(kit, "include", name), path.join(inc, name))
    end

    -- Core shared library and its versioned/symlinked names.
    link_matching(path.join(kit, "lib"), lib, { "libLLVM.so*", "libLLVM-*.so*" })
    local so = path.join(lib, "libLLVM.so.23.1")
    if not os.isfile(so) then
        log.error("llvm.dev: farm has no libLLVM.so.23.1 after linking the xim kit")
        return false
    end

    -- CMake package and the two kit tools the native contract names.
    link(path.join(kit, "lib", "cmake", "llvm"), path.join(cmake, "llvm"))
    link(path.join(kit, "bin", "llvm-config"), path.join(bin, "llvm-config"))
    link(path.join(kit, "bin", "llvm-tblgen"), path.join(bin, "llvm-tblgen"))

    io.writefile(path.join(farm, "anchor.c"),
        "int mcpp_llvm_dev_anchor(void) { return 0; }\n")

    local docs = path.join(root, "docs")
    os.mkdir(docs)
    io.writefile(path.join(docs, "skill.md"), SKILL)

    io.writefile(path.join(root, "mcpp.toml"), string.format([[
[package]
namespace = "llvm"
name      = "dev"
version   = "%s"
description = "LLVM core development kit from xim:llvm-dev@%s as an mcpp dependency"
license   = "Apache-2.0 WITH LLVM-exception"
repo      = "https://github.com/llvm/llvm-project"
mcpp      = ">=2026.12.6.1"
requires  = ["mcpp:c++-abi=libstdc++", "mcpp:c-abi=glibc"]
agent_skill_doc = "docs/skill.md"

[build]
sources      = ["mcpp_generated/llvm_dev/anchor.c"]
targets      = { llvm_dev = { kind = "lib" } }
include_dirs = ["mcpp_generated/llvm_dev/include"]
ldflags      = ["-Lmcpp_generated/llvm_dev/lib", "-lLLVM"]

[runtime]
runtime_search_dirs = ["mcpp_generated/llvm_dev/lib"]
link_library_dirs   = ["mcpp_generated/llvm_dev/lib"]
]], pkginfo.version(), pkginfo.version()))

    return true
end
