-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.stb — Sean Barrett's stb single-file libraries in C, no dependencies,
-- public domain (Unlicense-style) or MIT, at the reader's choice.
--
--   stb_image.h        2.34   image decoding: JPEG, PNG, TGA, BMP, PSD, GIF, HDR, PIC, PNM.
--   stb_image_write.h  1.19   image writing: PNG, JPEG, BMP, TGA, HDR.
--   stb_truetype.h     1.28   TrueType / OpenType font parsing, glyph rasterisation, atlas baking.
--   stb_rect_pack.h    1.02   2D rectangle packer (texture atlases).
--   stb_vorbis.c       1.25   Ogg Vorbis decoding.
--   stb_dxt.h          1.13   DXT1/DXT5/BC4/BC5 texture compression (Fabian "ryg" Giesen).
--   stb_perlin.h       0.6    Perlin / simplex-style noise.
--
-- SHAPE: single-file libraries. Each header holds the declarations and, behind
-- STB_<NAME>_IMPLEMENTATION, the implementation (stb_vorbis.c is both, and is
-- compiled as it is, unless STB_VORBIS_HEADER_ONLY is defined). Upstream ships
-- no implementation .c, so this package generates one TU per library and
-- compiles them into one static library. A consumer writes `#include <stb_image.h>`
-- (`<stb_vorbis.c>`, ...) and links: the spelling upstream's README uses.
--
-- CONSEQUENCE FOR CONSUMERS: do NOT define STB_IMAGE_IMPLEMENTATION,
-- STB_IMAGE_WRITE_IMPLEMENTATION, STB_TRUETYPE_IMPLEMENTATION,
-- STB_RECT_PACK_IMPLEMENTATION, STB_DXT_IMPLEMENTATION or
-- STB_PERLIN_IMPLEMENTATION, and define STB_VORBIS_HEADER_ONLY before
-- including <stb_vorbis.c>. The implementations are already compiled into this
-- package's lib; defining one again duplicates its symbols, a LINK error that
-- surfaces late. The headers are used as declarations only, so the
-- feature-selection macros of the implementation side (STBI_NO_PNG,
-- STBI_ONLY_JPEG, STBI_MALLOC, STBTT_malloc, ...) are the package's defaults:
-- nothing is defined, every format and every stdio entry point is on.
--
-- stb_ds.h (typesafe containers through macros), stb_textedit.h, stb_c_lexer.h,
-- stb_easy_font.h and the other headers of the repository are not part of this
-- package: they are macro or user-configuration driven and are not libraries
-- with a compiled interface. stb_image_resize and stb_sprintf live in
-- repositories of their own upstream.
--
-- VERSIONING: upstream cuts no tags and no releases; development is a linear
-- series of commits on master. This pins the commit archive of 21866938dc82
-- (2026-12-11) under a DATE version, as compat.nanosvg and compat.khrplatform
-- do for their untagged upstreams. A bump moves the commit by hand and re-reads
-- the libraries' own version numbers above.
--
-- kind = "lib": a static library; the headers declare everything `extern`
-- (no dllimport), and the code is plain C that takes its platform choices from
-- the compiler's own predefined macros.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "stb",
    description = "stb (2026.12.11) — Sean Barrett's single-file public domain libraries in C: stb_image, stb_image_write, stb_truetype, stb_rect_pack, stb_vorbis, stb_dxt, stb_perlin",
    licenses    = {"MIT", "Unlicense"},
    repo        = "https://github.com/nothings/stb",
    type        = "package",

    xpm = {
        linux = {
            ["2026.12.11"] = {
                url = {
                    GLOBAL = "https://github.com/nothings/stb/archive/21866938dc8288aec83f31bb02e655a0d3847cd7.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/stb/releases/download/2026.12.11/stb-2026.12.11.tar.gz",
                },
                sha256 = "53acae7521c3456309e5ca44a738819040e2c458b1a8e808d2950abbea5e146c",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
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
        -- Upstream's spelling: `<stb_image.h>`, `<stb_vorbis.c>`, ...
        include_dirs = { "*" },
        -- One implementation TU for each library, so that a macro one of them
        -- defines (stb_vorbis defines short ones) never reaches another.
        generated_files = {
            ["mcpp_generated/stb_image_impl.c"] = [==[
#define STB_IMAGE_IMPLEMENTATION
#include <stb_image.h>
]==],
            ["mcpp_generated/stb_image_write_impl.c"] = [==[
#define STB_IMAGE_WRITE_IMPLEMENTATION
#include <stb_image_write.h>
]==],
            ["mcpp_generated/stb_truetype_impl.c"] = [==[
#define STB_TRUETYPE_IMPLEMENTATION
#include <stb_truetype.h>
]==],
            ["mcpp_generated/stb_rect_pack_impl.c"] = [==[
#define STB_RECT_PACK_IMPLEMENTATION
#include <stb_rect_pack.h>
]==],
            ["mcpp_generated/stb_vorbis_impl.c"] = [==[
#include <stb_vorbis.c>
]==],
            ["mcpp_generated/stb_dxt_impl.c"] = [==[
#define STB_DXT_IMPLEMENTATION
#include <stb_dxt.h>
]==],
            ["mcpp_generated/stb_perlin_impl.c"] = [==[
#define STB_PERLIN_IMPLEMENTATION
#include <stb_perlin.h>
]==],
        },
        sources = {
            "mcpp_generated/stb_image_impl.c",
            "mcpp_generated/stb_image_write_impl.c",
            "mcpp_generated/stb_truetype_impl.c",
            "mcpp_generated/stb_rect_pack_impl.c",
            "mcpp_generated/stb_vorbis_impl.c",
            "mcpp_generated/stb_dxt_impl.c",
            "mcpp_generated/stb_perlin_impl.c",
        },
        -- Linked into shared objects by its consumers: position independent;
        -- the maths functions (floor, pow, sqrt, fabs) come from libm.
        linux   = { cflags = { "-fPIC" }, ldflags = { "-lm" } },
        macosx  = { cflags = { "-fPIC" } },
        -- No -fPIC on Windows: PE/COFF has no such distinction, and clang
        -- rejects it for the MSVC target.
        targets = { stb = { kind = "lib" } },
        deps    = {},
    },
}
