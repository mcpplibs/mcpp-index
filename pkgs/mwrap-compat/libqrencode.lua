-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.libqrencode — libqrencode 4.1.1, a QR Code and Micro QR Code encoder (LGPL-2.1-or-later).
-- The sources are QRENCODE_SRCS of CMakeLists.txt (the qrencode tool, which needs libpng, is not built);
-- config.h is written here with what that file passes as definitions.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "libqrencode",
    description = "QR Code and Micro QR Code encoder, C library (static)",
    licenses    = { "LGPL-2.1-or-later" },
    repo        = "https://github.com/fukuchi/libqrencode",
    type        = "package",

    xpm = {
        linux = {
            ["4.1.1"] = {
                url = {
                    GLOBAL = "https://github.com/fukuchi/libqrencode/archive/refs/tags/v4.1.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/libqrencode/releases/download/4.1.1/libqrencode-4.1.1.tar.gz",
                },
                sha256 = "5385bc1b8c2f20f3b91d258bf8ccc8cf62023935df2d2676b5b67049f31a049c",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language        = "c++23",
        import_std      = false,
        c_standard      = "c99",
        license_files   = { "*/COPYING" },
        -- Consumers see the public headers alone (mcpp_generated/public); the other directories are the build's own.
        include_dirs         = { "mcpp_generated/public", "*" },
        private_include_dirs = { "*" },
        cflags          = { "-DHAVE_CONFIG_H=1" },
        generated_files = {
            ["mcpp_generated/public/qrencode.h"] = '#include "../../libqrencode-4.1.1/qrencode.h"\n',
            ["mcpp_generated/config/config.h"] = [==[
#ifndef MCPP_LIBQRENCODE_CONFIG_H
#define MCPP_LIBQRENCODE_CONFIG_H
#define MAJOR_VERSION 4
#define MINOR_VERSION 1
#define MICRO_VERSION 1
#define VERSION "4.1.1"
#define STATIC_IN_RELEASE static
#define HAVE_STRDUP 1
/* The Reed-Solomon tables are built on first use under a mutex, as upstream does where there are POSIX
   threads; on Windows upstream builds without it, and encoding is then not thread-safe. */
#if !defined(_WIN32)
#define HAVE_LIBPTHREAD 1
#endif
#endif
]==],
        },
        sources         = {
            "*/bitstream.c",
            "*/mask.c",
            "*/mmask.c",
            "*/mqrspec.c",
            "*/qrencode.c",
            "*/qrinput.c",
            "*/qrspec.c",
            "*/rsecc.c",
            "*/split.c",
        },
        linux           = {
            include_dirs         = { "mcpp_generated/config" },
            private_include_dirs = { "mcpp_generated/config" },
            cflags               = { "-D_DEFAULT_SOURCE" },
            ldflags              = { "-lpthread" },
        },
        macosx          = {
            include_dirs         = { "mcpp_generated/config" },
            private_include_dirs = { "mcpp_generated/config" },
        },
        windows         = {
            include_dirs         = { "mcpp_generated/config" },
            private_include_dirs = { "mcpp_generated/config" },
            cflags               = { "-D_CRT_SECURE_NO_WARNINGS", "-D_CRT_NONSTDC_NO_DEPRECATE" },
        },
        targets         = { qrencode = { kind = "lib" } },
        deps            = {},
    },
}
