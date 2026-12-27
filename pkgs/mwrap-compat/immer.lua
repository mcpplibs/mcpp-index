-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
package = {
    spec = "1",
    namespace = "compat",
    name = "immer",
    description = "Persistent and immutable data structures for C++ (header only)",
    licenses = {"BSL-1.0"},
    repo = "https://github.com/arximboldi/immer",
    type = "package",

    xpm = {
        linux = {
            ["0.9.1"] = {
                url    = "https://github.com/arximboldi/immer/archive/refs/tags/v0.9.1.tar.gz",
                sha256 = "b18b92ba60ec3186dc36ef671d3c2ae542cbb63eb6dc0e258476c6111a67c971",
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language = "c++23",
        import_std = false,
        license_files = { "*/LICENSE" },
        include_dirs = { "*" },
        sources = { "mcpp_generated/compat_immer_anchor.cpp" },
        generated_files = {
            ["mcpp_generated/compat_immer_anchor.cpp"] =
                "int mcpp_compat_immer_anchor() { return 0; }\n",
        },
        targets = { ["immer"] = { kind = "lib" } },
        deps = {},
    },
}
