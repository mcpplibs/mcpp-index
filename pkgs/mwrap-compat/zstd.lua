-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "zstd",
    description = "Zstandard real-time compression algorithm",
    licenses    = {"BSD-3-Clause", "GPL-2.0-only"},
    repo        = "https://github.com/facebook/zstd",
    type        = "package",

    xpm = {
        linux = {
            ["1.5.7"] = {
                url    = {
                    GLOBAL = "https://github.com/facebook/zstd/archive/refs/tags/v1.5.7.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/zstd/releases/download/1.5.7/zstd-1.5.7.tar.gz",
                },
                sha256 = "37d7284556b20954e56e1ca85b80226768902e2edabd3b649e9e72c0c9012ee3",
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language     = "c++23",
        import_std   = false,
        c_standard   = "c11",
        -- The three public headers (zstd.h, zdict.h, zstd_errors.h) are in lib/; the others are zstd's own
        -- build. lib/common holds a private xxhash.h (an older copy) and lib/ headers such as mem.h and
        -- bits.h, which a consumer must not get: `#include <xxhash.h>` in a program built against
        -- compat.xxhash found zstd's copy or xxHash's depending on which package came first.
        include_dirs = {
            "*/lib",
            "*/lib/common",
            "*/lib/compress",
            "*/lib/decompress",
        },
        private_include_dirs = {
            "*/lib/common",
            "*/lib/compress",
            "*/lib/decompress",
        },
        cflags = { "-DZSTD_DISABLE_ASM=1" },
        -- _GNU_SOURCE not on Windows: with it dictBuilder/cover.c calls qsort_r, which the Microsoft runtime
        -- does not have (it has qsort_s, which cover.c takes without the macro).
        linux  = { cflags = { "-D_GNU_SOURCE" } },
        macosx = { cflags = { "-D_GNU_SOURCE" } },
        sources = {
            "*/lib/common/*.c",
            "*/lib/compress/*.c",
            "*/lib/decompress/*.c",
            -- zdict.h is one of the public headers: the trainer it declares is part of libzstd.
            "*/lib/dictBuilder/*.c",
            "!*/lib/common/zstd_trace.c",
        },
        targets = { ["zstd"] = { kind = "lib" } },
        deps    = {},
    },
}
