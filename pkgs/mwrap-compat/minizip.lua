-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.minizip -- MiniZip, reading and writing ZIP archives: contrib/minizip of the zlib 1.4 release (Zlib).
--
-- On compat.zlib, one zlib per program; a library that carries its own copy of minizip uses this one. The headers are
-- under minizip/, as upstream installs them: #include <minizip/zip.h>. The release asset zlib-1.4.tar.gz is another
-- file than the tag archive compat.zlib downloads (two archives of one name would unpack over each other).
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "minizip",
    description = "MiniZip: read and write ZIP archives with zlib (contrib/minizip of zlib, static)",
    licenses    = { "Zlib" },
    repo        = "https://github.com/madler/zlib",
    type        = "package",

    xpm = {
        linux = {
            ["1.4"] = {
                url = {
                    GLOBAL = "https://github.com/madler/zlib/releases/download/v1.4/zlib-1.4.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/minizip/releases/download/1.4/minizip-1.4.tar.gz",
                },
                sha256 = "02dd159783677a749c04adbdd02b55b8a2bcc7e054f51b76b549199a916ad584",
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
        license_files = { "*/LICENSE" },
        include_dirs  = { "*/contrib" },
        sources       = {
            "*/contrib/minizip/ioapi.c",
            "*/contrib/minizip/mztools.c",
            "*/contrib/minizip/unzip.c",
            "*/contrib/minizip/zip.c",
        },
        linux         = { cflags = { "-D_GNU_SOURCE" } },
        windows       = {
            sources = { "*/contrib/minizip/iowin32.c" },
            cflags  = { "-D_CRT_SECURE_NO_WARNINGS" },
        },
        target_cfg    = { ['cfg(compiler = "msvc")'] = { cflags = { "/std:c17" } } },
        targets       = { minizip = { kind = "lib" } },
        deps          = { ["compat.zlib"] = "^1.3.2" },
    },
}
