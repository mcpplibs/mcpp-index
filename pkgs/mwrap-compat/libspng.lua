-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.libspng — Simple PNG decoding and encoding C library using compat.zlib (BSD-2-Clause).
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "libspng",
    description = "Simple, modern libpng alternative for decoding and encoding PNG images",
    licenses    = { "BSD-2-Clause" },
    repo        = "https://github.com/randy408/libspng",
    type        = "package",

    xpm = {
        linux = {
            ["0.7.4"] = {
                url = {
                    GLOBAL = "https://github.com/randy408/libspng/archive/refs/tags/v0.7.4.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/libspng/releases/download/0.7.4/libspng-0.7.4.tar.gz",
                },
                sha256 = "47ec02be6c0a6323044600a9221b049f63e1953faf816903e7383d4dc4234487",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language      = "c++23",
        import_std    = false,
        c_standard    = "c11",
        license_files = { "*/LICENSE" },
        include_dirs  = { "*/spng" },
        sources       = { "*/spng/spng.c" },
        cflags        = { "-DSPNG_STATIC" },
        features = {
            ["default"] = { implies = { "static" } },
            ["static"]  = { defines = { "SPNG_STATIC" } },
        },
        targets       = { spng = { kind = "lib" } },
        deps          = { ["compat.zlib"] = "^1.3.2" },
        linux = {
            ldflags = { "-lm" },
        },
    },
}
