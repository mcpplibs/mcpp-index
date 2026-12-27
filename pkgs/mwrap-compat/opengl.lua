-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "opengl",
    description = "Khronos OpenGL API headers for mcpp packages",
    licenses    = {"MIT"},
    repo        = "https://github.com/KhronosGroup/OpenGL-Registry",
    type        = "package",

    xpm = {
        linux = {
            ["2026.05.31"] = {
                url    = {
                    GLOBAL = "https://github.com/KhronosGroup/OpenGL-Registry/archive/a30033d3e812c9bf10094f1010374a6b15e192eb.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/opengl/releases/download/2026.05.31/opengl-2026.05.31.tar.gz",
                },
                sha256 = "3dadc4ccfe4b8d3a798fb405b7067304420ff997505b67041f3edfeecc3228ae",
                -- 1: GL/gl.h is the desktop header of compat.glx-headers where that package is in the program.
                revision = 1,
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language     = "c++23",
        import_std   = false,
        c_standard   = "c11",
        include_dirs = {"*/api", "mcpp_generated/include"},
        generated_files = {
            -- One provider of <GL/gl.h> whichever directory is searched first: the core profile, or, with
            -- compat.glx-headers in the program, the desktop header it publishes as <mcpp/legacy_gl.h>.
            ["mcpp_generated/include/GL/gl.h"] = "#pragma once\n#if __has_include(<mcpp/legacy_gl.h>)\n#include <mcpp/legacy_gl.h>\n#else\n#include <GL/glcorearb.h>\n#endif\n",
            ["mcpp_generated/opengl_empty.c"] = "int mcpp_compat_opengl_headers_anchor(void) { return 0; }\n",
        },
        sources = {"mcpp_generated/opengl_empty.c"},
        targets = { ["opengl"] = { kind = "lib" } },
        deps    = {
            ["compat.khrplatform"] = "2026.05.31",
        },
    },
}
