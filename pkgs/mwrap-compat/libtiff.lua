-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.libtiff — libtiff 4.7.2, reading and writing TIFF images (libtiff license). The sources of upstream's
-- CMake build with its default internal codecs (CCITT, PackBits, LZW, ThunderScan, NeXT, LogLuv, MDI) and the
-- codecs whose libraries the collection has: Deflate and PixarLog (compat.zlib), LZMA (compat.xz), Zstandard
-- (compat.zstd) and WebP (compat.libwebp). JPEG and old JPEG (no libjpeg package), JBIG and LERC are off, and
-- libdeflate is not used. The C++ stream wrapper (libtiffxx, <tiffio.hxx>) is not built. The generated headers
-- are fixed here; platform differences are decided by the preprocessor inside them. As upstream, the library
-- reads files through the Win32 API on Windows (tif_win32.c) and through POSIX elsewhere (tif_unix.c).
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "libtiff",
    description = "LibTIFF, reading and writing TIFF images (static)",
    licenses    = { "libtiff" },
    repo        = "https://gitlab.com/libtiff/libtiff",
    type        = "package",

    xpm = {
        linux = {
            ["4.7.2"] = {
                url    = {
                    GLOBAL = "https://download.osgeo.org/libtiff/tiff-4.7.2.tar.xz",
                    CN     = "https://gitcode.com/mcpp-res/libtiff/releases/download/4.7.2/libtiff-4.7.2.tar.xz",
                },
                sha256 = "4996f0c4f93094719b1ca5c6279b20e588773ba8a247533e486416fb662ddb88",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language             = "c++23",
        import_std           = false,
        c_standard           = "c11",
        license_files        = { "*/LICENSE.md" },
        -- tif_config.h is for the sources alone.
        include_dirs         = { "*/libtiff", "mcpp_generated/include", "mcpp_generated/config" },
        private_include_dirs = { "mcpp_generated/config" },
        generated_files      = {
            ["mcpp_generated/include/tiffconf.h"] = [==[
#ifndef _TIFFCONF_
#define _TIFFCONF_

#include <stddef.h>
#include <stdint.h>
#include <inttypes.h>

#define TIFF_INT8_T int8_t
#define TIFF_INT16_T int16_t
#define TIFF_INT32_T int32_t
#define TIFF_INT64_T int64_t
#define TIFF_UINT8_T uint8_t
#define TIFF_UINT16_T uint16_t
#define TIFF_UINT32_T uint32_t
#define TIFF_UINT64_T uint64_t
#if SIZE_MAX == UINT64_MAX
#define TIFF_SSIZE_T int64_t
#else
#define TIFF_SSIZE_T int32_t
#endif

#define HAVE_IEEEFP 1
#define HOST_FILLORDER FILLORDER_LSB2MSB
#define HOST_BIGENDIAN 0

#define CCITT_SUPPORT 1
#define LOGLUV_SUPPORT 1
#define LZW_SUPPORT 1
#define NEXT_SUPPORT 1
#define PACKBITS_SUPPORT 1
#define PIXARLOG_SUPPORT 1
#define THUNDER_SUPPORT 1
#define ZIP_SUPPORT 1
#define STRIPCHOP_DEFAULT TIFF_STRIPCHOP
#define SUBIFD_SUPPORT 1
#define DEFAULT_EXTRASAMPLE_AS_ALPHA 1
#define CHECK_JPEG_YCBCR_SUBSAMPLING 1
#define MDI_SUPPORT 1

#define COLORIMETRY_SUPPORT
#define YCBCR_SUPPORT
#define CMYK_SUPPORT
#define ICC_SUPPORT
#define PHOTOSHOP_SUPPORT
#define IPTC_SUPPORT

#endif
]==],
            ["mcpp_generated/include/tiffvers.h"] = [==[
#define TIFFLIB_VERSION_STR "LIBTIFF, Version 4.7.2\nCopyright (c) 1988-1996 Sam Leffler\nCopyright (c) 1991-1996 Silicon Graphics, Inc."
#define TIFFLIB_VERSION 20260627

#define TIFFLIB_MAJOR_VERSION 4
#define TIFFLIB_MINOR_VERSION 7
#define TIFFLIB_MICRO_VERSION 2
#define TIFFLIB_VERSION_STR_MAJ_MIN_MIC "4.7.2"

#define TIFFLIB_AT_LEAST(major, minor, micro)                                  \
    (TIFFLIB_MAJOR_VERSION > (major) ||                                        \
     (TIFFLIB_MAJOR_VERSION == (major) && TIFFLIB_MINOR_VERSION > (minor)) ||  \
     (TIFFLIB_MAJOR_VERSION == (major) && TIFFLIB_MINOR_VERSION == (minor) &&  \
      TIFFLIB_MICRO_VERSION >= (micro)))
]==],
            ["mcpp_generated/config/tif_config.h"] = [==[
#ifndef MCPP_LIBTIFF_CONFIG_H
#define MCPP_LIBTIFF_CONFIG_H
#include "tiffconf.h"

#define CCITT_SUPPORT 1
#define CHECK_JPEG_YCBCR_SUBSAMPLING 1
#define HAVE_ASSERT_H 1
#define HAVE_FCNTL_H 1
#define HAVE_SYS_TYPES_H 1
#if defined(_WIN32)
#define HAVE_IO_H 1
#define HAVE_SETMODE 1
#define USE_WIN32_FILEIO 1
#else
#define HAVE_FSEEKO 1
#define HAVE_MMAP 1
#define HAVE_STRINGS_H 1
#define HAVE_UNISTD_H 1
#endif

#define LZMA_SUPPORT 1
#define WEBP_SUPPORT 1
#define ZSTD_SUPPORT 1

#define PACKAGE "tiff"
#define PACKAGE_BUGREPORT "tiff@lists.osgeo.org"
#define PACKAGE_NAME "LibTIFF Software"
#define PACKAGE_TARNAME "tiff"
#define PACKAGE_URL ""

#if SIZE_MAX == UINT64_MAX
#define SIZEOF_SIZE_T 8
#define TIFF_SSIZE_FORMAT PRId64
#else
#define SIZEOF_SIZE_T 4
#define TIFF_SSIZE_FORMAT PRId32
#endif
#if defined(__MINGW32__)
#define TIFF_SIZE_FORMAT PRIu64
#else
#define TIFF_SIZE_FORMAT "zu"
#endif
#define TIFF_MAX_DIR_COUNT 1048576
#define WORDS_BIGENDIAN 0
#endif
]==],
        },
        sources              = {
            "*/libtiff/tif_aux.c",
            "*/libtiff/tif_close.c",
            "*/libtiff/tif_codec.c",
            "*/libtiff/tif_color.c",
            "*/libtiff/tif_compress.c",
            "*/libtiff/tif_dir.c",
            "*/libtiff/tif_dirinfo.c",
            "*/libtiff/tif_dirread.c",
            "*/libtiff/tif_dirwrite.c",
            "*/libtiff/tif_dumpmode.c",
            "*/libtiff/tif_error.c",
            "*/libtiff/tif_extension.c",
            "*/libtiff/tif_fax3.c",
            "*/libtiff/tif_fax3sm.c",
            "*/libtiff/tif_flush.c",
            "*/libtiff/tif_getimage.c",
            "*/libtiff/tif_hash_set.c",
            "*/libtiff/tif_jbig.c",
            "*/libtiff/tif_jpeg.c",
            "*/libtiff/tif_jpeg_12.c",
            "*/libtiff/tif_lerc.c",
            "*/libtiff/tif_luv.c",
            "*/libtiff/tif_lzma.c",
            "*/libtiff/tif_lzw.c",
            "*/libtiff/tif_next.c",
            "*/libtiff/tif_ojpeg.c",
            "*/libtiff/tif_open.c",
            "*/libtiff/tif_packbits.c",
            "*/libtiff/tif_pixarlog.c",
            "*/libtiff/tif_predict.c",
            "*/libtiff/tif_print.c",
            "*/libtiff/tif_read.c",
            "*/libtiff/tif_strip.c",
            "*/libtiff/tif_swab.c",
            "*/libtiff/tif_thunder.c",
            "*/libtiff/tif_tile.c",
            "*/libtiff/tif_version.c",
            "*/libtiff/tif_warning.c",
            "*/libtiff/tif_webp.c",
            "*/libtiff/tif_write.c",
            "*/libtiff/tif_zip.c",
            "*/libtiff/tif_zstd.c",
        },
        linux                = {
            cflags  = { "-D_GNU_SOURCE", "-D_FILE_OFFSET_BITS=64" },
            sources = { "*/libtiff/tif_unix.c" },
            ldflags = { "-lm" },
        },
        macosx               = {
            sources = { "*/libtiff/tif_unix.c" },
        },
        windows              = {
            cflags  = { "-D_CRT_SECURE_NO_WARNINGS", "-D_CRT_SECURE_NO_DEPRECATE", "-D_CRT_NONSTDC_NO_DEPRECATE" },
            sources = { "*/libtiff/tif_win32.c" },
        },
        targets              = { tiff = { kind = "lib" } },
        deps                 = {
            ["compat.libwebp"] = "^1.5.0",
            ["compat.xz"]      = "^5.8.3",
            ["compat.zlib"]    = "^1.3.2",
            ["compat.zstd"]    = "^1.5.7",
        },
        -- mcpp does not pass c_standard to cl.exe.
        target_cfg           = { ["cfg(compiler = \"msvc\")"] = { cflags = { "/std:c17" } } },
    },
}
