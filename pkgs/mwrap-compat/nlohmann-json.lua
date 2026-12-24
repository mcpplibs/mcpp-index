-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- compat.nlohmann-json -- JSON for Modern C++ 3.12.0 as headers (MIT), for C++ libraries whose own headers
-- #include <nlohmann/json.hpp>. A program that wants the module takes nlohmann.json of mcpp-index, which builds the same
-- release of the same archive: keep the two on one version.
--
-- SHAPE: header only, upstream's single_include (nlohmann/json.hpp and json_fwd.hpp); the anchor is the library's one
-- object.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "nlohmann-json",
    description = "JSON for Modern C++ -- the single header, for libraries that include it",
    licenses    = { "MIT" },
    repo        = "https://github.com/nlohmann/json",
    type        = "package",

    xpm = {
        linux = {
            ["3.12.0"] = {
                url    = "https://github.com/nlohmann/json/archive/refs/tags/v3.12.0.tar.gz",
                sha256 = "4b92eb0c06d10683f7447ce9406cb97cd4b453be18d7279320f7b2f025c10187",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language        = "c++23",
        import_std      = false,
        license_files   = { "*/LICENSE.MIT" },
        include_dirs    = { "*/single_include" },
        sources         = { "mcpp_generated/compat_nlohmann_json_anchor.cpp" },
        generated_files = {
            ["mcpp_generated/compat_nlohmann_json_anchor.cpp"] = "int mcpp_compat_nlohmann_json_anchor() { return 0; }\n",
        },
        targets         = { ["nlohmann-json"] = { kind = "lib" } },
        deps            = {},
    },
}
