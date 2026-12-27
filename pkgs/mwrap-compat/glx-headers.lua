-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.glx-headers — GL and GLX API headers, from libglvnd.
--
-- Fills a real hole: `GL/glx.h` is NOT part of the Khronos OpenGL-Registry, so
-- `compat.opengl` cannot supply it (that package's `*/api` carries glcorearb.h,
-- glext.h, glxext.h, wgl.h — no glx.h). On Linux the canonical provider is
-- libglvnd, which is also the package the GL runtime plan already names as the
-- wanted dispatch provider (.agents/docs/2026-06-03-gl-runtime-packages-plan.md).
-- Only its headers are taken here; the dispatch libraries remain out of scope,
-- and `compat.glx-runtime` continues to own the runtime side.
--
-- `compat.sdl2` needs this: SDL's X11 video driver includes <GL/glx.h> from
-- SDL_x11opengl.h whenever SDL_VIDEO_OPENGL_GLX is on, and without it the whole
-- X11 backend fails to compile. (compat.glfw does not, because GLFW vendors its
-- own minimal GLX declarations in src/glx_context.h.)
--
-- Header-only, the `compat.opengl` shape: one include root plus an anchor TU so
-- the package still produces a buildable lib target.
--
-- Consumers get `GL/glx.h` and, as `mcpp/legacy_gl.h`, libglvnd's desktop `gl.h` with its fixed-function calls.
-- libglvnd's tree also has EGL, GLES and KHR headers and internal helpers (compiler.h, glheader.h): on the include
-- path they stood in front of compat.opengl's and compat.khrplatform's, and which one a program read depended on
-- the order of its directories. `<GL/gl.h>` is compat.opengl's name, which takes `mcpp/legacy_gl.h` when this
-- package is in the program; `GL/glext.h` and `GL/glxext.h` are compat.opengl's too.

package = {
    spec        = "1",
    namespace   = "compat",
    name        = "glx-headers",
    description = "GL and GLX API headers (libglvnd) — provides GL/glx.h",
    licenses    = {"MIT"},
    repo        = "https://github.com/NVIDIA/libglvnd",
    type        = "package",

    xpm = {
        linux = {
            ["1.7.0"] = {
                url = {
                    GLOBAL = "https://github.com/NVIDIA/libglvnd/archive/refs/tags/v1.7.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/glx-headers/releases/download/1.7.0/glx-headers-1.7.0.tar.gz",
                },
                sha256 = "073e7292788d4d3eeb45ea6c7bdcce9bfdb3b3eef8d7dbd47f2f30dce046ef98",
                -- 1: GL/glx.h alone is public; GL/gl.h is compat.opengl's.
                revision = 2,
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language     = "c++23",
        import_std   = false,
        c_standard   = "c11",
        include_dirs = { "mcpp_generated/public", "*/include" },
        private_include_dirs = { "*/include" },
        generated_files = {
            ["mcpp_generated/public/mcpp/legacy_gl.h"] =
                "#include \"../../../libglvnd-1.7.0/include/GL/gl.h\"\n",
            ["mcpp_generated/public/GL/glx.h"] =
                "#include \"../../../libglvnd-1.7.0/include/GL/glx.h\"\n",
            ["mcpp_generated/glx_headers_anchor.c"] =
                "int mcpp_compat_glx_headers_anchor(void) { return 0; }\n",
        },
        sources = { "mcpp_generated/glx_headers_anchor.c" },
        targets = { ["glx-headers"] = { kind = "lib" } },
        -- GL/glx.h includes <X11/Xlib.h> and <X11/Xutil.h>.
        deps = {
            ["compat.opengl"]    = "2026.05.31",
            ["compat.x11"]       = "1.8.13",
            ["compat.xorgproto"] = "2025.1",
        },
    },
}
