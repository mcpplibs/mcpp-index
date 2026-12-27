-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- compat.fastnoiselite -- FastNoise Lite 1.1.1, noise generation (OpenSimplex2, cellular, Perlin, value) in one C++
-- header (MIT).
--
-- SHAPE: header only, the C++ port of the release (Cpp/FastNoiseLite.h, the only header of that directory). The C, HLSL,
-- GLSL and other ports of the archive are not part of this package. The anchor is the library's one object.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "fastnoiselite",
    description = "FastNoise Lite -- header-only C++ noise generation",
    licenses    = { "MIT" },
    repo        = "https://github.com/Auburn/FastNoiseLite",
    type        = "package",

    xpm = {
        linux = {
            ["1.1.1"] = {
                url    = "https://github.com/Auburn/FastNoiseLite/archive/refs/tags/v1.1.1.tar.gz",
                sha256 = "8b1d439af1ae88eaf8d3d0838540796dfc92ddd216230b2816f0c5bcbb3c9824",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language        = "c++23",
        import_std      = false,
        license_files   = { "*/LICENSE" },
        include_dirs    = { "*/Cpp" },
        sources         = { "mcpp_generated/compat_fastnoiselite_anchor.cpp" },
        generated_files = {
            ["mcpp_generated/compat_fastnoiselite_anchor.cpp"] = "int mcpp_compat_fastnoiselite_anchor() { return 0; }\n",
        },
        targets         = { fastnoiselite = { kind = "lib" } },
        deps            = {},
    },
}
