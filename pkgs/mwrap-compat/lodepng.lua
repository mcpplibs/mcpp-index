-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.lodepng — LodePNG encoder and decoder for PNG images (Zlib).
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "lodepng",
    description = "PNG image encoder and decoder in C and C++ with zero external dependencies",
    licenses    = { "Zlib" },
    repo        = "https://github.com/lvandeve/lodepng",
    type        = "package",

    xpm = {
        linux = {
            ["2026.12.9"] = {
                url = {
                    GLOBAL = "https://github.com/lvandeve/lodepng/archive/95678a980e3f3d5633fa4a58a8d3e7b3854d64ee.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/lodepng/releases/download/2026.12.9/lodepng-2026.12.9.tar.gz",
                },
                sha256 = "3a02f2598876d9e668f3db08dd053eb7f98a1811d72fb9aac39537079d423d33",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language      = "c++23",
        import_std    = false,
        license_files = { "*/LICENSE" },
        include_dirs  = { "*" },
        sources       = { "*/lodepng.cpp" },
        targets       = { lodepng = { kind = "lib" } },
        deps          = {},
        windows = {
            cflags = { "-D_CRT_SECURE_NO_WARNINGS" },
        },
    },
}
