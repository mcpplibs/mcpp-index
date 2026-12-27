-- compat.pdfium — PDFium, Chromium's PDF rendering library (C API), bound to the ecosystem's xim:pdfium.
--
-- Upstream PDFium publishes no release archive: it builds only inside a Chromium checkout (GN, depot_tools).
-- xim:pdfium is bblanchon/pdfium-binaries' build of a tagged Chromium milestone — Linux x86_64, macOS arm64,
-- Windows x64. This package holds no binaries: it declares that payload and exposes it from its own directory
-- (include/, lib/, bin/, LICENSE, licenses/). Its own download is the license of that build.
--
-- A new version needs the xim recipe first, so there is no extensions.autoupdate.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "pdfium",
    description = "PDFium — Chromium PDF rendering and manipulation C library, Chromium 160.0.8165.0 (binds xim:pdfium)",
    licenses    = { "BSD-3-Clause", "Apache-2.0" },
    repo        = "https://pdfium.googlesource.com/pdfium/",
    type        = "package",

    xpm = {
        linux = {
            deps = { "xim:pdfium@8165" },
            ["8165"] = {
                url = {
                    GLOBAL = "https://raw.githubusercontent.com/bblanchon/pdfium-binaries/chromium/8165/LICENSE",
                    CN = "https://gitcode.com/mcpp-res/pdfium/releases/download/8165/pdfium-8165-LICENSE",
                },
                sha256 = "493abc10084b58f97dce3fac1654624e1a25788f17180fe8925786c266cd2416",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                -- 2: the binaries moved to xim:pdfium@8165; this package binds it and downloads the license.
                revision = 2,
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language      = "c++23",
        import_std    = false,
        c_standard    = "c11",
        include_dirs  = { "include", "include/cpp" },
        license_files = { "LICENSE", "licenses/*" },

        generated_files = {
            ["mcpp_generated/pdfium_anchor.c"] = [=[
#include <stdlib.h>
#include <fpdfview.h>
#if defined(__APPLE__)
#if !defined(__aarch64__) && !defined(_M_ARM64)
#error "compat.pdfium supplies macOS arm64 only"
#endif
#elif !defined(__x86_64__) && !defined(_M_X64)
#error "compat.pdfium supplies Linux/Windows x86_64 only"
#endif
#if defined(__linux__) && !defined(__GLIBC__)
#error "compat.pdfium Linux prebuilt requires glibc"
#endif
#if defined(_WIN32) && !defined(_MSC_VER)
#error "compat.pdfium Windows prebuilt requires the MSVC ABI"
#endif
int mcpp_compat_pdfium_anchor(void) { return 0; }
]=],
        },
        sources = { "mcpp_generated/pdfium_anchor.c" },
        targets = { ["pdfium"] = { kind = "lib" } },
        deps    = {},

        linux = {
            runtime = {
                libraries           = { "pdfium" },
                link_library_dirs   = { "lib" },
                runtime_search_dirs = { "lib" },
            },
        },
        macosx = {
            ldflags = { "-Wl,-rpath,@loader_path" },
            runtime = {
                libraries           = { "pdfium" },
                link_library_dirs   = { "lib" },
                runtime_search_dirs = { "lib" },
            },
        },
        windows = {
            runtime = {
                -- mcpp anchors library entries with an extension/path to package.root
                -- and passes them verbatim to the linker; pass the actual import lib.
                libraries           = { "lib/pdfium.dll.lib" },
                link_library_dirs   = { "lib" },
                runtime_search_dirs = { "bin" },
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
    local sdk = pkginfo.dep_install_dir("xim:pdfium", "8165")
    if not sdk or not os.isfile(path.join(sdk, "include", "fpdfview.h")) then
        log.error("compat.pdfium: the declared xim:pdfium@8165 is not installed (%s)", tostring(sdk))
        return false
    end
    local prefix = pkginfo.install_dir()
    os.mkdir(prefix)
    local names = { "include", "lib", "LICENSE", "licenses" }
    if os.host() == "windows" then names[#names + 1] = "bin" end
    for _, name in ipairs(names) do
        if not place(path.join(sdk, name), path.join(prefix, name)) then return false end
    end
    return true
end
