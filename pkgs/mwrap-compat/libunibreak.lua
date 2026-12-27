-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.libunibreak — libunibreak 8.0.1, line, word and grapheme cluster breaking (UAX #14 and #29) (Zlib).
-- The sources are libunibreak_la_SOURCES of src/Makefile.am; the Unicode tables are C files of the release.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "libunibreak",
    description = "Line breaking (UAX #14) and word and grapheme cluster breaking (UAX #29) in C (static)",
    licenses    = { "Zlib" },
    repo        = "https://github.com/adah1972/libunibreak",
    type        = "package",

    xpm = {
        linux = {
            ["8.0.1"] = {
                url = {
                    GLOBAL = "https://github.com/adah1972/libunibreak/releases/download/libunibreak_8_0_1/libunibreak-8.0.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/libunibreak/releases/download/8.0.1/libunibreak-8.0.1.tar.gz",
                },
                sha256 = "ac0dcc96c395bc86ff7f86f6b91d8b45bc8c39db775f3f1e73f947a11520737b",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language      = "c++23",
        import_std    = false,
        c_standard    = "c99",
        license_files = { "*/LICENCE" },
        include_dirs  = { "*/src" },
        sources       = {
            "*/src/eastasianwidthdef.c",
            "*/src/emojidef.c",
            "*/src/graphemebreak.c",
            "*/src/linebreak.c",
            "*/src/linebreakdata.c",
            "*/src/linebreakdef.c",
            "*/src/unibreakbase.c",
            "*/src/unibreakdef.c",
            "*/src/wordbreak.c",
        },
        targets       = { unibreak = { kind = "lib" } },
        deps          = {},
    },
}
