-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- compat.xtl -- xtl 0.8.2, the basic types and type traits the xtensor libraries share (BSD-3-Clause).
--
-- SHAPE: header only. include/ holds nothing but xtl/; the anchor is the library's one object. The source is the
-- archive of the tag's commit: a tag archive would be named 0.8.2.tar.gz, and xlings keys downloads by that name.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "xtl",
    description = "xtl -- the xtensor-stack's basic types and type traits, header only",
    licenses    = { "BSD-3-Clause" },
    repo        = "https://github.com/xtensor-stack/xtl",
    type        = "package",

    xpm = {
        linux = {
            ["0.8.2"] = {
                url    = "https://github.com/xtensor-stack/xtl/archive/c52350e283b98e5d69dbc50726925a1f8e16c57c.tar.gz",
                sha256 = "dc659dacad0edcd263d994027b0e397768d6f951a65991b4357f4dd11414648d",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language        = "c++23",
        import_std      = false,
        license_files   = { "*/LICENSE" },
        include_dirs    = { "*/include" },
        sources         = { "mcpp_generated/compat_xtl_anchor.cpp" },
        generated_files = {
            ["mcpp_generated/compat_xtl_anchor.cpp"] = "int mcpp_compat_xtl_anchor() { return 0; }\n",
        },
        targets         = { xtl = { kind = "lib" } },
        deps            = {},
    },
}
