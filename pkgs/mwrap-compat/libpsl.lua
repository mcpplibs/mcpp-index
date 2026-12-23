-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.libpsl — libpsl 0.23.3, the Public Suffix List library (MIT; BSD-3-Clause lookup code from Chromium).
-- The list is compiled in: the release ships src/suffixes_dafsa.h, generated from its list/public_suffix_list.dat
-- (MPL-2.0), so no python runs in a build. No IDNA runtime (upstream's --disable-runtime): libidn2 and ICU are
-- not dependencies, and the library's own punycode code serves names loaded from a file.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "libpsl",
    description = "Public Suffix List library with the list built in, C (static)",
    licenses    = { "MIT", "BSD-3-Clause", "MPL-2.0" },
    repo        = "https://github.com/rockdaboot/libpsl",
    type        = "package",

    xpm = {
        linux = {
            ["0.23.3"] = {
                url = {
                    GLOBAL = "https://github.com/rockdaboot/libpsl/releases/download/0.23.3/libpsl-0.23.3.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/libpsl/releases/download/0.23.3/libpsl-0.23.3.tar.gz",
                },
                sha256 = "93941f85a1e7bd593fa94f299233cb5dfc91cd144fd9a78a6ceb75001c5b03be",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language             = "c++23",
        import_std           = false,
        c_standard           = "c99",
        license_files        = { "*/LICENSE", "*/src/LICENSE.chromium" },
        include_dirs         = { "*/include", "mcpp_generated/config" },
        private_include_dirs = { "mcpp_generated/config" },
        generated_files      = {
            ["mcpp_generated/config/config.h"] = [==[
#ifndef MCPP_LIBPSL_CONFIG_H
#define MCPP_LIBPSL_CONFIG_H
/* The built-in list, from src/suffixes_dafsa.h of the release. */
#define ENABLE_BUILTIN 1
#define PACKAGE_VERSION "0.23.3"
#endif
]==],
        },
        cflags               = { "-DHAVE_CONFIG_H=1", "-DBUILDING_PSL", "-DPSL_STATIC" },
        sources              = {
            "*/src/lookup_string_in_fixed_set.c",
            "*/src/psl.c",
        },
        linux                = {
            cflags = { "-D_DEFAULT_SOURCE" },
        },
        windows              = {
            cflags = { "-D_CRT_SECURE_NO_WARNINGS", "-D_CRT_NONSTDC_NO_DEPRECATE" },
        },
        -- PSL_STATIC is the consumer's too: without it <libpsl.h> declares every function __declspec(dllimport).
        features             = {
            ["default"]   = { implies = { "staticlib" } },
            ["staticlib"] = { defines = { "PSL_STATIC" } },
        },
        targets              = { psl = { kind = "lib" } },
        deps                 = {},
    },
}
