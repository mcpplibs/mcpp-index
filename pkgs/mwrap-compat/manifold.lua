-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.manifold — Manifold, the geometry library for solids that stay solid, Apache-2.0.
--
-- Built as upstream's default CMake build does with floating-point contraction off, one thread
-- (MANIFOLD_PAR=-1, no oneTBB: the same result on every machine) and no CrossSection (it needs
-- Clipper2; its backend is a stub in this release).
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "manifold",
    description = "Manifold — robust mesh Boolean operations, hulls, level sets, slices and extrusions",
    licenses    = {"Apache-2.0"},
    repo        = "https://github.com/elalish/manifold",
    type        = "package",

    xpm = {
        linux = {
            ["3.5.5"] = {
                url = {
                    GLOBAL = "https://github.com/elalish/manifold/archive/refs/tags/v3.5.5.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/manifold/releases/download/3.5.5/manifold-3.5.5.tar.gz",
                },
                sha256 = "e4542acaa8852e7151928a78f908711bf30f4da5132c0f735f1ba739997e19d1",
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language     = "c++23",
        import_std   = false,
        include_dirs = { "*/include" },
        sources      = { "*/src/*.cpp" },
        cxxflags     = { "-DMANIFOLD_PAR=-1", "-ffp-contract=off" },
        targets      = { ["manifold"] = { kind = "lib" } },
        deps         = { },
    },
}
