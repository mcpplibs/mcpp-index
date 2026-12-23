-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.inih — inih r63, the INI file parser in C (BSD-3-Clause): ini.c with upstream's default
-- configuration (multi-line values, a UTF-8 BOM, inline ';' comments, a 200 byte line on the stack).
-- The C++ class INIReader of the same repository is not part of this package.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "inih",
    description = "Simple .INI file parser in C (static)",
    licenses    = { "BSD-3-Clause" },
    repo        = "https://github.com/benhoyt/inih",
    type        = "package",

    xpm = {
        linux = {
            ["63"] = {
                url    = {
                    GLOBAL = "https://github.com/benhoyt/inih/archive/refs/tags/r63.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/inih/releases/download/63/inih-63.tar.gz",
                },
                sha256 = "5d7967de62c5bfdc4f9f5ab06ce44c9e498bae021c7dac5792c0696e76aa9963",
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
        license_files = { "*/LICENSE.txt" },
        include_dirs  = { "*" },
        sources       = { "*/ini.c" },
        targets       = { ["inih"] = { kind = "lib" } },
        deps          = {},
        -- mcpp does not pass c_standard to cl.exe.
        target_cfg    = { ["cfg(compiler = \"msvc\")"] = { cflags = { "/std:c17" } } },

        windows = {
            cflags = { "-D_CRT_SECURE_NO_WARNINGS" },
        },
    },
}
