-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- compat.qhull — Qhull 2020.2 (libqhull_r 8.0.2): convex hulls, Delaunay triangulations, Voronoi diagrams and
-- halfspace intersections (the Qhull licence). The library is the reentrant libqhull_r, the one upstream recommends,
-- with upstream's default configuration (double coordinates). The non-reentrant libqhull, the C++ classes of
-- libqhullcpp and the command line programs are not built.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "qhull",
    description = "Qhull reentrant library: convex hull, Delaunay, Voronoi, halfspace intersection (static)",
    licenses    = { "Qhull" },
    repo        = "https://github.com/qhull/qhull",
    type        = "package",

    xpm = {
        linux = {
            ["2020.2"] = {
                url    = {
                    GLOBAL = "https://github.com/qhull/qhull/archive/refs/tags/v8.0.2.tar.gz",
                    CN = "https://gitcode.com/mcpp-res-1/qhull/releases/download/2020.2/qhull-2020.2.tar.gz",
                },
                sha256 = "8774e9a12c70b0180b95d6b0b563c5aa4bea8d5960c15e18ae3b6d2521d64f8b",
                -- 1: added CN mirror (gitcode mcpp-res-1); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language      = "c++23",
        import_std    = false,
        c_standard    = "c99",
        license_files = { "*/COPYING.txt" },
        include_dirs  = { "*/src" },
        sources       = {
            "*/src/libqhull_r/geom_r.c",
            "*/src/libqhull_r/geom2_r.c",
            "*/src/libqhull_r/global_r.c",
            "*/src/libqhull_r/io_r.c",
            "*/src/libqhull_r/libqhull_r.c",
            "*/src/libqhull_r/mem_r.c",
            "*/src/libqhull_r/merge_r.c",
            "*/src/libqhull_r/poly_r.c",
            "*/src/libqhull_r/poly2_r.c",
            "*/src/libqhull_r/qset_r.c",
            "*/src/libqhull_r/random_r.c",
            "*/src/libqhull_r/rboxlib_r.c",
            "*/src/libqhull_r/stat_r.c",
            "*/src/libqhull_r/user_r.c",
            "*/src/libqhull_r/usermem_r.c",
            "*/src/libqhull_r/userprintf_r.c",
            "*/src/libqhull_r/userprintf_rbox_r.c",
        },
        targets       = { qhull_r = { kind = "lib" } },
        deps          = {},
        linux         = { ldflags = { "-lm" } },
        macosx        = { ldflags = { "-lm" } },
        windows       = { cflags = { "-D_CRT_SECURE_NO_WARNINGS" } },
    },
}
