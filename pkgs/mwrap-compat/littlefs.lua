-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- littlefs, a small filesystem for microcontrollers that survives a loss of power, built as upstream's Makefile
-- builds its library: lfs.c and lfs_util.c with the default configuration (no LFS_THREADSAFE, LFS_READONLY,
-- LFS_MIGRATE or LFS_MULTIVERSION; assertions and messages on). The block devices of bd/ are upstream's test
-- harness and are not built: a program supplies its own through the callbacks of struct lfs_config.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "littlefs",
    description = "littlefs, a power-loss resilient filesystem for microcontrollers",
    licenses    = { "BSD-3-Clause" },
    repo        = "https://github.com/littlefs-project/littlefs",
    type        = "package",

    xpm = {
        linux = {
            ["2.11.3"] = {
                url = {
                    GLOBAL = "https://github.com/littlefs-project/littlefs/archive/refs/tags/v2.11.3.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/littlefs/releases/download/2.11.3/littlefs-2.11.3.tar.gz",
                },
                sha256 = "15521be8aaed133c453e7337714e029a9f62480ab41f59c4ba5d18297a076207",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language      = "c++23",
        import_std    = false,
        c_standard    = "c11",
        license_files = { "*/LICENSE.md" },
        include_dirs  = { "*" },
        sources       = { "*/lfs.c", "*/lfs_util.c" },
        target_cfg    = {
            ['cfg(compiler = "msvc")'] = { cflags = { "/std:c17" } },
        },
        targets       = { littlefs = { kind = "lib" } },
        deps          = {},
    },
}
