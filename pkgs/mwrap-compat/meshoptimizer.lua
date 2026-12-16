-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.meshoptimizer — meshoptimizer, the mesh optimization library for C and C++, MIT.
--
-- The library is compiled from the upstream release sources with no floating-point contraction
-- and no fast math, so the same input gives the same output on every platform.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "meshoptimizer",
    description = "meshoptimizer — mesh indexing, optimization, simplification, meshlets and codecs",
    licenses    = {"MIT"},
    repo        = "https://github.com/zeux/meshoptimizer",
    type        = "package",

    xpm = {
        linux = {
            ["1.3"] = {
                url = {
                    GLOBAL = "https://github.com/zeux/meshoptimizer/archive/refs/tags/v1.3.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/meshoptimizer/releases/download/1.3/meshoptimizer-1.3.tar.gz",
                },
                sha256 = "ca4f47d451201593904b9e3067fa54b65db94bc34ab5173864950862b748a145",
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language     = "c++23",
        import_std   = false,
        include_dirs = { "*/src" },
        sources      = { "*/src/*.cpp" },
        cxxflags     = { "-ffp-contract=off", "-fno-fast-math" },
        targets      = { ["meshoptimizer"] = { kind = "lib" } },
        deps         = { },
    },
}
