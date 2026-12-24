-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- compat.entt -- EnTT 4.0.0, the entity-component-system library with reflection, signals and containers (MIT).
--
-- SHAPE: header only. src/ holds nothing but entt/; the anchor is the library's one object.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "entt",
    description = "EnTT -- header-only C++ entity-component-system, reflection and signals",
    licenses    = { "MIT" },
    repo        = "https://github.com/skypjack/entt",
    type        = "package",

    xpm = {
        linux = {
            ["4.0.0"] = {
                url    = "https://github.com/skypjack/entt/archive/refs/tags/v4.0.0.tar.gz",
                sha256 = "32a2ff2c72cb047dfd57306006ef238820b70da7c6ce4e7e8a507ac63365212e",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language        = "c++23",
        import_std      = false,
        license_files   = { "*/LICENSE" },
        include_dirs    = { "*/src" },
        sources         = { "mcpp_generated/compat_entt_anchor.cpp" },
        generated_files = {
            ["mcpp_generated/compat_entt_anchor.cpp"] = "int mcpp_compat_entt_anchor() { return 0; }\n",
        },
        targets         = { entt = { kind = "lib" } },
        deps            = {},
    },
}
