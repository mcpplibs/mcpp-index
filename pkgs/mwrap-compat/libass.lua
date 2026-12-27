-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- compat.libass -- libass 0.17.5, the ASS/SSA subtitle renderer: the source list of libass/Makefile_library.am, built
-- as a static library on compat.freetype, compat.fribidi, compat.harfbuzz and compat.libunibreak.
--
-- System font providers: CoreText on macOS and DirectWrite on Windows, as upstream. On Linux upstream's provider is
-- fontconfig, which the collection does not have: built as with --disable-require-system-font-provider, so fonts are
-- the ones a program adds (ass_add_font, a fonts directory, a default font file) or a script embeds.
--
-- Built without the x86 and AArch64 assembly (--disable-asm): the x86 one needs nasm. Character set conversion of
-- subtitle files (ass_read_file's codepage) uses glibc's iconv on Linux and compat.libiconv on macOS and Windows.
--
-- License: ISC (COPYING).
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "libass",
    description = "libass: ASS/SSA subtitle renderer (static)",
    licenses    = { "ISC" },
    repo        = "https://github.com/libass/libass",
    type        = "package",

    xpm = {
        linux = {
            ["0.17.5"] = {
                url = {
                    GLOBAL = "https://github.com/libass/libass/releases/download/0.17.5/libass-0.17.5.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/libass/releases/download/0.17.5/libass-0.17.5.tar.gz",
                },
                sha256 = "caab4b993dd7be6187c55623b789ed75dddefea6e65938af134637c732fe094a",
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
        c_standard    = "gnu11",
        license_files = { "*/COPYING" },
        generated_files = {
            ["mcpp_generated/private/config.h"] =
[==[
#ifndef MCPP_LIBASS_CONFIG_H
#define MCPP_LIBASS_CONFIG_H
#define CONFIG_ASM 0
#define CONFIG_LARGE_TILES 0
#define CONFIG_UNIBREAK 1
#define CONFIG_ICONV 1
#define CONFIG_SOURCEVERSION "tarball: 0.17.5"
#if !defined(_WIN32)
#define HAVE_STRDUP 1
#define HAVE_STRNDUP 1
#endif
#if defined(__APPLE__)
#define CONFIG_CORETEXT 1
#endif
#if defined(_WIN32)
#define CONFIG_DIRECTWRITE 1
#endif
#endif
]==],
            ["mcpp_generated/public/ass/ass.h"] = '#include "../../../libass-0.17.5/libass/ass.h"\n',
            ["mcpp_generated/public/ass/ass_types.h"] = '#include "../../../libass-0.17.5/libass/ass_types.h"\n',
        },
        -- private_include_dirs names the entries of include_dirs that stop at this package's boundary.
        include_dirs         = { "mcpp_generated/public", "mcpp_generated/private", "*/libass" },
        private_include_dirs = { "mcpp_generated/private", "*/libass" },
        sources       = {
            "*/libass/ass.c",
            "*/libass/ass_arabic_charmap.c",
            "*/libass/ass_bitmap.c",
            "*/libass/ass_bitmap_engine.c",
            "*/libass/ass_blur.c",
            "*/libass/ass_cache.c",
            "*/libass/ass_drawing.c",
            "*/libass/ass_filesystem.c",
            "*/libass/ass_font.c",
            "*/libass/ass_fontselect.c",
            "*/libass/ass_library.c",
            "*/libass/ass_outline.c",
            "*/libass/ass_parse.c",
            "*/libass/ass_rasterizer.c",
            "*/libass/ass_render.c",
            "*/libass/ass_render_api.c",
            "*/libass/ass_shaper.c",
            "*/libass/ass_string.c",
            "*/libass/ass_strtod.c",
            "*/libass/ass_utils.c",
            "*/libass/c/c_be_blur.c",
            "*/libass/c/c_blend_bitmaps.c",
            "*/libass/c/c_blur.c",
            "*/libass/c/c_rasterizer.c",
        },
        targets       = { ass = { kind = "lib" } },
        deps          = {
            ["compat.freetype"]    = "^2.13.3",
            ["compat.fribidi"]     = "^1.0.16",
            ["compat.harfbuzz"]    = "^14.3.0",
            ["compat.libunibreak"] = "^8.0.1",
        },

        linux = {
            cflags  = { "-D_GNU_SOURCE", "-fno-math-errno" },
            ldflags = { "-lm" },
        },

        macosx = {
            sources = { "*/libass/ass_coretext.c" },
            cflags  = { "-fno-math-errno" },
            ldflags = { "-framework", "CoreText", "-framework", "CoreFoundation" },
            deps    = { ["compat.libiconv"] = "^1.19.1" },
        },

        windows = {
            sources = { "*/libass/ass_directwrite.c" },
            deps    = { ["compat.libiconv"] = "^1.19.1" },
            runtime = { libraries = { "gdi32", "user32" } },
        },

        target_cfg = {
            ['cfg(compiler = "msvc")'] = { cflags = { "/std:c17" } },
        },
    },
}
