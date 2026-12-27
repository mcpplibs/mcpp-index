-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- compat.inja -- Inja 3.5.0, a template engine in the style of Jinja over nlohmann::json, in C++ headers (MIT).
--
-- SHAPE: header only, upstream's include/inja; nlohmann/json comes from compat.nlohmann-json (the copy in the
-- archive's third_party is not used). The anchor is the library's one object.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "inja",
    description = "Inja -- header-only C++ template engine over nlohmann::json",
    licenses    = { "MIT" },
    repo        = "https://github.com/pantor/inja",
    type        = "package",

    xpm = {
        linux = {
            ["3.5.0"] = {
                url    = "https://github.com/pantor/inja/archive/refs/tags/v3.5.0.tar.gz",
                sha256 = "a5f0266673c59028eab6ceeddd8b862c70abfeb32fb7a5387c16bf46f3269ab2",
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
        sources         = { "mcpp_generated/compat_inja_anchor.cpp" },
        generated_files = {
            ["mcpp_generated/compat_inja_anchor.cpp"] = "int mcpp_compat_inja_anchor() { return 0; }\n",
        },
        targets         = { inja = { kind = "lib" } },
        deps            = { ["compat.nlohmann-json"] = "^3.12.0" },
    },
}
