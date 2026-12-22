-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.md4c — MD4C Markdown parser for C.
-- Single-source ANSI C library, no dependencies.
-- EUI-NEO uses this for Markdown rendering via `#include "md4c.h"`.
--
-- All `mcpp` paths are GLOBS relative to the verdir; the leading `*/`
-- absorbs the GitHub tarball's `md4c-release-0.5.3/` / `md4c-0.6.0/` wrap layer.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "md4c",
    description = "MD4C — Markdown parser for C",
    licenses    = {"MIT"},
    repo        = "https://github.com/mity/md4c",
    type        = "package",

    xpm = {
        linux = {
            ["0.5.3"] = {
                url = {
                    GLOBAL = "https://github.com/mity/md4c/archive/refs/tags/release-0.5.3.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/md4c/releases/download/0.5.3/md4c-0.5.3.tar.gz",
                },
                sha256 = "353c346f376b87c954a13f3415ede2d51264cc61dc5abcd38ff1d2aa0d059b9e",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
            ["0.6.0"] = {
                url    = {
                    GLOBAL = "https://github.com/mity/md4c/archive/refs/tags/v0.6.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/md4c/releases/download/0.6.0/md4c-0.6.0.tar.gz",
                },
                sha256 = "4d151298125a81da3b2efa2e0eed8bdb7a9318569804e4fa4d7a2375ab83ef70",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language     = "c++23",
        import_std   = false,
        c_standard   = "c99",
        include_dirs = { "*/src" },
        sources      = { "*/src/md4c.c" },
        features     = {
            -- md4c-html, upstream's second library: the HTML renderer over the parser.
            ["html"] = { sources = { "*/src/md4c-html.c", "*/src/entity.c" } },
        },
        targets      = { ["md4c"] = { kind = "lib" } },
        deps         = {},
    },
}
