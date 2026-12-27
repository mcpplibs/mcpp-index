-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
package = {
    spec = "1",
    namespace = "compat",
    name = "parallel-hashmap",
    description = "Header-only hash maps, hash sets and B-tree containers (phmap)",
    licenses = {"Apache-2.0"},
    repo = "https://github.com/greg7mdp/parallel-hashmap",
    type = "package",

    xpm = {
        linux = {
            ["2.1.0"] = {
                url    = "https://github.com/greg7mdp/parallel-hashmap/archive/refs/tags/v2.1.0.tar.gz",
                sha256 = "d2c94659a5301c94cd5bbd6cf4b01c1dd635bba15c76cc188cdd82b928136838",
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
        sources = { "mcpp_generated/compat_parallel_hashmap_anchor.cpp" },
        generated_files = {
            ["mcpp_generated/compat_parallel_hashmap_anchor.cpp"] =
                "int mcpp_compat_parallel_hashmap_anchor() { return 0; }\n",
        },
        targets = { ["parallel_hashmap"] = { kind = "lib" } },
        deps = {},
    },
}
