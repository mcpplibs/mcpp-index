-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.libspng — Simple PNG decoding and encoding C library using compat.zlib (BSD-2-Clause).
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "libspng",
    description = "Simple, modern libpng alternative for decoding and encoding PNG images",
    licenses    = { "BSD-2-Clause" },
    repo        = "https://github.com/randy408/libspng",
    type        = "package",

    xpm = {
        linux = {
            ["0.7.4"] = {
                url = {
                    GLOBAL = "https://github.com/randy408/libspng/archive/refs/tags/v0.7.4.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/libspng/releases/download/0.7.4/libspng-0.7.4.tar.gz",
                },
                sha256 = "47ec02be6c0a6323044600a9221b049f63e1953faf816903e7383d4dc4234487",
                -- 1: <spng.h> includes the standard headers before upstream's extern "C" block.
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
        include_dirs  = { "mcpp_generated/include" },
        generated_files = {
            ["mcpp_generated/include/spng.h"] = [[
#pragma once
/* spng.h includes these inside its extern "C" block. Here they come first, with their own linkage, so that a C++ unit
   can include <spng.h> beside `import std;` or a module that has them (GCC: "conflicting language linkage"). */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include "../../libspng-0.7.4/spng/spng.h"
]],
        },
        sources       = { "*/spng/spng.c" },
        cflags        = { "-DSPNG_STATIC" },
        features = {
            ["default"] = { implies = { "static" } },
            ["static"]  = { defines = { "SPNG_STATIC" } },
        },
        targets       = { spng = { kind = "lib" } },
        deps          = { ["compat.zlib"] = "^1.3.2" },
        linux = {
            ldflags = { "-lm" },
        },
    },
}
