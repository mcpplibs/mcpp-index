-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.rtm — Realtime Math (RTM), the header-only math library ACL is built on, MIT.
--
-- Shape B (header-only): the headers are exposed and a trivial anchor TU gives the package a library.
-- The default feature defines RTM_NO_INTRINSICS so every translation unit that includes the headers
-- agrees on the scalar implementation.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "rtm",
    description = "Realtime Math (RTM) — header-only math library for games and animation",
    licenses    = {"MIT"},
    repo        = "https://github.com/nfrechette/rtm",
    type        = "package",

    xpm = {
        linux = {
            ["2.2.0"] = {
                url = {
                    GLOBAL = "https://github.com/nfrechette/rtm/archive/refs/tags/v2.2.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/rtm/releases/download/2.2.0/rtm-2.2.0.tar.gz",
                },
                sha256 = "e627c46de1895b78eee63612ce4e5ade3af28e040edab6ec6f6521366b4e8b9b",
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language     = "c++23",
        import_std   = false,
        include_dirs = { "*/includes" },
        generated_files = {
            ["mcpp_generated/rtm_anchor.c"] = "int mcpp_compat_rtm_anchor(void) { return 0; }\n",
        },
        sources      = { "mcpp_generated/rtm_anchor.c" },
        targets      = { ["rtm"] = { kind = "lib" } },
        deps         = { },
        features     = {
            ["default"]      = { implies = { "no-intrinsics" } },
            ["no-intrinsics"] = { defines = { "RTM_NO_INTRINSICS" } },
        },
    },
}
