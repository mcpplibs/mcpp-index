-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.xkbcommon-headers — the headers of libxkbcommon, for a program that opens the library where it runs.
-- `freedesktop.libxkbcommon` gives the library itself.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "xkbcommon-headers",
    description = "The headers of libxkbcommon, with nothing to link",
    licenses    = {"MIT"},
    repo        = "https://github.com/xkbcommon/libxkbcommon",
    type        = "package",

    xpm = {
        linux = {
            ["1.13.2"] = {
                url    = "https://github.com/xkbcommon/libxkbcommon/archive/refs/tags/xkbcommon-1.13.2.tar.gz",
                sha256 = "acc4d5f7c3cbba5f9f8d08d8bdbeede84ecede46792f47929aa9321873385528",
            },
        },
    },

    mcpp = {
        language     = "c++23",
        import_std   = false,
        c_standard   = "c11",
        include_dirs = { "mcpp_generated/public" },
        generated_files = {
            ["mcpp_generated/public/xkbcommon/xkbcommon.h"] =
                "#include \"../../../libxkbcommon-xkbcommon-1.13.2/include/xkbcommon/xkbcommon.h\"\n",
            ["mcpp_generated/public/xkbcommon/xkbcommon-compat.h"] =
                "#include \"../../../libxkbcommon-xkbcommon-1.13.2/include/xkbcommon/xkbcommon-compat.h\"\n",
            ["mcpp_generated/public/xkbcommon/xkbcommon-compose.h"] =
                "#include \"../../../libxkbcommon-xkbcommon-1.13.2/include/xkbcommon/xkbcommon-compose.h\"\n",
            ["mcpp_generated/public/xkbcommon/xkbcommon-keysyms.h"] =
                "#include \"../../../libxkbcommon-xkbcommon-1.13.2/include/xkbcommon/xkbcommon-keysyms.h\"\n",
            ["mcpp_generated/public/xkbcommon/xkbcommon-names.h"] =
                "#include \"../../../libxkbcommon-xkbcommon-1.13.2/include/xkbcommon/xkbcommon-names.h\"\n",
            ["mcpp_generated/xkbcommon_headers_anchor.c"] =
                "int mcpp_compat_xkbcommon_headers_anchor(void) { return 0; }\n",
        },
        sources = { "mcpp_generated/xkbcommon_headers_anchor.c" },
        targets = { ["xkbcommon-headers"] = { kind = "lib" } },
        deps    = {},
    },
}
