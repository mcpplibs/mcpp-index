-- compat.paddle-inference — Paddle Inference, the official CPU C++ SDK, bound to the ecosystem's
-- xim:paddle-inference.
--
-- This package holds no binaries: xim:paddle-inference is PaddlePaddle's Linux x86_64 build with its runtime
-- libraries gathered into paddle/lib. It is exposed here under the archive's own directory name. This package's
-- download is the license.
package = {
    spec = "1",
    namespace = "compat",
    name = "paddle-inference",
    description = "Paddle Inference 3.3.1 official CPU C++ SDK",
    licenses = { "Apache-2.0" },
    repo = "https://github.com/PaddlePaddle/Paddle",
    type = "package",
    -- Linux-only for this first landing: the official CPU SDK tarball and the
    -- runtime fixups xim:paddle-inference applies are Linux x86_64. Windows/macOS
    -- entries can be added later; until then the platforms genuinely differ.
    platform_versions_diverge = true,
    xpm = {
        linux = {
            deps = { "xim:paddle-inference@3.3.1" },
            ["3.3.1"] = {
                url = {
                    GLOBAL = "https://raw.githubusercontent.com/PaddlePaddle/Paddle/v3.3.1/LICENSE",
                    CN = "https://gitcode.com/mcpp-res/paddle-inference/releases/download/3.3.1/paddle-inference-3.3.1-LICENSE",
                },
                sha256 = "ff6311c56c1b22c9209c96cc8afc16da91c24ee55a15e14ebc46fe1960dbd856",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                -- 2: the binaries moved to xim:paddle-inference@3.3.1; this package binds it and downloads the license.
                revision = 2,
            },
        },
    },

    mcpp = {
        language = "c++23",
        import_std = false,
        include_dirs = {
            "paddle_inference/paddle/include",
            "paddle_inference/third_party/install/gflags/include",
            "paddle_inference/third_party/install/yaml-cpp/include",
        },
        sources = { "mcpp_generated/sdk.cpp" },
        generated_files = { ["mcpp_generated/sdk.cpp"] = [=[
#include <cstddef>
#include <paddle_inference_api.h>
#if defined(__linux__) && !defined(__GLIBC__)
#error "The official Paddle Inference Linux SDK requires glibc"
#endif
#if !defined(__x86_64__) && !defined(_M_X64)
#error "This Paddle Inference SDK package supplies Linux x86_64 only"
#endif
]=] },
        -- ONE C++ RUNTIME PER PROCESS, AND HERE IT IS libstdc++ (mcpp SPEC-002
        -- §7). The official Linux SDK is gcc8.2 / libstdc++; `GetVersion()`
        -- returns `std::string`, whose mangled name differs between libstdc++
        -- and libc++, so a libc++ consumer fails to link. gcc, or llvm with
        -- gcc.libstdcxx, satisfies the requirement; any other build is refused
        -- before compile.
        linux = {
            requires = { "mcpp:c++-abi=libstdc++" },
            ldflags = { "-Wl,--no-as-needed" },
            runtime = {
                libraries = { "paddle_inference", "phi", "phi_core", "common", "dnnl", "iomp5", "openvino", "openvino_paddle_frontend", "tbb", "gflags", "stdc++" },
                link_library_dirs = {
                    "paddle_inference/paddle/lib",
                    "paddle_inference/third_party/install/gflags/lib",
                },
                runtime_search_dirs = {
                    "paddle_inference/paddle/lib",
                },
            },
        },
    },
}

import("xim.libxpkg.pkginfo")
import("xim.libxpkg.log")

local function quote(value)
    return "'" .. tostring(value):gsub("'", "'\\''") .. "'"
end

-- One entry of the payload under this package's directory: a link, and a copy on Windows, where a link needs a
-- privilege that is not granted by default.
local function place(from, to)
    if not os.isdir(from) and not os.isfile(from) then
        log.error("%s: the payload has no %s", pkginfo.name(), from)
        return false
    end
    os.tryrm(to)
    if os.host() == "windows" then
        os.cp(from, to)
    else
        os.exec("ln -sfn " .. quote(from) .. " " .. quote(to))
    end
    return true
end

function install()
    local sdk = pkginfo.dep_install_dir("xim:paddle-inference", "3.3.1")
    if not sdk or not os.isfile(path.join(sdk, "paddle", "lib", "libpaddle_inference.so")) then
        log.error("compat.paddle-inference: the declared xim:paddle-inference@3.3.1 is not installed (%s)",
                  tostring(sdk))
        return false
    end
    local prefix = pkginfo.install_dir()
    os.mkdir(prefix)
    local root = path.join(prefix, "paddle_inference")
    os.mkdir(root)
    for _, name in ipairs({ "paddle", "third_party" }) do
        if not place(path.join(sdk, name), path.join(root, name)) then return false end
    end
    return true
end
