-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- Microsoft GSL (MIT). compat.gsl is another library, the GNU Scientific Library.
package = {
    spec = "1",
    namespace = "compat",
    name = "ms-gsl",
    description = "Microsoft GSL: the C++ Core Guidelines Support Library (header only)",
    licenses = {"MIT"},
    repo = "https://github.com/microsoft/GSL",
    type = "package",

    xpm = {
        linux = {
            ["5.0.1"] = {
                url    = "https://github.com/microsoft/GSL/archive/refs/tags/v5.0.1.tar.gz",
                sha256 = "733a87a7eea56db075ee060735ba7616a27c1c55955f264d5473bf9e83294ad0",
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language = "c++23",
        import_std = false,
        license_files = { "*/LICENSE", "*/ThirdPartyNotices.txt" },
        include_dirs = { "*/include" },
        sources = { "mcpp_generated/compat_ms_gsl_anchor.cpp" },
        generated_files = {
            ["mcpp_generated/compat_ms_gsl_anchor.cpp"] =
                "int mcpp_compat_ms_gsl_anchor() { return 0; }\n",
        },
        targets = { ["ms-gsl"] = { kind = "lib" } },
        deps = {},
    },
}
