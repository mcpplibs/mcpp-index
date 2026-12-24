-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
package = {
    spec = "1",
    namespace = "compat",
    name = "cxxopts",
    description = "Lightweight C++ command line option parser (header only)",
    licenses = {"MIT"},
    repo = "https://github.com/jarro2783/cxxopts",
    type = "package",

    xpm = {
        linux = {
            ["3.3.1"] = {
                url    = "https://github.com/jarro2783/cxxopts/archive/refs/tags/v3.3.1.tar.gz",
                sha256 = "3bfc70542c521d4b55a46429d808178916a579b28d048bd8c727ee76c39e2072",
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language = "c++23",
        import_std = false,
        license_files = { "*/LICENSE" },
        include_dirs = { "*/include" },
        sources = { "mcpp_generated/compat_cxxopts_anchor.cpp" },
        generated_files = {
            ["mcpp_generated/compat_cxxopts_anchor.cpp"] =
                "int mcpp_compat_cxxopts_anchor() { return 0; }\n",
        },
        targets = { ["cxxopts"] = { kind = "lib" } },
        deps = {},
    },
}
