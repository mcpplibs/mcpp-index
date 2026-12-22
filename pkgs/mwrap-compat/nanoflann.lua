-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
package = {
    spec = "1",
    namespace = "compat",
    name = "nanoflann",
    description = "Header-only C++ KD-tree library for nearest-neighbor search",
    licenses = {"BSD-2-Clause"},
    repo = "https://github.com/jlblancoc/nanoflann",
    type = "package",

    xpm = {
        linux = {
            ["2.1.1"] = {
                url    = {
                    GLOBAL = "https://github.com/jlblancoc/nanoflann/archive/refs/tags/2.1.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/nanoflann/releases/download/2.1.1/nanoflann-2.1.1.tar.gz",
                },
                sha256 = "f4e2a6a7ec7d5deb216523247261f996dbd2257950ae518fc52ff65604a9d77d",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language = "c++23",
        import_std = false,
        license_files = { "*/COPYING" },
        include_dirs = {"*/include"},
        sources = {"mcpp_generated/compat_nanoflann_anchor.cpp"},
        generated_files = {
            ["mcpp_generated/compat_nanoflann_anchor.cpp"] =
                "int mcpp_compat_nanoflann_anchor() { return 0; }\n",
        },
        targets = {nanoflann = {kind = "lib"}},
        deps = {},
    },
}
