-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- T
-- h
-- e
--  
-- d
-- e
-- f
-- a
-- u
-- l
-- t
--  
-- b
-- r
-- a
-- n
-- c
-- h
--  
-- a
-- t
--  
-- 2
-- 2
-- a
-- 1
-- b
-- 3
-- 6
--  
-- (
-- 2
-- 0
-- 2
-- 6
-- -
-- 0
-- 3
-- -
-- 1
-- 1
-- )
-- :
--  
-- t
-- h
-- e
--  
-- r
-- e
-- l
-- e
-- a
-- s
-- e
--  
-- 1
-- .
-- 3
-- .
-- 2
--  
-- d
-- o
-- e
-- s
--  
-- n
-- o
-- t
--  
-- c
-- o
-- m
-- p
-- i
-- l
-- e
--  
-- w
-- i
-- t
-- h
--  
-- c
-- u
-- r
-- r
-- e
-- n
-- t
--  
-- C
-- l
-- a
-- n
-- g
-- .
package = {
    spec = "1",
    namespace = "compat",
    name = "cereal",
    description = "Header-only C++ serialization: binary, JSON and XML archives",
    licenses = {"BSD-3-Clause AND MIT AND Zlib"},
    repo = "https://github.com/USCiLab/cereal",
    type = "package",

    xpm = {
        linux = {
            ["2026.03.11"] = {
                url    = "https://github.com/USCiLab/cereal/archive/22a1b369f39be918ca79206a83c4facd759f9105.tar.gz",
                sha256 = "ca3d544456f93ea3176eab85e2e7892063af45b20467bb4ad9c1c51068e521c6",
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
        sources = { "mcpp_generated/compat_cereal_anchor.cpp" },
        generated_files = {
            ["mcpp_generated/compat_cereal_anchor.cpp"] =
                "int mcpp_compat_cereal_anchor() { return 0; }\n",
        },
        targets = { ["cereal"] = { kind = "lib" } },
        deps = {},
    },
}
