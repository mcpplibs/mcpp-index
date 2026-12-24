-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- compat.sdl3-image: SDL_image 3, image loading and saving for SDL, built from the upstream release over compat.sdl3
-- and the image libraries of the index, so a program holds one SDL and one copy of each codec.
--
-- The formats are fixed; none is loaded at run time:
--   PNG and APNG (compat.libpng), TIFF (compat.libtiff), AVIF still and animated (compat.libavif, whose codec is the decoder dav1d: saving AVIF reports an error
--   because no AV1 encoder is built), JPEG (SDL_image's own copy of stb_image and tiny_jpeg: the index has no libjpeg
--   package, and stb_image is compiled into one file with internal linkage), ANI, BMP, GIF, LBM, PCX, PNM, QOI, SVG,
--   TGA, XCF, XPM and XV (built in).
-- WebP is the one switch, the feature `webp`: SDL_image needs libwebp's demultiplexer and multiplexer, which are
-- features of compat.libwebp, and a descriptor cannot ask a dependency for a feature. Ask for all three together:
--   compat.sdl3-image = { version = "3.4.10", features = ["webp"] }
--   compat.libwebp    = { version = "1.5.0", features = ["demux", "mux"] }
-- Without it the WebP functions report that SDL_image was built without WebP support. The collection's sdl3_image
-- feature turns all three on.
-- JPEG XL is off: the index has no libjxl. macOS uses the same decoders as Linux and Windows, not ImageIO
-- (SDL_IMAGE_USE_COMMON_BACKEND).
--
-- qoi_encode and qoi_decode of the bundled qoi.h are renamed: compat.qoi defines the same two names.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "sdl3-image",
    description = "SDL_image 3: image loading and saving for SDL",
    licenses    = {"Zlib", "MIT"},
    repo        = "https://github.com/libsdl-org/SDL_image",
    type        = "package",

    xpm = {
        linux = {
            ["3.4.10"] = {
                url    = "https://github.com/libsdl-org/SDL_image/releases/download/release-3.4.10/SDL3_image-3.4.10.tar.gz",
                sha256 = "081f583c499b34e0b573d84b7e13cdb6f74328eb35510e1a38504f22a20f7ebb",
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
            "*/src/IMG.c",
            "*/src/IMG_WIC.c",
            "*/src/IMG_ani.c",
            "*/src/IMG_anim_decoder.c",
            "*/src/IMG_anim_encoder.c",
            "*/src/IMG_avif.c",
            "*/src/IMG_bmp.c",
            "*/src/IMG_gif.c",
            "*/src/IMG_gpu.c",
            "*/src/IMG_jpg.c",
            "*/src/IMG_jxl.c",
            "*/src/IMG_lbm.c",
            "*/src/IMG_libpng.c",
            "*/src/IMG_pcx.c",
            "*/src/IMG_png.c",
            "*/src/IMG_pnm.c",
            "*/src/IMG_qoi.c",
            "*/src/IMG_stb.c",
            "*/src/IMG_svg.c",
            "*/src/IMG_tga.c",
            "*/src/IMG_tif.c",
            "*/src/IMG_webp.c",
            "*/src/IMG_xcf.c",
            "*/src/IMG_xpm.c",
            "*/src/IMG_xv.c",
            "*/src/xmlman.c",
        },
        cflags = {
            "-DSDL_IMAGE_USE_COMMON_BACKEND", "-DUSE_STBIMAGE", "-DSDL_IMAGE_LIBPNG",
            "-DLOAD_ANI", "-DLOAD_AVIF", "-DLOAD_BMP", "-DLOAD_GIF", "-DLOAD_JPG", "-DLOAD_LBM", "-DLOAD_PCX",
            "-DLOAD_PNG", "-DLOAD_PNM", "-DLOAD_QOI", "-DLOAD_SVG", "-DLOAD_TGA", "-DLOAD_TIF",
            "-DLOAD_XCF", "-DLOAD_XPM", "-DLOAD_XV",
            "-DSAVE_ANI=1", "-DSAVE_AVIF=1", "-DSAVE_BMP=1", "-DSAVE_GIF=1", "-DSAVE_JPG=1", "-DSAVE_PNG=1",
            "-DSAVE_TGA=1",
            "-Dqoi_encode=SDL3_image_qoi_encode", "-Dqoi_decode=SDL3_image_qoi_decode",
        },
        targets = { ["sdl3-image"] = { kind = "lib" } },
        deps    = {
            -- The release the collection's sdl3 package (mcpplibs.mwrap.sdl3) is built on, or a later 3.4.
            ["compat.sdl3"]    = "^3.4.18",
            ["compat.libpng"]  = "^1.6.43",
            ["compat.libtiff"] = "^4.7.2",
            ["compat.libavif"] = "^1.4.2",
        },
        features = {
            ["webp"] = {
                defines = { "LOAD_WEBP", "SAVE_WEBP=1" },
                deps    = { ["compat.libwebp"] = "^1.5.0" },
            },
        },
    },
}
