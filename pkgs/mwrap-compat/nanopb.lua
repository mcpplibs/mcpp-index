-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.nanopb — the runtime of nanopb 0.4.9.3, Protocol Buffers for C with static memory (Zlib): pb_common.c,
-- pb_encode.c and pb_decode.c with upstream's default options (no PB_ENABLE_MALLOC, 64-bit fields, error
-- messages, 16-bit field tags). The code generator is a Python program and is not part of the package.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "nanopb",
    description = "nanopb runtime: Protocol Buffers encoding and decoding in C with static memory (static)",
    licenses    = { "Zlib" },
    repo        = "https://github.com/nanopb/nanopb",
    type        = "package",

    xpm = {
        linux = {
            ["0.4.9.3"] = {
                url    = {
                    GLOBAL = "https://github.com/nanopb/nanopb/archive/refs/tags/nanopb-0.4.9.3.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/nanopb/releases/download/0.4.9.3/nanopb-0.4.9.3.tar.gz",
                },
                sha256 = "968f7cb9690b7a22fd89ce7694628a6863d48b31c75aa93163f4818670bec19a",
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
        sources       = {
            "*/pb_common.c",
            "*/pb_decode.c",
            "*/pb_encode.c",
        },
        targets       = { ["nanopb"] = { kind = "lib" } },
        deps          = {},
        -- mcpp does not pass c_standard to cl.exe.
        target_cfg    = { ["cfg(compiler = \"msvc\")"] = { cflags = { "/std:c17" } } },
    },
}
