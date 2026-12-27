-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- compat.nuklear -- Nuklear 4.13.4, an immediate-mode GUI toolkit in one C header (MIT or Unlicense), independent of
-- any window system or renderer.
--
-- SHAPE: the implementation is one generated unit (NK_IMPLEMENTATION). The only public header is nuklear.h, through a
-- forwarding header that fixes the options: several of them change the layout of struct nk_context, so the
-- implementation and every user have to see the same ones. They are the set upstream's demos build with: fixed
-- integer types, standard IO and varargs, the default allocator, vertex buffer output, font baking and the default
-- font. The copies of stb_rect_pack and stb_truetype inside nuklear.h are made static (STBRP_STATIC, STBTT_STATIC):
-- no stbrp_* or stbtt_* symbol leaves this package, so it links beside compat.stb.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "nuklear",
    description = "Nuklear -- immediate-mode GUI toolkit in C (static)",
    licenses    = { "MIT OR Unlicense" },
    repo        = "https://github.com/Immediate-Mode-UI/Nuklear",
    type        = "package",

    xpm = {
        linux = {
            ["4.13.4"] = {
                url    = "https://github.com/Immediate-Mode-UI/Nuklear/archive/refs/tags/v4.13.4.tar.gz",
                sha256 = "1ce8e78346017518810e3307d85e0b8f701e5ee2f5c34ab9203d99f2ab73ff77",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language        = "c++23",
        import_std      = false,
        c_standard      = "c11",
        license_files   = { "*/LICENSE" },
        include_dirs    = { "mcpp_generated/public" },
        generated_files = {
            ["mcpp_generated/public/nuklear.h"] = [==[
/* compat.nuklear: upstream's nuklear.h with the options its implementation is built with. */
#ifndef NK_INCLUDE_FIXED_TYPES
#define NK_INCLUDE_FIXED_TYPES
#endif
#ifndef NK_INCLUDE_STANDARD_IO
#define NK_INCLUDE_STANDARD_IO
#endif
#ifndef NK_INCLUDE_STANDARD_VARARGS
#define NK_INCLUDE_STANDARD_VARARGS
#endif
#ifndef NK_INCLUDE_DEFAULT_ALLOCATOR
#define NK_INCLUDE_DEFAULT_ALLOCATOR
#endif
#ifndef NK_INCLUDE_VERTEX_BUFFER_OUTPUT
#define NK_INCLUDE_VERTEX_BUFFER_OUTPUT
#endif
#ifndef NK_INCLUDE_FONT_BAKING
#define NK_INCLUDE_FONT_BAKING
#endif
#ifndef NK_INCLUDE_DEFAULT_FONT
#define NK_INCLUDE_DEFAULT_FONT
#endif
#include "../../Nuklear-4.13.4/nuklear.h"
]==],
            ["mcpp_generated/nuklear_impl.c"] = [==[
#define STBRP_STATIC
#define STBTT_STATIC
#define NK_IMPLEMENTATION
#include "nuklear.h"
]==],
        },
        sources         = { "mcpp_generated/nuklear_impl.c" },
        targets         = { nuklear = { kind = "lib" } },
        deps            = {},
        linux = {
            ldflags = { "-lm" },
        },
    },
}
