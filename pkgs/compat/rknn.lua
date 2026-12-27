-- Rockchip RKNN runtime (Linux aarch64): 2.5.0 and 2.3.2.
--
-- The upstream repository airockchip/rknn-toolkit2 publishes no standalone
-- runtime release: at those tags its working tree is ~2.2 GB (examples, Python
-- packages, documents) while the C runtime is three headers and the shared
-- libraries. The files packaged here are byte-identical to
-- rknpu2/runtime/Linux/librknn_api/{include,aarch64/...} at each tag (plus
-- the unchanged Float16.h from rknpu2/examples/3rdparty/fp16) and are served
-- from a runtime-only public repository, tz12323/rknpu2, together with each
-- tag's upstream LICENSE:
--   2.5.0: tag v2.5.0, commit 9db9227b4b15865afa0090dd26f7dcd9bdd38bb1,
--          aarch64 librknnrt.so + librknnmrt.so; librknnrt reports
--          "2.5.0 (74ea630ce8@2026-09-30T09:41:17)".
--   2.3.2: tag v2.3.2, commit 4bf13255ebb2db4d0342f07a53f383ae506622ac,
--          aarch64 librknnrt.so only; librknnrt reports
--          "2.3.2 (429f97ae6b@2025-04-09)".
--
-- Licensing: v2.5.0 LICENSE is the RKNN SDK License and its headers carry
-- Rockchip's ordinary copyright notice; v2.3.2 LICENSE is Rockchip's Copyright
-- Statement and its headers carry the older proprietary notice. Neither is an
-- SPDX licence; the descriptor states LicenseRef-Rockchip-RKNN-License and
-- deploys each archive's LICENSE with the package.
--
-- Platform: Linux aarch64 only. xpm has one entry per system, so the anchor
-- translation unit rejects every other architecture and libc.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "rknn",
    description = "Rockchip RKNN runtime 2.5.0 / 2.3.2 C API SDK (Linux aarch64)",
    licenses    = { "LicenseRef-Rockchip-RKNN-License" },
    repo        = "https://github.com/tz12323/rknpu2",
    type        = "package",
    platform_versions_diverge = true,

    xpm = {
        linux = {
            -- install() links libstdc++/libgcc_s and the glibc compatibility
            -- stubs beside librknnrt.so and sets its RPATH to $ORIGIN.
            deps = { "xim:gcc-runtime@15.1.0", "xim:glibc@2.44.3", "xim:patchelf@0.19.3" },
            -- Both versions stay available. Full commit archive URLs: the
            -- bytes are immutable and the updater audit accepts them as manual
            -- snapshots (the runtime-only repository's tags are published by
            -- hand, and no autoupdate is declared). Each archive was downloaded
            -- twice with the same sha256. No gitcode mcpp-res mirror yet.
            ["2.5.0"] = {
                url = "https://github.com/tz12323/rknpu2/archive/9db9227b4b15865afa0090dd26f7dcd9bdd38bb1.tar.gz",
                sha256 = "7d9a250abca4368ebf3f87c7d797ac087c3592caa5da5d87b9e77d1ecbd17bb0",
            },
            ["2.3.2"] = {
                url = "https://github.com/tz12323/rknpu2/archive/4bf13255ebb2db4d0342f07a53f383ae506622ac.tar.gz",
                sha256 = "c7af64af8d2894528d9564194ee0f78bb5843a15e0a9e57d148ee9e78534a02d",
            },
        },
    },

    mcpp = {
        language      = "c++23",
        import_std    = false,
        include_dirs  = { "rknn/include" },
        license_files = { "rknn/LICENSE" },
        sources       = { "mcpp_generated/sdk.cpp" },
        generated_files = { ["mcpp_generated/sdk.cpp"] = [=[
#include <rknn_api.h>
#include <rknn_custom_op.h>
#include <rknn_matmul_api.h>
static_assert(RKNN_QUERY_SDK_VERSION == 5,
              "RKNN API headers must match the packaged runtime");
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
                link_library_dirs = { "rknn/Linux/aarch64" },
                runtime_search_dirs = { "rknn/Linux/aarch64" },
            },
        },
    },
}

import("xim.libxpkg.pkginfo")
import("xim.libxpkg.log")
import("xim.libxpkg.elfpatch")
import("xim.libxpkg.fs")

local function quote(value)
    return "'" .. value:gsub("'", "'\\''") .. "'"
end

function install()
    local platform = os.host()
    local prefix = pkginfo.install_dir()

    -- The archive's top-level directory is rknpu2-<version> (tags) or
    -- rknpu2-<commit> (commit archives); install it under a fixed name so the
    -- descriptor paths do not depend on how the archive was named.
    local root
    for _, entry in ipairs(fs.list(".")) do
        if os.isdir(entry.name) and entry.name:match("^rknpu2%-.+") then
            root = entry.name
            break
        end
    end
    if not root then
        log.error("compat.rknn: extracted rknpu2-* directory is missing")
        return false
    end
    os.mkdir(prefix)
    os.mv(root, path.join(prefix, "rknn"))

    if platform == "linux" then
        -- Keep the RPATH written below: the host's automatic ELF pass would
        -- stamp the glibc ABI directory onto the library instead.
        if type(elfpatch.skip) == "function" then elfpatch.skip() end
        local directory = path.join(prefix, "rknn", "Linux", "aarch64")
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
        local mrt = path.join(directory, "librknnmrt.so")
        if os.isfile(mrt) then
            os.exec(quote(patchelf) .. " --force-rpath --set-rpath '$ORIGIN' " .. quote(mrt))
        end
    end
    return true
end
