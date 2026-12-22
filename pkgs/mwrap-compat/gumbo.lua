-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.gumbo — Google gumbo-parser 0.10.1 HTML5 parser (Apache-2.0, 11 C99 files, zero deps).
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "gumbo",
    description = "Pure-C99 HTML5 parsing library (Google gumbo-parser, archived at 0.10.1)",
    licenses    = { "Apache-2.0" },
    repo        = "https://github.com/google/gumbo-parser",
    type        = "package",

    xpm = {
        linux = {
            ["0.10.1"] = {
                url = {
                    GLOBAL = "https://github.com/google/gumbo-parser/archive/refs/tags/v0.10.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/gumbo/releases/download/0.10.1/gumbo-0.10.1.tar.gz",
                },
                sha256 = "28463053d44a5dfbc4b77bcf49c8cee119338ffa636cc17fc3378421d714efad",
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
        -- Consumers get the public header alone: upstream's src/ also holds utf8.h, error.h, util.h and other internal
        -- headers whose names would shadow other headers.
        include_dirs  = { "mcpp_generated" },
        generated_files = {
            ["mcpp_generated/gumbo.h"] = [==[
#include "../gumbo-parser-0.10.1/src/gumbo.h"
]==],
        },

        sources = {
            "*/src/attribute.c",
            "*/src/char_ref.c",
            "*/src/error.c",
            "*/src/parser.c",
            "*/src/string_buffer.c",
            "*/src/string_piece.c",
            "*/src/tag.c",
            "*/src/tokenizer.c",
            "*/src/utf8.c",
            "*/src/util.c",
            "*/src/vector.c",
        },

        linux = {
            include_dirs         = { "*/src" },
            private_include_dirs = { "*/src" },
            cflags = { "-D_POSIX_C_SOURCE=200809L", "-fPIC" },
        },
        macosx = {
            include_dirs         = { "*/src" },
            private_include_dirs = { "*/src" },
        },
        windows = {
            include_dirs         = { "*/src", "*/visualc/include" },
            private_include_dirs = { "*/src", "*/visualc/include" },
            cflags               = { "-D_CRT_SECURE_NO_WARNINGS" },
        },

        targets = { gumbo = { kind = "lib" } },
        deps    = {},
    },
}
