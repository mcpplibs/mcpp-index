-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.libdecor-headers — the header of libdecor. A compositor may leave the border of a window to the program (GNOME
-- does): libdecor draws it, where it is installed; a program opens it where it runs.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "libdecor-headers",
    description = "The header of libdecor, which draws the border of a Wayland window, with nothing to link",
    licenses    = {"MIT"},
    repo        = "https://gitlab.freedesktop.org/libdecor/libdecor",
    type        = "package",

    xpm = {
        linux = {
            ["0.2.4"] = {
                url    = "https://gitlab.freedesktop.org/libdecor/libdecor/-/archive/0.2.4/libdecor-0.2.4.tar.gz",
                sha256 = "1fb3ee6c7c9e238d240772517753bedb2e09e29d21514fb86f19724fccb58cc1",
            },
        },
    },

    mcpp = {
        language     = "c++23",
        import_std   = false,
        c_standard   = "c11",
        include_dirs = { "mcpp_generated/public" },
        generated_files = {
            ["mcpp_generated/public/libdecor.h"] =
                "#include \"../../libdecor-0.2.4/src/libdecor.h\"\n",
            ["mcpp_generated/libdecor_headers_anchor.c"] =
                "int mcpp_compat_libdecor_headers_anchor(void) { return 0; }\n",
        },
        sources = { "mcpp_generated/libdecor_headers_anchor.c" },
        targets = { ["libdecor-headers"] = { kind = "lib" } },
        deps    = {},
    },
}
