-- Rockchip RKNN runtime 2.3.2 (Linux aarch64).
--
-- The upstream repository airockchip/rknn-toolkit2 publishes no standalone
-- runtime release: at tag v2.3.2 its working tree is ~2 GB (examples, Python
-- packages, documents) while the C runtime is four headers and one 7.7 MB
-- shared library. The files packaged here are byte-identical to
-- rknpu2/runtime/Linux/librknn_api/{include,aarch64/librknnrt.so} at that tag
-- (plus Float16.h from rknpu2/examples/3rdparty/fp16) and are served from a
-- runtime-only public repository, tz12323/rknpu2 (tag v2.3.2), together with
-- the upstream LICENSE. librknnrt.so reports "2.3.2 (429f97ae6b@2025-04-09)".
--
-- Licensing: the upstream repository's LICENSE at v2.3.2 is Rockchip's
-- Copyright Statement (not an SPDX licence), and the packaged headers carry
-- Rockchip's older proprietary notice; the descriptor states
-- LicenseRef-Rockchip-RKNN-License and deploys LICENSE with the package.
--
-- Platform: Linux aarch64 only. xpm has one entry per system, so the anchor
-- translation unit rejects every other architecture and libc.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "rknn",
    description = "Rockchip RKNN runtime 2.3.2 C API SDK (Linux aarch64)",
    licenses    = { "LicenseRef-Rockchip-RKNN-License" },
    repo        = "https://github.com/tz12323/rknpu2",
    type        = "package",
    platform_versions_diverge = true,

    xpm = {
        linux = {
            -- install() links libstdc++/libgcc_s and the glibc compatibility
            -- stubs beside librknnrt.so and sets its RPATH to $ORIGIN.
            deps = { "xim:gcc-runtime@15.1.0", "xim:glibc@2.44.3", "xim:patchelf@0.19.3" },
            ["2.3.2"] = {
                -- Plain url: no gitcode mcpp-res mirror yet. The tag archive
                -- was downloaded twice with the same sha256.
                url = "https://github.com/tz12323/rknpu2/archive/refs/tags/v2.3.2.tar.gz",
                sha256 = "8417755ae74bccf84b51752bb07ca4a7515f4e397da2a77037f9746bae88b038",
            },
        },
    },

    mcpp = {
        language      = "c++23",
        import_std    = false,
        include_dirs  = { "*/include" },
        license_files = { "*/LICENSE" },
        sources       = { "mcpp_generated/sdk.cpp" },
        generated_files = { ["mcpp_generated/sdk.cpp"] = [=[
#include <rknn_api.h>
#include <rknn_custom_op.h>
#include <rknn_matmul_api.h>
static_assert(RKNN_QUERY_SDK_VERSION == 5,
              "RKNN API headers must match runtime 2.3.2");
#if !defined(__linux__) || !defined(__aarch64__)
#error "compat.rknn supplies the Linux aarch64 RKNN runtime only"
#endif
#if !defined(__GLIBC__)
#error "compat.rknn requires glibc; musl is not supplied"
#endif
]=] },

        -- The runtime is a C API with a plain SONAME (librknnrt.so). It needs
        -- libstdc++/libgcc_s and the glibc compatibility stubs; install()
        -- places them in the same directory as the library and gives the
        -- library RPATH=$ORIGIN so the closure resolves from one directory.
        linux = {
            requires = { "mcpp:c-abi=glibc" },
            runtime = {
                libraries = { "rknnrt" },
                link_library_dirs = {
                    "rknpu2-2.3.2/Linux/aarch64",
                },
                runtime_search_dirs = {
                    "rknpu2-2.3.2/Linux/aarch64",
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
    local prefix = pkginfo.install_dir()
    os.mkdir(prefix)
    os.mv("rknpu2-2.3.2", path.join(prefix, "rknpu2-2.3.2"))

    if platform == "linux" then
        -- Keep the RPATH written below: the host's automatic ELF pass would
        -- stamp the glibc ABI directory onto the library instead.
        if type(elfpatch.skip) == "function" then elfpatch.skip() end
        local directory = path.join(prefix, "rknpu2-2.3.2", "Linux", "aarch64")
        local runtime = pkginfo.dep_install_dir("xim:gcc-runtime", "15.1.0")
        if not runtime then
            log.error("compat.rknn: declared gcc-runtime@15.1.0 is unavailable")
            return false
        end
        for _, name in ipairs({ "libstdc++.so.6", "libgcc_s.so.1" }) do
            local source = path.join(runtime, "lib64", name)
            if not os.isfile(source) then
                log.error("compat.rknn: missing declared runtime file %s", source)
                return false
            end
            os.exec("ln -sfn " .. quote(source) .. " " .. quote(path.join(directory, name)))
        end
        os.exec("ln -sfn libstdc++.so.6 " .. quote(path.join(directory, "libstdc++.so")))

        local libc = pkginfo.dep_install_dir("xim:glibc", "2.44.3")
        if not libc then
            log.error("compat.rknn: declared glibc compatibility stubs are unavailable")
            return false
        end
        for _, name in ipairs({ "libdl.so.2", "librt.so.1", "libpthread.so.0" }) do
            local source = path.join(libc, "lib64", name)
            if not os.isfile(source) then
                log.error("compat.rknn: missing compatibility stub %s", source)
                return false
            end
            os.exec("ln -sfn " .. quote(source) .. " " .. quote(path.join(directory, name)))
        end

        local patchelf_dir = pkginfo.dep_install_dir("xim:patchelf", "0.19.3")
        if not patchelf_dir then
            log.error("compat.rknn: declared patchelf@0.19.3 is unavailable")
            return false
        end
        local patchelf = path.join(patchelf_dir, "bin", "patchelf")
        local library = path.join(directory, "librknnrt.so")
        if not os.isfile(patchelf) or not os.isfile(library) then
            log.error("compat.rknn: missing patchelf binary or librknnrt.so")
            return false
        end
        os.exec(quote(patchelf) .. " --force-rpath --set-rpath '$ORIGIN' " .. quote(library))
    end
    return true
end
