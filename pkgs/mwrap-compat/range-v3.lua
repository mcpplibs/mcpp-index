-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
package = {
    spec = "1",
    namespace = "compat",
    name = "range-v3",
    description = "Range algorithms, views and actions for C++ (header only)",
    licenses = {"BSL-1.0"},
    repo = "https://github.com/ericniebler/range-v3",
    type = "package",

    xpm = {
        linux = {
            ["0.12.0"] = {
                url    = "https://github.com/ericniebler/range-v3/archive/refs/tags/0.12.0.tar.gz",
                sha256 = "015adb2300a98edfceaf0725beec3337f542af4915cec4d0b89fa0886f4ba9cb",
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language = "c++23",
        import_std = false,
        license_files = { "*/LICENSE.txt" },
        include_dirs = { "*/include" },
        sources = { "mcpp_generated/compat_range_v3_anchor.cpp" },
        generated_files = {
            ["mcpp_generated/compat_range_v3_anchor.cpp"] =
                "int mcpp_compat_range_v3_anchor() { return 0; }\n",
        },
        targets = { ["range-v3"] = { kind = "lib" } },
        deps = {},
    },
}
