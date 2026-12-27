-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- linenoise, antirez's small line editor with history, completion and hints, built from linenoise.c. It is written
-- against termios, so the package has Linux and macOS releases only.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "linenoise",
    description = "linenoise, a small line editing library with history, completion and hints",
    licenses    = { "BSD-2-Clause" },
    repo        = "https://github.com/antirez/linenoise",
    type        = "package",

    xpm = {
        linux = {
            ["2.0"] = {
                url = {
                    GLOBAL = "https://github.com/antirez/linenoise/archive/refs/tags/2.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/linenoise/releases/download/2.0/linenoise-2.0.tar.gz",
                },
                sha256 = "97ad7d4041e11d7fa395819fd773c1892dea89e5292342378a8345692ce89c29",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx = { ref = "linux" },
    },

    mcpp = {
        language      = "c++23",
        import_std    = false,
        c_standard    = "c11",
        license_files = { "*/LICENSE" },
        include_dirs  = { "*" },
        sources       = { "*/linenoise.c" },
        linux         = { cflags = { "-D_DEFAULT_SOURCE" } },
        targets       = { linenoise = { kind = "lib" } },
        deps          = {},
    },
}
