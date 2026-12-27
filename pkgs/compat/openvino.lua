-- Official OpenVINO 2026.5.1 runtime SDK.
--
-- OpenVINO (openvinotoolkit/openvino) is a CMake project that resolves dozens
-- of third-party dependencies through FetchContent and generates its headers
-- and export maps during configure, so it cannot be built from a source glob
-- in this index. This package wraps Intel's official prebuilt toolkit archive
-- for tag 2026.5.1 (commit ab249a03430, the commit recorded in
-- runtime/version.txt): headers plus the C/C++ runtime, the CPU plugin, the
-- frontends and the bundled oneTBB. The binaries carry Intel's OpenVINO
-- Distribution License (docs/licensing/EULA.txt); the headers are Apache-2.0.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "openvino",
    description = "OpenVINO 2026.5.1 official C/C++ inference runtime SDK",
    licenses    = { "Apache-2.0", "LicenseRef-Intel-OpenVINO-Distribution-License" },
    repo        = "https://github.com/openvinotoolkit/openvino",
    type        = "package",

    -- The upstream archive filename embeds the build number and commit
    -- (2026.5.1.23908.ab249a03430), so there is no per-version URL template
    -- for extensions.autoupdate; a new release updates this descriptor.
    xpm = {
        linux = {
            deps = { "xim:gcc-runtime@15.1.0", "xim:glibc@2.44.3", "xim:patchelf@0.19.3" },
            ["2026.5.1"] = {
                -- No CN mirror yet (no gitcode mcpp-res write access):
                -- plain upstream url per docs/cn-mirror.md.
                url = "https://storage.openvinotoolkit.org/repositories/openvino/packages/2026.5.1/linux/openvino_toolkit_ubuntu22_2026.5.1.23908.ab249a03430_x86_64.tgz",
                sha256 = "df010f3d9f592166884921520bc1474400cd921f0a267a3c9e00e4165c52b6cb",
            },
        },
        macosx = {
            ["2026.5.1"] = {
                url = "https://storage.openvinotoolkit.org/repositories/openvino/packages/2026.5.1/macos/openvino_toolkit_macos_12_6_2026.5.1.23908.ab249a03430_arm64.tgz",
                sha256 = "086451d1944be0b6be07ea3c38569ea90cf57f8b4deaa4ac43ae3c85ca09fda3",
            },
        },
        windows = {
            ["2026.5.1"] = {
                url = "https://storage.openvinotoolkit.org/repositories/openvino/packages/2026.5.1/windows/openvino_toolkit_windows_2026.5.1.23908.ab249a03430_x86_64.zip",
                sha256 = "4a54ac06632cf29b26a9803c287e3a390975c1e6475a3eac94d5ab4e5f3bb6c7",
            },
        },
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
#if defined(__APPLE__)
#if !defined(__aarch64__) && !defined(_M_ARM64)
#error "This OpenVINO SDK package supplies macOS arm64 only"
#endif
#elif !defined(__x86_64__) && !defined(_M_X64)
#error "This OpenVINO SDK package supplies Linux/Windows x86_64 only"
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
        -- Linux block: see the linux runtime notes below; install() puts the
        -- bundled oneTBB libraries beside libopenvino.so and gives every
        -- shared library an $ORIGIN RUNPATH, so one directory resolves the
        -- whole closure.
        linux = {
            requires = { "mcpp:c++-abi=libstdc++" },
            runtime = {
                libraries = { "openvino", "tbb", "stdc++" },
                link_library_dirs = {
                    "openvino_toolkit_ubuntu22_2026.5.1.23908.ab249a03430_x86_64/runtime/lib/intel64",
                },
                runtime_search_dirs = {
                    "openvino_toolkit_ubuntu22_2026.5.1.23908.ab249a03430_x86_64/runtime/lib/intel64",
                },
            },
        },
        -- The SDK dylibs use install name @rpath/libopenvino.2651.dylib and
        -- depend on @rpath/libtbb.12.dylib; consumers also search beside
        -- their executable so pack can relocate the dylibs.
        macosx = {
            ldflags = { "-Wl,-rpath,@loader_path" },
            runtime = {
                libraries = { "openvino", "tbb" },
                link_library_dirs = {
                    "openvino_toolkit_macos_12_6_2026.5.1.23908.ab249a03430_arm64/runtime/lib/arm64/Release",
                    "openvino_toolkit_macos_12_6_2026.5.1.23908.ab249a03430_arm64/runtime/3rdparty/tbb/lib",
                },
                runtime_search_dirs = {
                    "openvino_toolkit_macos_12_6_2026.5.1.23908.ab249a03430_arm64/runtime/lib/arm64/Release",
                    "openvino_toolkit_macos_12_6_2026.5.1.23908.ab249a03430_arm64/runtime/3rdparty/tbb/lib",
                },
            },
        },
        -- openvino.dll imports tbb12.dll and the MSVC runtime; the import
        -- libraries live in lib/intel64/Release, the DLLs in bin/intel64/Release
        -- (and tbb's bin beside its lib).
        windows = {
            runtime = {
                libraries = { "openvino", "tbb12" },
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
import("xim.libxpkg.elfpatch")

local function quote(value)
    return "'" .. value:gsub("'", "'\\''") .. "'"
end

function install()
    local platform = os.host()
    local wrap = platform == "linux" and "openvino_toolkit_ubuntu22_2026.5.1.23908.ab249a03430_x86_64"
        or platform == "macosx" and "openvino_toolkit_macos_12_6_2026.5.1.23908.ab249a03430_arm64"
        or "openvino_toolkit_windows_2026.5.1.23908.ab249a03430_x86_64"
    local prefix = pkginfo.install_dir()
    os.mkdir(prefix)
    os.mv(wrap, path.join(prefix, wrap))

    if platform == "linux" then
        -- The host's automatic ELF pass stamps every library's DT_RUNPATH with
        -- the glibc ABI directory; a library carrying DT_RUNPATH does not
        -- consult the executable's path, so libopenvino.so.2651 could not find
        -- libtbb.so.12 in its sibling directory. libsystemd uses the same
        -- escape hatch and writes its own search path.
        if type(elfpatch.skip) == "function" then elfpatch.skip() end
        -- libopenvino.so.2651 NEEDs libtbb.so.12, which upstream ships in a
        -- separate directory (runtime/3rdparty/tbb/lib). Put the bundled
        -- oneTBB libraries beside libopenvino.so and give the directory's ELF
        -- libraries RPATH=$ORIGIN, the single-directory farm
        -- compat.paddle-inference uses, so the CPU plugin and the frontends
        -- load from one directory.
        local directory = path.join(prefix, wrap, "runtime", "lib", "intel64")
        local tbb = path.join(prefix, wrap, "runtime", "3rdparty", "tbb", "lib")
        if os.isdir(tbb) then
            os.exec("cp -a " .. quote(tbb) .. "/lib*.so* " .. quote(directory) .. "/")
        end
        local patchelf_dir = pkginfo.dep_install_dir("xim:patchelf", "0.19.3")
        if not patchelf_dir then
            log.error("compat.openvino: declared patchelf@0.19.3 is unavailable")
            return false
        end
        local patchelf = path.join(patchelf_dir, "bin", "patchelf")
        if not os.isfile(patchelf) then
            log.error("compat.openvino: missing declared patchelf binary %s", patchelf)
            return false
        end
        -- DT_RPATH (--force-rpath), not DT_RUNPATH: DT_RUNPATH is not
        -- inherited and suppresses the executable's search path, so the
        -- libraries would not see the toolchain's libstdc++/libgcc_s. mcpp's
        -- own executables use DT_RPATH for the same reason.
        os.exec("for f in " .. quote(directory) .. "/*.so*; do [ -f \"$f\" ] && [ ! -L \"$f\" ] && "
            .. quote(patchelf) .. " --force-rpath --set-rpath '$ORIGIN' \"$f\"; done")
    end
    return true
end
