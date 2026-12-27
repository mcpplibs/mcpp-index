-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.accesskit — AccessKit's C bindings (accesskit-c), prebuilt: a UI
-- describes its tree once and AccessKit serves it to each platform's
-- assistive technology — UI Automation on Windows, NSAccessibility on macOS,
-- AT-SPI on Linux (a screen reader, a magnifier, voice control).
--
-- THE LIBRARY IS RUST, SO ITS RELEASE IS THE ARTIFACT, AND A BINARY IS NOT
-- THIS PACKAGE'S TO CARRY: it binds `xim:accesskit`, upstream's release
-- archive with the header and a static library for every platform it
-- supports. This package's download is the license. It exposes the header and
-- links the static library of the host's platform, with the system libraries
-- upstream's own `accesskit-config.cmake` names for each.
--
-- WHAT IS NOT COVERED: upstream ships no Linux arm64 build, and this version
-- links macOS arm64 and Windows x86_64 (the x86_64 Mac and arm64 Windows
-- libraries are in the archive too, but the index states one library path per
-- platform). A consumer that wants AccessKit there gates its use by platform.
--
-- install() places the payload's `include/` and `lib/` under
-- `accesskit-c-0.23.1/`, the archive's own wrap layer; mcpp rewrites a
-- relative `-L` to the package's own directory.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "accesskit",
    description = "AccessKit C bindings (prebuilt static library): one accessibility tree served to UIA, NSAccessibility and AT-SPI",
    licenses    = {"MIT", "Apache-2.0"},
    repo        = "https://github.com/AccessKit/accesskit-c",
    type        = "package",

    -- A new release is a new pin of mwrap, and a new xim:accesskit entry first;
    -- the library paths below name the archive's versioned wrap layer, so its
    -- candidate build says when they need the new version too.
    xpm = {
        linux = {
            deps = { "xim:accesskit@0.23.1" },
            ["0.23.1"] = {
                url    = {
                    GLOBAL = "https://raw.githubusercontent.com/AccessKit/accesskit-c/0.23.1/LICENSE-MIT",
                    CN = "https://gitcode.com/mcpp-res/accesskit/releases/download/0.23.1/accesskit-0.23.1-LICENSE-MIT",
                },
                sha256 = "23f18e03dc49df91622fe2a76176497404e46ced8a715d9d2b67a7446571cca3",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                -- 2: the binaries moved to xim:accesskit@0.23.1; this package binds it and downloads the license.
                revision = 2,
            },
            ["latest"] = { ref = "0.23.1" },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language     = "c++23",
        import_std   = false,
        c_standard   = "c11",
        include_dirs = { "*/include" },
        generated_files = {
            ["mcpp_generated/accesskit_anchor.c"] = "int mcpp_compat_accesskit_anchor(void) { return 0; }\n",
        },
        sources = { "mcpp_generated/accesskit_anchor.c" },
        targets = { ["accesskit"] = { kind = "lib" } },
        deps    = {},
        -- The static library and what upstream's accesskit-config.cmake links beside it.
        linux = {
            ldflags = { "-Laccesskit-c-0.23.1/lib/linux/x86_64/static", "-l:libaccesskit.a", "-static-libgcc", "-lm" },
        },
        macosx = {
            ldflags = { "-Laccesskit-c-0.23.1/lib/macos/arm64/static", "-laccesskit",
                        "-framework", "AppKit", "-framework", "Foundation", "-framework", "CoreFoundation", "-lobjc", "-lc++" },
        },
        windows = {
            runtime = {
                link_library_dirs = { "accesskit-c-0.23.1/lib/windows/x86_64/msvc/static" },
                libraries = { "accesskit", "bcrypt", "ntdll", "propsys", "runtimeobject", "uiautomationcore", "userenv", "ws2_32" },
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
    local sdk = pkginfo.dep_install_dir("xim:accesskit", "0.23.1")
    if not sdk or not os.isfile(path.join(sdk, "include", "accesskit.h")) then
        log.error("compat.accesskit: the declared xim:accesskit@0.23.1 is not installed (%s)", tostring(sdk))
        return false
    end
    local prefix = pkginfo.install_dir()
    os.mkdir(prefix)
    local root = path.join(prefix, "accesskit-c-0.23.1")
    os.mkdir(root)
    for _, name in ipairs({ "include", "lib" }) do
        local from, to = path.join(sdk, name), path.join(root, name)
        os.tryrm(to)
        if os.host() == "windows" then
            os.cp(from, to)            -- a symlink needs a privilege Windows does not grant by default
        else
            os.exec("ln -sfn " .. quote(from) .. " " .. quote(to))
        end
    end
    return true
end
