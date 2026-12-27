-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.kcp — KCP 2.1.1, a reliable ARQ protocol over an unreliable datagram transport (MIT). One C file,
-- ikcp.c: no sockets and no clock of its own, the program sends the packets and passes the time.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "kcp",
    description = "KCP, a fast ARQ protocol over UDP or any datagram transport (static)",
    licenses    = { "MIT" },
    repo        = "https://github.com/skywind3000/kcp",
    type        = "package",

    xpm = {
        linux = {
            ["2.1.1"] = {
                url    = {
                    GLOBAL = "https://github.com/skywind3000/kcp/archive/refs/tags/2.1.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/kcp/releases/download/2.1.1/kcp-2.1.1.tar.gz",
                },
                sha256 = "54d3c80928d206529f67cba6f96f2c98007182b46e3112819b200d914f96e425",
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
        license_files = { "*/LICENSE" },
        include_dirs  = { "*" },
        sources       = { "*/ikcp.c" },
        targets       = { ["kcp"] = { kind = "lib" } },
        deps          = {},
        -- mcpp does not pass c_standard to cl.exe.
        target_cfg    = { ["cfg(compiler = \"msvc\")"] = { cflags = { "/std:c17" } } },

        windows = {
            cflags = { "-D_CRT_SECURE_NO_WARNINGS" },
        },
    },
}
