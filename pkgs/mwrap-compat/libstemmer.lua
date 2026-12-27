-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.libstemmer — the Snowball stemming algorithms 3.2.1, the C distribution libstemmer_c (BSD-3-Clause).
-- The distribution ships the generated C of every algorithm; the list is its mkinc.mak (UTF-8 and the other
-- character sets), so no Snowball compiler runs in a build.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "libstemmer",
    description = "Snowball stemming algorithms for many languages, C library (static)",
    licenses    = { "BSD-3-Clause" },
    repo        = "https://github.com/snowballstem/snowball",
    type        = "package",

    xpm = {
        linux = {
            ["3.2.1"] = {
                url = {
                    GLOBAL = "https://snowballstem.org/dist/libstemmer_c-3.2.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/libstemmer/releases/download/3.2.1/libstemmer-3.2.1.tar.gz",
                },
                sha256 = "15f082325f4a9aa5402eaa4af4a97edcac2b5afe96267dde42797de3fc2949e3",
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
        license_files = { "*/COPYING" },
        include_dirs  = { "*/include" },
        sources       = {
            "*/libstemmer/libstemmer.c",
            "*/runtime/api.c",
            "*/runtime/snowball_runtime.c",
            "*/src_c/stem_*.c",
        },
        targets       = { stemmer = { kind = "lib" } },
        deps          = {},
    },
}
