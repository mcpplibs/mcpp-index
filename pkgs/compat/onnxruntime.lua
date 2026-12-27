-- compat.onnxruntime — ONNX Runtime, the CPU C/C++ SDK, bound to the ecosystem's xim:onnxruntime. The module
-- interface is owned by mcpplibs.mwrap.onnxruntime; this package owns the headers and the shared runtime.
--
-- This package holds no binaries: xim:onnxruntime is Microsoft's official release, and on Linux it already
-- carries the gcc-runtime libraries beside libonnxruntime.so. It is exposed here under the archive's own
-- directory name. This package's download is the license.
package = {
    spec = "1",
    namespace = "compat",
    name = "onnxruntime",
    description = "ONNX Runtime 1.25.1 official CPU C/C++ SDK",
    licenses = { "MIT" },
    repo = "https://github.com/microsoft/onnxruntime",
    type = "package",
    xpm = {
        linux = {
            deps = { "xim:onnxruntime@1.25.1" },
            ["1.25.1"] = {
                url = {
                    GLOBAL = "https://raw.githubusercontent.com/microsoft/onnxruntime/v1.25.1/LICENSE",
                    CN = "https://gitcode.com/mcpp-res/onnxruntime-cpu-sdk/releases/download/1.25.1/onnxruntime-1.25.1-LICENSE",
                },
                sha256 = "2f07c72751aed99790b8a4869cf2311df85a860b22ded05fa22803587a48922c",
                -- 1: the binaries moved to xim:onnxruntime@1.25.1; this package binds it and downloads the license.
                revision = 1,
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language = "c++23",
        import_std = false,
        include_dirs = { "*/include" },
        -- The SDK's license and third-party notices, staged into every package
        -- that carries this library (share/licenses/<package>/, mcpp
        -- 2026.11.17.1); an earlier mcpp reports the key and stages none.
        license_files = { "onnxruntime-*/{LICENSE,ThirdPartyNotices.txt}" },
        sources = { "mcpp_generated/sdk.cpp" },
        generated_files = { ["mcpp_generated/sdk.cpp"] = [=[
#include <onnxruntime_c_api.h>
static_assert(ORT_API_VERSION == 25, "ONNX Runtime SDK headers must match 1.25.1");
#if defined(__APPLE__)
#if !defined(__aarch64__) && !defined(_M_ARM64)
#error "This ONNX Runtime SDK package supplies macOS arm64 only"
#endif
#elif !defined(__x86_64__) && !defined(_M_X64)
#error "This ONNX Runtime SDK package supplies Linux/Windows x86_64 only"
#endif
#if defined(__linux__) && !defined(__GLIBC__)
#error "The official ONNX Runtime Linux SDK requires glibc; musl needs a separate build"
#endif
#if defined(_WIN32) && !defined(_MSC_VER)
#error "The official ONNX Runtime Windows SDK requires the MSVC ABI"
#endif
]=] },
        linux = { runtime = {
            libraries = { "onnxruntime", "stdc++" },
            link_library_dirs = { "onnxruntime-linux-x64-1.25.1/lib" },
            runtime_search_dirs = { "onnxruntime-linux-x64-1.25.1/lib" },
        } },
        -- The SDK install name is @rpath/libonnxruntime.1.25.1.dylib.
        -- Consumers must also search beside their executable so pack can
        -- place the dylib there and the relocated program can load it.
        macosx = { ldflags = { "-Wl,-rpath,@loader_path" }, runtime = {
            libraries = { "onnxruntime" },
            link_library_dirs = { "onnxruntime-osx-arm64-1.25.1/lib" },
            runtime_search_dirs = { "onnxruntime-osx-arm64-1.25.1/lib" },
        } },
        windows = { runtime = {
            libraries = { "onnxruntime" },
            link_library_dirs = { "onnxruntime-win-x64-1.25.1/lib" },
            runtime_search_dirs = { "onnxruntime-win-x64-1.25.1/lib" },
        } },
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
    local sdk = pkginfo.dep_install_dir("xim:onnxruntime", "1.25.1")
    if not sdk or not os.isfile(path.join(sdk, "include", "onnxruntime_c_api.h")) then
        log.error("compat.onnxruntime: the declared xim:onnxruntime@1.25.1 is not installed (%s)", tostring(sdk))
        return false
    end
    local host = os.host()
    local wrap = host == "linux" and "onnxruntime-linux-x64-1.25.1"
        or host == "macosx" and "onnxruntime-osx-arm64-1.25.1"
        or "onnxruntime-win-x64-1.25.1"
    local prefix = pkginfo.install_dir()
    os.mkdir(prefix)
    local root = path.join(prefix, wrap)
    os.mkdir(root)
    for _, name in ipairs({ "include", "lib", "LICENSE", "ThirdPartyNotices.txt" }) do
        if not place(path.join(sdk, name), path.join(root, name)) then return false end
    end
    return true
end
