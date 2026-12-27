-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.giflib — GIFLIB, reading and writing GIF images, MIT.
--
-- SHAPE: upstream's release archive (SourceForge, the project's own release host): the library's
-- seven sources as its Makefile lists them (SOURCES: dgif_lib.c egif_lib.c gifalloc.c gif_err.c
-- gif_font.c gif_hash.c openbsd-reallocarray.c), gif_lib.h the public header. No build step;
-- the utilities and their getarg/qprintf/quantize helpers are not built. On Windows (the MSVC C library) two POSIX
-- names are given theirs: strtok_r is strtok_s (the same signature), and the POSIX names fdopen, open and close are
-- used without the CRT's deprecation warnings; upstream builds with make on POSIX only.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "giflib",
    description = "GIFLIB — GIF image decoding and encoding (static)",
    licenses    = {"MIT"},
    repo        = "https://sourceforge.net/projects/giflib/",
    type        = "package",

    xpm = {
        linux = {
            ["5.2.2"] = {
                url    = {
                    GLOBAL = "https://downloads.sourceforge.net/giflib/giflib-5.2.2.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/giflib/releases/download/5.2.2/giflib-5.2.2.tar.gz",
                },
                sha256 = "be7ffbd057cadebe2aa144542fd90c6838c6a083b5e8a9048b8ee3b66b29d5fb",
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
        c_standard    = "gnu99",  -- upstream's Makefile: -std=gnu99 (fdopen, strtok_r)
        license_files = { "*/COPYING" },
        include_dirs  = { "*" },
        sources       = { "*/dgif_lib.c", "*/egif_lib.c", "*/gifalloc.c", "*/gif_err.c", "*/gif_font.c", "*/gif_hash.c",
                          "*/openbsd-reallocarray.c" },
        targets       = { ["giflib"] = { kind = "lib" } },
        windows       = { cflags = { "-Dstrtok_r=strtok_s", "-D_CRT_NONSTDC_NO_DEPRECATE", "-D_CRT_SECURE_NO_WARNINGS" } },
        deps          = { },
    },
}
