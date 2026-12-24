-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- compat.sol2 -- sol2, the C++ binding layer over the Lua C API (MIT).
--
-- VERSION: the date of the pinned commit of upstream's develop branch (its headers call themselves 3.5.0, which is not
-- released). The last release, v3.3.0 (2022), does not compile with current Clang and GCC: optional<T&>::emplace calls
-- a member its specialization does not have.
--
-- SHAPE: header only, over compat.lua. include/ holds nothing but sol/; the anchor is the library's one object.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "sol2",
    description = "sol2 -- C++ bindings for Lua, header only",
    licenses    = { "MIT" },
    repo        = "https://github.com/ThePhD/sol2",
    type        = "package",

    xpm = {
        linux = {
            ["2025.03.08"] = {
                url    = "https://github.com/ThePhD/sol2/archive/c1f95a773c6f8f4fde8ca3efe872e7286afe4444.tar.gz",
                sha256 = "f3b7bff03c260c74c74bd55f812f7e174d5c357f576430ffaf12a206462d6356",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language        = "c++23",
        import_std      = false,
        license_files   = { "*/LICENSE.txt" },
        include_dirs    = { "*/include" },
        sources         = { "mcpp_generated/compat_sol2_anchor.cpp" },
        generated_files = {
            ["mcpp_generated/compat_sol2_anchor.cpp"] = "int mcpp_compat_sol2_anchor() { return 0; }\n",
        },
        targets         = { sol2 = { kind = "lib" } },
        deps            = { ["compat.lua"] = "^5.4.7" },
    },
}
