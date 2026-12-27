-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- aklomp/base64, built as upstream's CMakeLists builds the static library with every codec of the target: on
-- x86-64 SSSE3, SSE4.1, SSE4.2, AVX, AVX2 and AVX-512, each file with its own instruction set flags and chosen at
-- run time by CPUID; on AArch64 NEON (part of the baseline); elsewhere the portable codec. Without OpenMP.
-- config.h decides the codecs by the preprocessor, as the flags below are decided by cfg(arch): a codec that is
-- off is a stub of the same file. NEON32 (32-bit ARM) is off: it needs a flag only that architecture takes.
-- libbase64.h chooses dllimport on Windows unless BASE64_STATIC_DEFINE is set: the libbase64.h of include_dirs
-- sets it and includes upstream's.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "base64",
    description = "aklomp/base64 0.6.0, SIMD base64 encoding and decoding (static)",
    licenses    = { "BSD-2-Clause" },
    repo        = "https://github.com/aklomp/base64",
    type        = "package",

    xpm = {
        linux = {
            ["0.6.0"] = {
                url = {
                    GLOBAL = "https://github.com/aklomp/base64/archive/refs/tags/v0.6.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/base64/releases/download/0.6.0/base64-0.6.0.tar.gz",
                },
                sha256 = "2e84a02a0119c0c5baf0cd73e4b35ee5cd8878dca57309442ef21b0a8349660a",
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
        license_files        = { "*/LICENSE" },
        include_dirs         = { "mcpp_generated/include", "mcpp_generated/config" },
        private_include_dirs = { "mcpp_generated/config" },
        -- codec_choose is the one global name without the library's prefix.
        cflags               = { "-DBASE64_STATIC_DEFINE", "-Dcodec_choose=base64_codec_choose" },
        sources              = {
            "*/lib/lib.c",
            "*/lib/codec_choose.c",
            "*/lib/tables/tables.c",
            "*/lib/arch/generic/codec.c",
            "*/lib/arch/ssse3/codec.c",
            "*/lib/arch/sse41/codec.c",
            "*/lib/arch/sse42/codec.c",
            "*/lib/arch/avx/codec.c",
            "*/lib/arch/avx2/codec.c",
            "*/lib/arch/avx512/codec.c",
            "*/lib/arch/neon32/codec.c",
            "*/lib/arch/neon64/codec.c",
        },
        target_cfg           = {
            ['cfg(all(arch = "x86_64", not(compiler = "msvc")))'] = {
                flags = {
                    { glob = "*/lib/arch/ssse3/codec.c", cflags = { "-mssse3" } },
                    { glob = "*/lib/arch/sse41/codec.c", cflags = { "-msse4.1" } },
                    { glob = "*/lib/arch/sse42/codec.c", cflags = { "-msse4.2" } },
                    { glob = "*/lib/arch/avx/codec.c", cflags = { "-mavx" } },
                    { glob = "*/lib/arch/avx2/codec.c", cflags = { "-mavx2" } },
                    { glob = "*/lib/arch/avx512/codec.c", cflags = { "-mavx512vl", "-mavx512vbmi" } },
                },
            },
            -- cl.exe takes the SSE intrinsics without a flag.
            ['cfg(all(arch = "x86_64", compiler = "msvc"))'] = {
                flags = {
                    { glob = "*/lib/arch/avx/codec.c", cflags = { "/arch:AVX" } },
                    { glob = "*/lib/arch/avx2/codec.c", cflags = { "/arch:AVX2" } },
                    { glob = "*/lib/arch/avx512/codec.c", cflags = { "/arch:AVX512" } },
                },
            },
        },
        generated_files      = {
            ["mcpp_generated/include/libbase64.h"] = [==[
#ifndef MWRAP_BASE64_FORWARD_H
#define MWRAP_BASE64_FORWARD_H
#ifndef BASE64_STATIC_DEFINE
#define BASE64_STATIC_DEFINE
#endif
#include "../../base64-0.6.0/include/libbase64.h"
#endif
]==],
            ["mcpp_generated/config/config.h"] = [==[
#ifndef BASE64_CONFIG_H
#define BASE64_CONFIG_H
#if defined(__x86_64__) || defined(_M_X64)
#define HAVE_SSSE3 1
#define HAVE_SSE41 1
#define HAVE_SSE42 1
#define HAVE_AVX 1
#define HAVE_AVX2 1
#define HAVE_AVX512 1
#else
#define HAVE_SSSE3 0
#define HAVE_SSE41 0
#define HAVE_SSE42 0
#define HAVE_AVX 0
#define HAVE_AVX2 0
#define HAVE_AVX512 0
#endif
#define HAVE_NEON32 0
#if defined(__aarch64__) || defined(_M_ARM64)
#define HAVE_NEON64 1
#else
#define HAVE_NEON64 0
#endif
#endif
]==],
        },
        targets              = { base64 = { kind = "lib" } },
        deps                 = {},
    },
}
