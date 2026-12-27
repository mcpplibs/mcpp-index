-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.clipper2 — Clipper2, polygon clipping (boolean operations) and offsetting in C++, BSL-1.0.
--
-- SHAPE: the C++ library of upstream's release archive, CPP/Clipper2Lib: four sources and the headers of
-- include/clipper2 (clipper.version.h is in the archive already). No build step. The C interface for a DLL
-- (clipper.export.h, its functions defined in the header) is not built.
--
-- Upstream archived its repository in October 2026; 2.0.1 (2025-12-19) is its last release.
--
-- Feature `usingz`: USINGZ, upstream's Clipper2Z — every point carries a 64-bit integer z, and a callback
-- gives an intersection's z. It changes the layout of Point64 and PointD, so it is a define every consumer
-- gets (a feature's defines reach every unit that receives the include directories), never one translation
-- unit's choice. Upstream's CLIPPER2_MAX_DECIMAL_PRECISION keeps its default, 8.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "clipper2",
    description = "Clipper2 — polygon clipping and offsetting (static)",
    licenses    = {"BSL-1.0"},
    repo        = "https://github.com/AngusJohnson/Clipper2",
    type        = "package",

    xpm = {
        linux = {
            ["2.0.1"] = {
                url    = {
                    GLOBAL = "https://github.com/AngusJohnson/Clipper2/archive/refs/tags/Clipper2_2.0.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/clipper2/releases/download/2.0.1/clipper2-2.0.1.tar.gz",
                },
                sha256 = "2a3693aceab4aed3e39b743e038d87701acc53cf05ed7b2013aab3e0aec5287e",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language      = "c++23",
        import_std    = false,
        license_files = { "*/LICENSE" },
        include_dirs  = { "*/CPP/Clipper2Lib/include" },
        sources       = { "*/CPP/Clipper2Lib/src/*.cpp" },
        targets       = { ["clipper2"] = { kind = "lib" } },
        deps          = { },
        features = {
            ["usingz"] = { defines = { "USINGZ" } },
        },
    },
}
