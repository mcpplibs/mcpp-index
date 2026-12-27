-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- compat.open62541 -- open62541 1.5.11, the OPC UA client and server (MPL-2.0), from the single-file amalgamation
-- upstream publishes as release assets: open62541.c here, open62541.h from compat.open62541-header.
--
-- The amalgamation carries upstream's configuration of that build, which the header states: the full namespace zero,
-- subscriptions, events, method calls, historizing, PubSub, JSON and XML encoding, discovery, multithreading
-- (UA_MULTITHREADING 100) and encryption with mbedTLS (compat.mbedtls), and the POSIX architecture. It has no Windows
-- sources, so there is no Windows release of this package.
--
-- The asset is a bare file, so install() only puts it under src/.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "open62541",
    description = "open62541: OPC UA client and server, with mbedTLS encryption (static)",
    licenses    = { "MPL-2.0" },
    repo        = "https://github.com/open62541/open62541",
    type        = "package",

    xpm = {
        linux = {
            ["1.5.11"] = {
                url    = {
                    GLOBAL = "https://github.com/open62541/open62541/releases/download/v1.5.11/open62541.c",
                    CN     = "https://gitcode.com/mcpp-res/open62541/releases/download/1.5.11/open62541-1.5.11.c",
                },
                sha256 = "e26f7fd469ccac711a04b664ebacfb3664e41df725747c1d50e87b645c7c8e70",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx = { ref = "linux" },
    },

    mcpp = {
        language   = "c++23",
        import_std = false,
        c_standard = "c99",
        sources    = { "src/open62541.c" },
        targets    = { open62541 = { kind = "lib" } },
        deps       = {
            ["compat.open62541-header"] = "=1.5.11",
            ["compat.mbedtls"]          = "^3.6.8",
        },
        -- The namespace zero of the amalgamation is some 10 000 static functions, each called once. Clang inlines
        -- them all into one function and then takes more than 20 minutes to optimize it; without that inlining,
        -- under 5 minutes.
        cflags     = { "-fno-inline-functions" },
        -- upstream's switch for language bindings, which cannot call a header's `static inline` function: the
        -- UA_INLINABLE helpers (UA_Int32_init, UA_NODEID_NUMERIC ...) are functions of the library. The define is a
        -- feature so that programs that include the header see it too.
        features   = {
            ["default"]          = { implies = { "inlinable-export" } },
            ["inlinable-export"] = { defines = { "UA_ENABLE_INLINABLE_EXPORT" } },
        },
        linux      = { ldflags = { "-pthread", "-lm" } },
        macosx     = { cflags = { "-D_DARWIN_C_SOURCE" } },
    },
}

import("xim.libxpkg.pkginfo")

function install()
    local src = path.join(pkginfo.install_dir(), "src")
    os.mkdir(pkginfo.install_dir())
    os.mkdir(src)
    os.cp(pkginfo.install_file(), path.join(src, "open62541.c"))
    return os.isfile(path.join(src, "open62541.c"))
end
