-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.basis_universal — Basis Universal's transcoder for KTX2 and .basis textures, Apache-2.0
-- (the Zstandard decoder upstream ships beside it is BSD-3-Clause).
--
-- Built with every format, KTX2 and Zstandard on, floating-point contraction off, and the larger
-- ASTC table for opaque blocks on everywhere so one file gives the same bytes on every target.
-- The Zstandard decoder is compat.zstd 1.5.7 (the version upstream bundles) rather than the
-- archive's zstddeclib.c, so linking basis_universal beside compat.zstd has one set of ZSTD symbols.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "basis_universal",
    description = "Basis Universal — KTX2 and .basis texture transcoder (KTX2, ETC1S, UASTC, ASTC, BC7, Zstandard)",
    licenses    = {"Apache-2.0", "BSD-3-Clause"},
    repo        = "https://github.com/BinomialLLC/basis_universal",
    type        = "package",

    xpm = {
        linux = {
            ["2.50"] = {
                url = {
                    GLOBAL = "https://github.com/BinomialLLC/basis_universal/archive/refs/tags/v2_50.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/basis_universal/releases/download/2.50/basis_universal-2.50.tar.gz",
                },
                sha256 = "216e49e1f4213d4bfa4afaa07527e16bac28533dddd444197d3aa19230ac130c",
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language     = "c++23",
        import_std   = false,
        c_standard   = "c99",
        include_dirs = { "*" },
        sources      = { "*/transcoder/basisu_transcoder.cpp" },
        cxxflags     = { "-ffp-contract=off", "-DBASISD_SUPPORT_ASTC_HIGHER_OPAQUE_QUALITY=1" },
        targets      = { ["basis_universal"] = { kind = "lib" } },
        deps         = { ["compat.zstd"] = "^1.5.7" },
    },
}
