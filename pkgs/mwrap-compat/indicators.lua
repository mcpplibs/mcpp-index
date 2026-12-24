-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
package = {
    spec = "1",
    namespace = "compat",
    name = "indicators",
    description = "Progress bars and spinners for terminals (header only)",
    licenses = {"MIT AND BSD-3-Clause"},
    repo = "https://github.com/p-ranav/indicators",
    type = "package",

    xpm = {
        linux = {
            ["2.3"] = {
                url    = "https://github.com/p-ranav/indicators/archive/refs/tags/v2.3.tar.gz",
                sha256 = "70da7a693ff7a6a283850ab6d62acf628eea17d386488af8918576d0760aef7b",
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language = "c++23",
        import_std = false,
        license_files = { "*/LICENSE", "*/LICENSE.termcolor" },
        include_dirs = { "*/include" },
        sources = { "mcpp_generated/compat_indicators_anchor.cpp" },
        generated_files = {
            ["mcpp_generated/compat_indicators_anchor.cpp"] =
                "int mcpp_compat_indicators_anchor() { return 0; }\n",
        },
        targets = { ["indicators"] = { kind = "lib" } },
        deps = {},
    },
}
