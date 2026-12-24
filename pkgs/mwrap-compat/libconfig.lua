-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- libconfig, structured configuration files: the C library of upstream's CMakeLists, without the C++ wrapper.
-- grammar.c and scanner.c are the ones upstream commits, so no bison or flex runs. libconfig.h chooses
-- dllimport on Windows unless LIBCONFIG_STATIC is defined: the libconfig.h of include_dirs defines it and
-- includes upstream's, which also keeps the library's internal headers (util.h, strbuf.h, ...) off a consumer's
-- include path.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "libconfig",
    description = "libconfig 1.8.3, structured configuration files (static, C library)",
    licenses    = { "LGPL-2.1-or-later" },
    repo        = "https://github.com/hyperrealm/libconfig",
    type        = "package",

    xpm = {
        linux = {
            ["1.8.3"] = {
                url = {
                    GLOBAL = "https://github.com/hyperrealm/libconfig/archive/refs/tags/v1.8.3.tar.gz",
                    CN = "https://gitcode.com/mcpp-res-1/libconfig/releases/download/1.8.3/libconfig-1.8.3.tar.gz",
                },
                sha256 = "683f723d647befcdb36e1a4a61a83ae8c89dc7959ca872a7407b6c8152104162",
                -- 1: added CN mirror (gitcode mcpp-res-1); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language        = "c++23",
        import_std      = false,
        c_standard      = "c11",
        license_files   = { "*/COPYING.LIB" },
        include_dirs    = { "mcpp_generated/include" },
        cflags          = { "-DLIBCONFIG_STATIC" },
        sources         = {
            "*/lib/grammar.c",
            "*/lib/libconfig.c",
            "*/lib/scanctx.c",
            "*/lib/scanner.c",
            "*/lib/strbuf.c",
            "*/lib/strvec.c",
            "*/lib/util.c",
            "*/lib/wincompat.c",
        },
        generated_files = {
            ["mcpp_generated/include/libconfig.h"] = [==[
#ifndef MWRAP_LIBCONFIG_FORWARD_H
#define MWRAP_LIBCONFIG_FORWARD_H
#ifndef LIBCONFIG_STATIC
#define LIBCONFIG_STATIC
#endif
#include "../../libconfig-1.8.3/lib/libconfig.h"
#endif
]==],
        },
        -- What upstream's configure step finds in glibc, musl and macOS's libSystem.
        linux           = {
            cflags  = { "-D_DEFAULT_SOURCE", "-DHAVE_USELOCALE", "-DHAVE_NEWLOCALE", "-DHAVE_FREELOCALE" },
            ldflags = { "-lm" },
        },
        macosx          = { cflags = { "-DHAVE_USELOCALE", "-DHAVE_NEWLOCALE", "-DHAVE_FREELOCALE" } },
        windows         = {
            cflags  = { "-D_CRT_SECURE_NO_DEPRECATE", "-DYY_NO_UNISTD_H", "-DYY_USE_CONST" },
            runtime = { libraries = { "shlwapi" } },
        },
        targets         = { config = { kind = "lib" } },
        deps            = {},
    },
}
