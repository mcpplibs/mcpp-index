-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.flac — libFLAC 1.5.0 lossless audio codec (BSD-3-Clause, no Ogg container, portable C).
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "flac",
    description = "Free Lossless Audio Codec library (libFLAC, without Ogg container support)",
    licenses    = { "BSD-3-Clause" },
    repo        = "https://github.com/xiph/flac",
    type        = "package",

    xpm = {
        linux = {
            ["1.5.0"] = {
                url = {
                    GLOBAL = "https://github.com/xiph/flac/archive/refs/tags/1.5.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/flac/releases/download/1.5.0/flac-1.5.0.tar.gz",
                },
                sha256 = "aea54ed186ad07a34750399cb27fc216a2b62d0ffcd6dc2e3064a3518c3146f8",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language             = "c++23",
        import_std           = false,
        c_standard           = "c11",
        license_files        = { "*/COPYING.Xiph" },
        -- The private directories are in each platform block: there they reach this package's own translation units only.
        include_dirs         = { "*/include" },

        generated_files = {
            ["mcpp_generated/config.h"] = [==[
#ifndef MCPP_COMPAT_FLAC_CONFIG_H
#define MCPP_COMPAT_FLAC_CONFIG_H

#define PACKAGE_VERSION "1.5.0"
#define PACKAGE_NAME "flac"
#define PACKAGE_STRING "flac 1.5.0"
#define CPU_IS_BIG_ENDIAN 0
#define WORDS_BIGENDIAN 0
#define ENABLE_64_BIT_WORDS 0
#define OGG_FOUND 0
#define FLAC__HAS_OGG 0
#define FLAC__HAS_X86INTRIN 0
#define FLAC__HAS_NEONINTRIN 0
#define FLAC__HAS_A64NEONINTRIN 0
#define FLAC__NO_ASM 1
#define HAVE_LROUND 1
#define HAVE_STDINT_H 1
#define HAVE_STDLIB_H 1
#define HAVE_STRING_H 1
#define HAVE_INTTYPES_H 1
#define HAVE_SYS_STAT_H 1
#define HAVE_SYS_TYPES_H 1
#define SIZEOF_VOIDP 8
#define SIZEOF_OFF_T 8

#if defined(__APPLE__)
#define FLAC__SYS_DARWIN 1
#define HAVE_FSEEKO 1
#define HAVE_SYS_PARAM_H 1
#define HAVE_UNISTD_H 1
#define HAVE_BSWAP16 1
#define HAVE_BSWAP32 1
#define _DARWIN_USE_64_BIT_INODE 1
#elif defined(__linux__)
#define FLAC__SYS_LINUX 1
#define HAVE_FSEEKO 1
#define HAVE_SYS_PARAM_H 1
#define HAVE_UNISTD_H 1
#define HAVE_BYTESWAP_H 1
#define HAVE_BSWAP16 1
#define HAVE_BSWAP32 1
#ifndef _GNU_SOURCE
#define _GNU_SOURCE 1
#endif
#define _FILE_OFFSET_BITS 64
#endif

#ifndef _LARGEFILE_SOURCE
#define _LARGEFILE_SOURCE 1
#endif

#endif
]==],
        },

        sources = {
            "*/src/libFLAC/bitmath.c",
            "*/src/libFLAC/bitreader.c",
            "*/src/libFLAC/bitwriter.c",
            "*/src/libFLAC/cpu.c",
            "*/src/libFLAC/crc.c",
            "*/src/libFLAC/fixed.c",
            "*/src/libFLAC/float.c",
            "*/src/libFLAC/format.c",
            "*/src/libFLAC/lpc.c",
            "*/src/libFLAC/md5.c",
            "*/src/libFLAC/memory.c",
            "*/src/libFLAC/metadata_iterators.c",
            "*/src/libFLAC/metadata_object.c",
            "*/src/libFLAC/stream_decoder.c",
            "*/src/libFLAC/stream_encoder.c",
            "*/src/libFLAC/stream_encoder_framing.c",
            "*/src/libFLAC/window.c",
        },
        cflags = { "-DHAVE_CONFIG_H", "-DFLAC__NO_DLL", "-DFLAC__NO_ASM" },

        linux = {
            include_dirs         = { "mcpp_generated", "*/src/libFLAC/include" },
            private_include_dirs = { "mcpp_generated", "*/src/libFLAC/include" },
            cflags  = { "-fPIC" },
            ldflags = { "-lm" },
        },
        macosx = {
            include_dirs         = { "mcpp_generated", "*/src/libFLAC/include" },
            private_include_dirs = { "mcpp_generated", "*/src/libFLAC/include" },
        },
        windows = {
            include_dirs         = { "mcpp_generated", "*/src/libFLAC/include" },
            private_include_dirs = { "mcpp_generated", "*/src/libFLAC/include" },
            sources = { "*/src/share/win_utf8_io/win_utf8_io.c" },
            cflags  = { "-D_CRT_SECURE_NO_WARNINGS", "-DWIN32_LEAN_AND_MEAN" },
        },

        -- Read MinGW stdio declarations before share/compat.h maps fseeko and ftello to their 64-bit variants.
        -- share/win_utf8_io/win_utf8_io.c calls malloc without <stdlib.h>, which Clang refuses.
        target_cfg = {
            ["cfg(all(windows, not(compiler = \"msvc\")))"] = { cflags = { "-include", "stdlib.h", "-include", "stdio.h" } },
            ["cfg(compiler = \"msvc\")"]                    = { cflags = { "/FIstdlib.h" } },
        },

        -- A static library: without this a Windows consumer of <FLAC/*.h> declares the functions dllimport.
        features = {
            ["default"] = { implies = { "static" } },
            ["static"]  = { defines = { "FLAC__NO_DLL" } },
        },

        targets = { FLAC = { kind = "lib" } },
        deps    = {},
    },
}
