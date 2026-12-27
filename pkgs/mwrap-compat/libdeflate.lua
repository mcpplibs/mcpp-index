-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- libdeflate, built as upstream's CMakeLists builds the static library with every format on: the portable C
-- sources, with the x86 and ARM paths chosen at run time through function target attributes. No assembly and no
-- per-file flags; each source under lib/x86 and lib/arm is empty on another architecture.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "libdeflate",
    description = "libdeflate 1.27, whole-buffer DEFLATE, zlib and gzip compression (static)",
    licenses    = { "MIT" },
    repo        = "https://github.com/ebiggers/libdeflate",
    type        = "package",

    xpm = {
        linux = {
            ["1.27"] = {
                url = {
                    GLOBAL = "https://github.com/ebiggers/libdeflate/releases/download/v1.27/libdeflate-1.27.tar.gz",
                    CN = "https://gitcode.com/mcpp-res-1/libdeflate/releases/download/1.27/libdeflate-1.27.tar.gz",
                },
                sha256 = "fd87458fadf2cbac51d66762c81f41ed7c7a2bb42047f3c4e6cb74675bae9c72",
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
        c_standard    = "c11",
        license_files = { "*/COPYING" },
        include_dirs  = { "*" },
        sources       = {
            "*/lib/utils.c",
            "*/lib/adler32.c",
            "*/lib/crc32.c",
            "*/lib/deflate_compress.c",
            "*/lib/deflate_decompress.c",
            "*/lib/gzip_compress.c",
            "*/lib/gzip_decompress.c",
            "*/lib/zlib_compress.c",
            "*/lib/zlib_decompress.c",
            "*/lib/x86/cpu_features.c",
            "*/lib/arm/cpu_features.c",
        },
        -- arm/cpu_features.c reads /proc/self/auxv with O_CLOEXEC, which -std=c11 hides.
        linux         = { cflags = { "-D_POSIX_C_SOURCE=200809L" } },
        target_cfg    = {
            -- mcpp does not pass c_standard to cl.exe.
            ['cfg(compiler = "msvc")'] = { cflags = { "/std:c17" } },
        },
        targets       = { deflate = { kind = "lib" } },
        deps          = {},
    },
}
