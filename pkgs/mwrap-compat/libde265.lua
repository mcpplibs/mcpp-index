-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- libde265 1.1.3, the HEVC (H.265) decoder, built as upstream's CMakeLists builds its static library: the decoder
-- only (no encoder, no dec265, no sherlock265). On x86-64 the SSE4.1, AVX2 and AVX-512 files of x86/ are built with
-- their own target flags, as upstream does, and chosen at run time by cpuid; on other architectures the scalar code
-- (upstream has assembly for 32-bit ARM only). config.h and de265-version.h are written here. Consumers get
-- <libde265/de265.h> and <libde265/de265-version.h>; LIBDE265_STATIC_BUILD, which the headers need for a static
-- library on Windows, is a define every consumer gets.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "libde265",
    description = "libde265 HEVC decoder (static)",
    licenses    = {"LGPL-3.0-or-later"},
    repo        = "https://github.com/strukturag/libde265",
    type        = "package",

    xpm = {
        linux = {
            ["1.1.3"] = {
                url    = {
                    GLOBAL = "https://github.com/strukturag/libde265/releases/download/v1.1.3/libde265-1.1.3.tar.gz",
                    CN = "https://gitcode.com/mcpp-res-1/libde265/releases/download/1.1.3/libde265-1.1.3.tar.gz",
                },
                sha256 = "554228bd17788c99a7e63b37ab5634722190e6e2bf60c1dcb01cef328e133905",
                -- 1: added CN mirror (gitcode mcpp-res-1); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language      = "c++23",
        import_std    = false,
        license_files = { "*/COPYING" },
        include_dirs  = { "mcpp_generated/public", "mcpp_generated/include", "*", "*/libde265" },
        private_include_dirs = { "mcpp_generated/include", "*", "*/libde265" },
        sources = {
            "*/libde265/alloc_pool.cc",
            "*/libde265/bitstream.cc",
            "*/libde265/cabac.cc",
            "*/libde265/contextmodel.cc",
            "*/libde265/de265.cc",
            "*/libde265/deblock.cc",
            "*/libde265/decctx.cc",
            "*/libde265/dpb.cc",
            "*/libde265/fallback-dct.cc",
            "*/libde265/fallback-deblk.cc",
            "*/libde265/fallback-intrapred.cc",
            "*/libde265/fallback-motion.cc",
            "*/libde265/fallback.cc",
            "*/libde265/image-io.cc",
            "*/libde265/image.cc",
            "*/libde265/intrapred.cc",
            "*/libde265/md5.cc",
            "*/libde265/motion.cc",
            "*/libde265/nal-parser.cc",
            "*/libde265/nal.cc",
            "*/libde265/pps.cc",
            "*/libde265/quality.cc",
            "*/libde265/refpic.cc",
            "*/libde265/sao.cc",
            "*/libde265/scan.cc",
            "*/libde265/sei.cc",
            "*/libde265/slice.cc",
            "*/libde265/sps.cc",
            "*/libde265/threads.cc",
            "*/libde265/transform.cc",
            "*/libde265/util.cc",
            "*/libde265/visualize.cc",
            "*/libde265/vps.cc",
            "*/libde265/vui.cc",
        },
        cxxflags = { "-DHAVE_CONFIG_H", "-DLIBDE265_EXPORTS" },
        -- contextmodel.cc has a debug switch `bool D` with external linkage: a name any program may use.
        flags = { { glob = "*/libde265/contextmodel.cc", cxxflags = { "-DD=libde265_contextmodel_D" } } },
        targets = { ["de265"] = { kind = "lib" } },
        deps    = {},
        features = {
            ["default"]   = { implies = { "staticlib" } },
            ["staticlib"] = { defines = { "LIBDE265_STATIC_BUILD" } },
        },
        linux = {
            cxxflags = { "-pthread" },
            ldflags  = { "-pthread", "-lm" },
        },
        windows = {
            sources = { "*/extra/win32cond.c" },
            cflags  = { "-D_CRT_SECURE_NO_WARNINGS" },
            cxxflags = { "-D_CRT_SECURE_NO_WARNINGS", "-DNOMINMAX" },
        },
        target_cfg = {
            ['cfg(arch = "x86_64")'] = {
                sources = {
                    "*/libde265/x86/sse.cc",
                    "*/libde265/x86/sse-motion.cc",
                    "*/libde265/x86/sse-dct.cc",
                    "*/libde265/x86/sse-intrapred.cc",
                    "*/libde265/x86/sse-deblk.cc",
                    "*/libde265/x86/transform-avx2.cc",
                    "*/libde265/x86/transform-avx512.cc",
                },
            },
            ['cfg(all(arch = "x86_64", not(compiler = "msvc")))'] = {
                flags = {
                    { glob = "*/libde265/x86/sse-motion.cc", cxxflags = { "-msse4.1" } },
                    { glob = "*/libde265/x86/sse-dct.cc", cxxflags = { "-msse4.1" } },
                    { glob = "*/libde265/x86/sse-intrapred.cc", cxxflags = { "-msse4.1" } },
                    { glob = "*/libde265/x86/sse-deblk.cc", cxxflags = { "-msse4.1" } },
                    { glob = "*/libde265/x86/transform-avx2.cc", cxxflags = { "-mavx2" } },
                    { glob = "*/libde265/x86/transform-avx512.cc", cxxflags = { "-mavx512f", "-mavx512bw" } },
                },
            },
            ['cfg(all(arch = "x86_64", compiler = "msvc"))'] = {
                flags = {
                    { glob = "*/libde265/x86/transform-avx2.cc", cxxflags = { "/arch:AVX2" } },
                    { glob = "*/libde265/x86/transform-avx512.cc", cxxflags = { "/arch:AVX512" } },
                },
            },
        },
        generated_files = {
            ["mcpp_generated/include/config.h"] = [==[
#ifndef LIBDE265_CONFIG_H
#define LIBDE265_CONFIG_H
#if defined(__x86_64__) || (defined(_M_X64) && !defined(_M_ARM64EC))
#define HAVE_SSE4_1 1
#define HAVE_AVX2 1
#define HAVE_AVX512 1
#endif
#if !defined(__APPLE__)
#define HAVE_MALLOC_H 1
#endif
#if !defined(_WIN32)
#define HAVE_POSIX_MEMALIGN 1
#endif
#endif
]==],
            ["mcpp_generated/public/libde265/de265-version.h"] = [==[
#ifndef LIBDE265_VERSION_H
#define LIBDE265_VERSION_H

/* Numeric representation of the version */
#define LIBDE265_NUMERIC_VERSION 0x01010300

/* Version string */
#define LIBDE265_VERSION "1.1.3"

#endif
]==],
            ["mcpp_generated/public/libde265/de265.h"] = '#include "../../../libde265-1.1.3/libde265/de265.h"\n',
        },
    },
}
