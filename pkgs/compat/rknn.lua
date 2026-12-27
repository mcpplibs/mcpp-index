-- compat.rknn -- Rockchip's RKNN NPU runtime (Linux aarch64), bound to airockchip:rknn-runtime.
--
-- Rockchip publishes librknnrt as a binary only. airockchip:rknn-runtime holds Rockchip's own files at the
-- commit of each release. This package holds no binaries: it declares that payload and exposes it from its
-- own directory (include/, lib/, LICENSE). Its own download is Rockchip's licence of that release.
--
-- A new version needs the xim recipe first, so there is no extensions.autoupdate.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "rknn",
    description = "Rockchip RKNN NPU runtime 2.5.0 / 2.3.2 C API, Linux aarch64 (binds airockchip:rknn-runtime)",
    licenses    = { "LicenseRef-Rockchip-RKNN-License" },
    repo        = "https://github.com/airockchip/rknn-toolkit2",
    type        = "package",
    platform_versions_diverge = true,

    xpm = {
        linux = {
            ["2.5.0"] = {
                deps = { "airockchip:rknn-runtime@2.5.0" },
                min_client = "2026.12.14.1",
                url    = "https://raw.githubusercontent.com/airockchip/rknn-toolkit2/2c723177a94fac65cbc036d722907ddbc91980cf/LICENSE",
                sha256 = "d005b4a9a787ac1023fc7d353d9f263047e892b4edb9207303915e4a29b93c8e",
            },
            ["2.3.2"] = {
                deps = { "airockchip:rknn-runtime@2.3.2" },
                min_client = "2026.12.14.1",
                url    = "https://raw.githubusercontent.com/airockchip/rknn-toolkit2/42aa1d426c0a9e0869b6374edba009f7208a1926/LICENSE",
                sha256 = "d846f57d942c7dfdca7b8b54f9e8bb39e1e226790dc4f5ee205d6fd678961720",
            },
        },
    },

    mcpp = {
        language      = "c++23",
        import_std    = false,
        include_dirs  = { "include" },
        license_files = { "LICENSE" },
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

        linux = {
            requires = { "mcpp:c-abi=glibc" },
            runtime = {
                libraries = { "rknnrt" },
                link_library_dirs = { "lib" },
                runtime_search_dirs = { "lib" },
            },
        },
    },
}

import("xim.libxpkg.pkginfo")
import("xim.libxpkg.log")

local function quote(value)
    return "'" .. tostring(value):gsub("'", "'\\''") .. "'"
end

function install()
    local version = pkginfo.version()
    local sdk = pkginfo.dep_install_dir("airockchip:rknn-runtime", version)
    if not sdk or not os.isfile(path.join(sdk, "include", "rknn_api.h")) then
        log.error("compat.rknn: the declared airockchip:rknn-runtime@%s is not installed (%s)", version, tostring(sdk))
        return false
    end
    local prefix = pkginfo.install_dir()
    os.mkdir(prefix)
    for _, name in ipairs({ "include", "lib", "LICENSE" }) do
        local to = path.join(prefix, name)
        os.tryrm(to)
        os.exec("ln -sfn " .. quote(path.join(sdk, name)) .. " " .. quote(to))
    end
    return true
end
