-- compat.openvino — OpenVINO, Intel's inference runtime SDK, bound to the ecosystem's xim:openvino.
--
-- This package holds no binaries: xim:openvino is Intel's official toolkit archive for tag 2026.5.1, with the
-- bundled oneTBB beside libopenvino on Linux and one header made to compile under C++23 on Windows. It is
-- exposed here under the archive's own directory name. This package's download is the Apache-2.0 license of
-- the sources; the binaries carry Intel's OpenVINO Distribution License (docs/licensing/EULA.txt).
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "openvino",
    description = "OpenVINO 2026.5.1 official C/C++ inference runtime SDK",
    licenses    = { "Apache-2.0", "LicenseRef-Intel-OpenVINO-Distribution-License" },
    repo        = "https://github.com/openvinotoolkit/openvino",
    type        = "package",
    -- Linux x86_64 and Windows x86_64 only for this landing. The macOS arm64
    -- archive is published upstream (sha256 086451d1…), but on macOS mcpp's
    -- downloader trusts /etc/ssl/cert.pem, which does not carry the Sectigo
    -- root of storage.openvinotoolkit.org, so install fails before any hook
    -- runs. Add macOS back with a mirror whose chain verifies on macOS.
    platform_versions_diverge = true,

    -- The upstream archive filename embeds the build number and commit, so a new version is a new xim recipe
    -- entry first; there is no extensions.autoupdate.
    xpm = {
        linux = {
            deps = { "xim:openvino@2026.5.1" },
            ["2026.5.1"] = {
                url = "https://raw.githubusercontent.com/openvinotoolkit/openvino/2026.5.1/LICENSE",
                sha256 = "c71d239df91726fc519c6eb72d318ec65820627232b2f796219e87dcf35d0ab4",
                -- 1: the binaries moved to xim:openvino@2026.5.1; this package binds it and downloads the license.
                revision = 1,
            },
        },
        windows = { ref = "linux" },
    },

    mcpp = {
        language      = "c++23",
        import_std    = false,
        include_dirs  = { "*/runtime/include" },
        -- LICENSE, the Intel EULA, redist.txt, the third-party notices and
        -- readme.txt live together under docs/licensing in every archive.
        license_files = { "*/docs/licensing/*" },
        -- Anchor TU: pins the toolkit version and the platforms this package
        -- supplies; the archive carries no sources to compile.
        sources = { "mcpp_generated/sdk.cpp" },
        generated_files = { ["mcpp_generated/sdk.cpp"] = [=[
#include <openvino/openvino.hpp>
#include <openvino/c/openvino.h>
#include <openvino/core/version.hpp>
static_assert(OPENVINO_VERSION_MAJOR == 2026 && OPENVINO_VERSION_MINOR == 5 &&
              OPENVINO_VERSION_PATCH == 1,
              "OpenVINO SDK headers must match 2026.5.1");
#if !defined(__x86_64__) && !defined(_M_X64)
#error "This OpenVINO SDK package supplies Linux and Windows x86_64 only"
#endif
#if defined(__linux__) && !defined(__GLIBC__)
#error "The official OpenVINO Linux SDK requires glibc; musl needs a separate build"
#endif
#if defined(_WIN32) && !defined(_MSC_VER)
#error "The official OpenVINO Windows SDK requires the MSVC ABI"
#endif
]=] },

        -- ONE C++ RUNTIME PER PROCESS: the official Linux SDK is built with
        -- gcc/libstdc++, and the C++ API passes std:: types across the
        -- boundary, so a libc++ consumer cannot link it (same as
        -- compat.paddle-inference). The test member pins gcc on Linux.
        -- Linux block: see the linux runtime notes below; xim:openvino puts the
        -- bundled oneTBB libraries beside libopenvino.so and gives every
        -- shared library an $ORIGIN search path, so one directory resolves the
        -- whole closure.
        linux = {
            requires = { "mcpp:c++-abi=libstdc++" },
            runtime = {
                -- The plugins and the frontends are loaded by name at run
                -- time, from the directory libopenvino.so is in. Naming them
                -- here puts them in the program's DT_NEEDED closure, so `mcpp
                -- pack` places them beside libopenvino.so; a packed program
                -- otherwise has no CPU device. The GPU and NPU plugins need
                -- the machine's own drivers and are not named.
                libraries = {
                    "openvino", "openvino_c",
                    "openvino_intel_cpu_plugin", "openvino_auto_plugin",
                    "openvino_auto_batch_plugin", "openvino_hetero_plugin",
                    "openvino_ir_frontend", "openvino_onnx_frontend",
                    "openvino_paddle_frontend", "openvino_pytorch_frontend",
                    "openvino_tensorflow_frontend", "openvino_tensorflow_lite_frontend",
                    "openvino_gguf_frontend",
                    "tbb", "stdc++",
                },
                link_library_dirs = {
                    "openvino_toolkit_ubuntu22_2026.5.1.23908.ab249a03430_x86_64/runtime/lib/intel64",
                },
                runtime_search_dirs = {
                    "openvino_toolkit_ubuntu22_2026.5.1.23908.ab249a03430_x86_64/runtime/lib/intel64",
                },
            },
        },
        -- openvino.dll imports tbb12.dll and the MSVC runtime; the import
        -- libraries live in lib/intel64/Release, the DLLs in bin/intel64/Release
        -- (and tbb's bin beside its lib).
        windows = {
            runtime = {
                libraries = { "openvino", "openvino_c", "tbb12" },
                link_library_dirs = {
                    "openvino_toolkit_windows_2026.5.1.23908.ab249a03430_x86_64/runtime/lib/intel64/Release",
                    "openvino_toolkit_windows_2026.5.1.23908.ab249a03430_x86_64/runtime/3rdparty/tbb/lib",
                },
                runtime_search_dirs = {
                    "openvino_toolkit_windows_2026.5.1.23908.ab249a03430_x86_64/runtime/bin/intel64/Release",
                    "openvino_toolkit_windows_2026.5.1.23908.ab249a03430_x86_64/runtime/3rdparty/tbb/bin",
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
    local sdk = pkginfo.dep_install_dir("xim:openvino", "2026.5.1")
    if not sdk or not os.isfile(path.join(sdk, "runtime", "include", "openvino", "openvino.hpp")) then
        log.error("compat.openvino: the declared xim:openvino@2026.5.1 is not installed (%s)", tostring(sdk))
        return false
    end
    local system = os.host() == "windows" and "windows" or "ubuntu22"
    local prefix = pkginfo.install_dir()
    os.mkdir(prefix)
    local root = path.join(prefix, "openvino_toolkit_" .. system .. "_2026.5.1.23908.ab249a03430_x86_64")
    os.mkdir(root)
    for _, name in ipairs({ "runtime", "docs" }) do
        if not place(path.join(sdk, name), path.join(root, name)) then return false end
    end
    return true
end
