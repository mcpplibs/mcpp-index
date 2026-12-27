-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- compat.sdl3-ttf: SDL_ttf 3, TrueType and OpenType text for SDL, built from the upstream release over compat.sdl3,
-- compat.freetype and compat.harfbuzz, so a program holds one SDL, one FreeType and one HarfBuzz. Text is shaped with
-- HarfBuzz (TTF_USE_HARFBUZZ). Color emoji in the SVG table are not drawn (TTF_USE_PLUTOSVG is off: the index has no
-- plutosvg); COLR and bitmap color glyphs are FreeType's. The bundled stb_rect_pack.h has internal linkage, and the
-- hash table of the sources is renamed by upstream's SDL_hashtable_names.h, apart from SDL's own.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "sdl3-ttf",
    description = "SDL_ttf 3: TrueType and OpenType text rendering for SDL",
    licenses    = {"Zlib", "MIT"},
    repo        = "https://github.com/libsdl-org/SDL_ttf",
    type        = "package",

    xpm = {
        linux = {
            ["3.2.2"] = {
                url    = "https://github.com/libsdl-org/SDL_ttf/releases/download/release-3.2.2/SDL3_ttf-3.2.2.tar.gz",
                sha256 = "63547d58d0185c833213885b635a2c0548201cc8f301e6587c0be1a67e1e045d",
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language     = "c++23",
        import_std   = false,
        include_dirs = {"*/include"},
        sources = {
            "*/src/SDL_gpu_textengine.c",
            "*/src/SDL_hashtable.c",
            "*/src/SDL_hashtable_ttf.c",
            "*/src/SDL_renderer_textengine.c",
            "*/src/SDL_surface_textengine.c",
            "*/src/SDL_ttf.c",
        },
        cflags  = { "-DTTF_USE_HARFBUZZ=1" },
        targets = { ["sdl3-ttf"] = { kind = "lib" } },
        deps    = {
            -- The release the collection's sdl3 package (mcpplibs.mwrap.sdl3) is built on, or a later 3.4.
            ["compat.sdl3"]     = "^3.4.18",
            ["compat.freetype"] = "^2.13.3",
            ["compat.harfbuzz"] = "^14.3.0",
        },
    },
}
