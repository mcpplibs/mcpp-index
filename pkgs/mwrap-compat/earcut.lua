-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- compat.earcut -- earcut.hpp 3.2.5, ear-clipping polygon triangulation in one C++ header (ISC).
--
-- SHAPE: header only. include/ holds nothing but mapbox/earcut.hpp; the anchor is the library's one object.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "earcut",
    description = "earcut.hpp -- header-only C++ polygon triangulation",
    licenses    = { "ISC" },
    repo        = "https://github.com/mapbox/earcut.hpp",
    type        = "package",

    xpm = {
        linux = {
            ["3.2.5"] = {
                url    = "https://github.com/mapbox/earcut.hpp/archive/refs/tags/v3.2.5.tar.gz",
                sha256 = "a463486e007fe52ec75d7a4b319c26f6e1646865e15353f56804f32acde32522",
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
        sources         = { "mcpp_generated/compat_earcut_anchor.cpp" },
        generated_files = {
            ["mcpp_generated/compat_earcut_anchor.cpp"] = "int mcpp_compat_earcut_anchor() { return 0; }\n",
        },
        targets         = { earcut = { kind = "lib" } },
        deps            = {},
    },
}
