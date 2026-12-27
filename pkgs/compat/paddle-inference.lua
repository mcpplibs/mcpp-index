-- Official Paddle Inference CPU C++ SDK.
package = {
    spec = "1",
    namespace = "compat",
    name = "paddle-inference",
    description = "Paddle Inference 3.3.1 official CPU C++ SDK",
    licenses = { "Apache-2.0" },
    repo = "https://github.com/PaddlePaddle/Paddle",
    type = "package",
    -- Linux-only for this first landing: the official CPU SDK tarball and the
    -- install() runtime fixups are Linux x86_64. Windows/macOS entries can be
    -- added later; until then the platforms genuinely differ.
    platform_versions_diverge = true,
    xpm = {
        linux = {
            deps = { "xim:gcc-runtime@15.1.0", "xim:glibc@2.44.3", "xim:patchelf@0.19.3" },
            ["3.3.1"] = {
                url = {
                    GLOBAL = "https://paddle-inference-lib.bj.bcebos.com/3.3.1/cxx_c/Linux/CPU/gcc8.2_avx_mkl/paddle_inference.tgz",
                    CN = "https://gitcode.com/mcpp-res/paddle-inference/releases/download/3.3.1/paddle-inference-3.3.1.tgz",
                },
                sha256 = "f5e7fbced025ebb26d724f5a342526e5ea90af81c8200ad174ea65d1ab842b56",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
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
    return "'" .. value:gsub("'", "'\\''") .. "'"
end

function install()
    local platform = os.host()
    local prefix = pkginfo.install_dir()
    os.mkdir(prefix)
    os.mv("paddle_inference", path.join(prefix, "paddle_inference"))
    if platform == "linux" then
        -- GCC 13+ requires explicit <cstdint> for uint64_t in paddle_api.h.
        local api_h = path.join(prefix, "paddle_inference", "paddle", "include", "paddle_api.h")
        if os.isfile(api_h) then
            local content = io.readfile(api_h)
            if content and not content:find("#include <cstdint>", 1, true) then
                content = content:gsub('#include "paddle_tensor%.h"', '#include "paddle_tensor.h"\n#include <cstdint>', 1)
                io.writefile(api_h, content)
            end
        end

        local runtime = pkginfo.dep_install_dir("xim:gcc-runtime", "15.1.0")
        if not runtime then
            log.error("compat.paddle-inference: declared gcc-runtime@15.1.0 is unavailable")
            return false
        end
        local directory = path.join(prefix, "paddle_inference", "paddle", "lib")
        for _, name in ipairs({ "libstdc++.so.6", "libgcc_s.so.1" }) do
            local source = path.join(runtime, "lib64", name)
            if not os.isfile(source) then
                log.error("compat.paddle-inference: missing declared runtime file %s", source)
                return false
            end
            os.exec("ln -sfn " .. quote(source) .. " " .. quote(path.join(directory, name)))
        end
        os.exec("ln -sfn libstdc++.so.6 " .. quote(path.join(directory, "libstdc++.so")))

        local libc = pkginfo.dep_install_dir("xim:glibc", "2.44.3")
        if not libc then
            log.error("compat.paddle-inference: declared glibc compatibility stubs are unavailable")
            return false
        end
        for _, name in ipairs({ "libdl.so.2", "librt.so.1", "libpthread.so.0" }) do
            local source = path.join(libc, "lib64", name)
            if not os.isfile(source) then
                log.error("compat.paddle-inference: missing compatibility stub %s", source)
                return false
            end
            os.exec("ln -sfn " .. quote(source) .. " " .. quote(path.join(directory, name)))
        end

        -- Consolidate third_party shared libraries into paddle/lib so $ORIGIN RUNPATH resolves every edge.
        local tp = path.join(prefix, "paddle_inference", "third_party", "install")
        local lib_dirs = {
            path.join(tp, "mklml", "lib"),
            path.join(tp, "onednn", "lib"),
            path.join(tp, "openvino", "intel64"),
            path.join(tp, "tbb", "lib"),
        }
        for _, d in ipairs(lib_dirs) do
            if os.isdir(d) then
                os.exec("cp -a " .. quote(d) .. "/lib*.so* " .. quote(directory) .. "/ 2>/dev/null || true")
            end
        end

        os.exec("ln -sfn libdnnl.so.3 " .. quote(path.join(directory, "libdnnl.so")))
        local patchelf_dir = pkginfo.dep_install_dir("xim:patchelf", "0.19.3")
        if patchelf_dir then
            local patchelf = path.join(patchelf_dir, "bin", "patchelf")
            if os.isfile(patchelf) then
                os.exec("for f in " .. quote(directory) .. "/*.so*; do [ -f \"$f\" ] && [ ! -L \"$f\" ] && " .. quote(patchelf) .. " --set-rpath '$ORIGIN' \"$f\" 2>/dev/null || true; done")
            end
        end
    end
    return true
end
