-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
package = {
    spec = "1",
    namespace = "compat",
    name = "frozen",
    description = "Header-only constexpr immutable containers (perfect hashing) and string search",
    licenses = {"Apache-2.0"},
    repo = "https://github.com/serge-sans-paille/frozen",
    type = "package",

    xpm = {
        linux = {
            ["1.2.0"] = {
                url    = "https://github.com/serge-sans-paille/frozen/archive/refs/tags/1.2.0.tar.gz",
                sha256 = "ed8339c017d7c5fe019ac2c642477f435278f0dc643c1d69d3f3b1e95915e823",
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
        sources = { "mcpp_generated/compat_frozen_anchor.cpp" },
        generated_files = {
            ["mcpp_generated/compat_frozen_anchor.cpp"] =
                "int mcpp_compat_frozen_anchor() { return 0; }\n",
        },
        targets = { ["frozen"] = { kind = "lib" } },
        deps = {},
    },
}
