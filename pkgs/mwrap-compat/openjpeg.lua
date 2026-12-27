-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- OpenJPEG, the JPEG 2000 codec: the library libopenjp2 as upstream's CMakeLists builds it statically, with the
-- thread pool on (pthreads, or Windows threads) and without JPIP. No command-line programs, so no other library.
-- openjpeg.h chooses dllimport on Windows unless OPJ_STATIC is defined: the openjpeg.h of include_dirs defines
-- it and includes upstream's, so that only that header and opj_config.h are on a consumer's include path.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "openjpeg",
    description = "OpenJPEG 2.5.4, a JPEG 2000 codec (static)",
    licenses    = { "BSD-2-Clause" },
    repo        = "https://github.com/uclouvain/openjpeg",
    type        = "package",

    xpm = {
        linux = {
            ["2.5.4"] = {
                url = {
                    GLOBAL = "https://github.com/uclouvain/openjpeg/archive/refs/tags/v2.5.4.tar.gz",
                    CN = "https://gitcode.com/mcpp-res-1/openjpeg/releases/download/2.5.4/openjpeg-2.5.4.tar.gz",
                },
                sha256 = "a695fbe19c0165f295a8531b1e4e855cd94d0875d2f88ec4b61080677e27188a",
                -- 1: added CN mirror (gitcode mcpp-res-1); payload byte-identical, sha256 unchanged.
                revision = 1,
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
        include_dirs    = { "mcpp_generated/include" },
        cflags          = { "-DOPJ_STATIC" },
        sources         = {
            "*/src/lib/openjp2/thread.c",
            "*/src/lib/openjp2/bio.c",
            "*/src/lib/openjp2/cio.c",
            "*/src/lib/openjp2/dwt.c",
            "*/src/lib/openjp2/event.c",
            "*/src/lib/openjp2/ht_dec.c",
            "*/src/lib/openjp2/image.c",
            "*/src/lib/openjp2/invert.c",
            "*/src/lib/openjp2/j2k.c",
            "*/src/lib/openjp2/jp2.c",
            "*/src/lib/openjp2/mct.c",
            "*/src/lib/openjp2/mqc.c",
            "*/src/lib/openjp2/openjpeg.c",
            "*/src/lib/openjp2/opj_clock.c",
            "*/src/lib/openjp2/pi.c",
            "*/src/lib/openjp2/t1.c",
            "*/src/lib/openjp2/t2.c",
            "*/src/lib/openjp2/tcd.c",
            "*/src/lib/openjp2/tgt.c",
            "*/src/lib/openjp2/function_list.c",
            "*/src/lib/openjp2/opj_malloc.c",
            "*/src/lib/openjp2/sparse_array.c",
        },
        generated_files = {
            ["mcpp_generated/include/openjpeg.h"] = [==[
#ifndef MWRAP_OPENJPEG_FORWARD_H
#define MWRAP_OPENJPEG_FORWARD_H
#ifndef OPJ_STATIC
#define OPJ_STATIC
#endif
#include "../../openjpeg-2.5.4/src/lib/openjp2/openjpeg.h"
#endif
]==],
            ["mcpp_generated/include/opj_config.h"] = [==[
#ifndef OPJ_CONFIG_H_INCLUDED
#define OPJ_CONFIG_H_INCLUDED
#define OPJ_VERSION_MAJOR 2
#define OPJ_VERSION_MINOR 5
#define OPJ_VERSION_BUILD 4
#endif
]==],
            ["mcpp_generated/include/opj_config_private.h"] = [==[
#define OPJ_PACKAGE_VERSION "2.5.4"
#if defined(_WIN32)
#define OPJ_HAVE_MALLOC_H
#define OPJ_HAVE__ALIGNED_MALLOC
#else
#define _LARGEFILE_SOURCE
#define _FILE_OFFSET_BITS 64
#define OPJ_HAVE_FSEEKO 1
#define OPJ_HAVE_POSIX_MEMALIGN
#endif
#if !defined(_POSIX_C_SOURCE)
#if defined(OPJ_HAVE_FSEEKO) || defined(OPJ_HAVE_POSIX_MEMALIGN)
#define _POSIX_C_SOURCE 200112L
#endif
#endif
#if defined(__BIG_ENDIAN__) || (defined(__BYTE_ORDER__) && __BYTE_ORDER__ == __ORDER_BIG_ENDIAN__)
#define OPJ_BIG_ENDIAN
#endif
]==],
        },
        linux           = { cflags = { "-DMUTEX_pthread", "-pthread" }, ldflags = { "-pthread", "-lm" } },
        macosx          = { cflags = { "-DMUTEX_pthread" } },
        windows         = { cflags = { "-DMUTEX_win32", "-D_CRT_SECURE_NO_WARNINGS" } },
        targets         = { openjp2 = { kind = "lib" } },
        deps            = {},
    },
}
