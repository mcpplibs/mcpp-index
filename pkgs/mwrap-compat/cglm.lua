-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.cglm — OpenGL Mathematics (glm) for C, compiled glmc_* call ABI (MIT).
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "cglm",
    description = "OpenGL Mathematics (glm) for C: vectors, matrices, quaternions and projections",
    licenses    = { "MIT" },
    repo        = "https://github.com/recp/cglm",
    type        = "package",

    xpm = {
        linux = {
            ["0.9.7"] = {
                url = {
                    GLOBAL = "https://github.com/recp/cglm/archive/refs/tags/v0.9.7.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/cglm/releases/download/0.9.7/cglm-0.9.7.tar.gz",
                },
                sha256 = "cc0862eee2885d2a2b4870eb29b97c6e9b9ebc7c66e8854e1fa8f3d18d9d8475",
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
        include_dirs  = { "mcpp_generated/include", "*/include" },
        generated_files = {
            ["mcpp_generated/include/cglm/call.h"] = [==[
#pragma once
#if defined(__cplusplus)
// cglm/call.h opens extern "C" before including common.h and call/io.h; pre-include
// C standard headers here so GCC 16 libstdc++ keeps C++ linkage with import std.
#  include <stdint.h>
#  include <stddef.h>
#  include <stdlib.h>
#  include <math.h>
#  include <float.h>
#  include <stdbool.h>
#  include <stdalign.h>
#  include <stdio.h>
#endif
// The upstream header by its path: cglm/ itself is not an include directory, where io.h or types.h would
// shadow a system header.
#if __has_include("../../../cglm-0.9.7/include/cglm/call.h")
#include "../../../cglm-0.9.7/include/cglm/call.h"
#else
#include "../../../include/cglm/call.h"
#endif
]==],
        },
        sources       = { "*/src/*.c", "*/src/clipspace/*.c" },
        -- CGLM_ALL_UNALIGNED, here and for consumers: GCC 16 drops the alignment attribute of a typedef (vec4) read through a
        -- module, so an importer may put a vector at any float boundary.
        cflags        = { "-DCGLM_STATIC", "-DCGLM_ALL_UNALIGNED" },
        features = {
            ["default"] = { implies = { "static" } },
            ["static"]  = { defines = { "CGLM_STATIC", "CGLM_ALL_UNALIGNED" } },
        },
        targets       = { cglm = { kind = "lib" } },
        deps          = {},
        linux = {
            ldflags = { "-lm" },
        },
    },
}
