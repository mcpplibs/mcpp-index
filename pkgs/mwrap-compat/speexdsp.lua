-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.speexdsp — SpeexDSP 1.2.1, the speech signal processing library of Speex (BSD-3-Clause): resampler,
-- jitter buffer, echo canceller, preprocessor, ring buffer. The floating point build with the FFT of
-- smallft.c, which is configure's default (libspeexdsp/Makefile.am): the bundled kiss_fft is the fixed point
-- build's and is not compiled, so it does not meet compat.kissfft. SSE is on where the processor always has it
-- (x86-64); the NEON paths are GCC inline assembly and are off.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "speexdsp",
    description = "SpeexDSP, resampling, echo cancellation, noise suppression and jitter buffering (static)",
    licenses    = { "BSD-3-Clause" },
    repo        = "https://gitlab.xiph.org/xiph/speexdsp",
    type        = "package",

    xpm = {
        linux = {
            ["1.2.1"] = {
                url    = {
                    GLOBAL = "https://downloads.xiph.org/releases/speex/speexdsp-1.2.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/speexdsp/releases/download/1.2.1/speexdsp-1.2.1.tar.gz",
                },
                sha256 = "8c777343e4a6399569c72abc38a95b24db56882c83dbdb6c6424a5f4aeb54d3d",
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
        c_standard           = "c99",
        license_files        = { "*/COPYING" },
        -- <speex/speexdsp_types.h> includes "speexdsp_config_types.h" on Linux, so its directory is public;
        -- config.h is for the sources alone.
        include_dirs         = { "*/include", "mcpp_generated/types", "mcpp_generated/config" },
        private_include_dirs = { "mcpp_generated/config" },
        generated_files      = {
            ["mcpp_generated/types/speexdsp_config_types.h"] = [==[
#ifndef __SPEEX_TYPES_H__
#define __SPEEX_TYPES_H__

#include <stdint.h>

typedef int16_t spx_int16_t;
typedef uint16_t spx_uint16_t;
typedef int32_t spx_int32_t;
typedef uint32_t spx_uint32_t;

#endif
]==],
            ["mcpp_generated/config/config.h"] = [==[
#ifndef MCPP_SPEEXDSP_CONFIG_H
#define MCPP_SPEEXDSP_CONFIG_H
#define FLOATING_POINT 1
#define USE_SMALLFT 1
#define EXPORT
#if defined(__x86_64__) || defined(_M_X64)
#define USE_SSE 1
#define USE_SSE2 1
#endif
#if !defined(_MSC_VER) || defined(__clang__)
#define VAR_ARRAYS 1
#endif
#endif
]==],
        },
        cflags               = { "-DHAVE_CONFIG_H" },
        sources              = {
            "*/libspeexdsp/buffer.c",
            "*/libspeexdsp/fftwrap.c",
            "*/libspeexdsp/filterbank.c",
            "*/libspeexdsp/jitter.c",
            "*/libspeexdsp/mdf.c",
            "*/libspeexdsp/preprocess.c",
            "*/libspeexdsp/resample.c",
            "*/libspeexdsp/scal.c",
            "*/libspeexdsp/smallft.c",
        },
        linux                = {
            ldflags = { "-lm" },
        },
        windows              = {
            cflags = { "-D_CRT_SECURE_NO_WARNINGS" },
        },
        targets              = { speexdsp = { kind = "lib" } },
        deps                 = {},
        -- mcpp does not pass c_standard to cl.exe.
        target_cfg           = { ["cfg(compiler = \"msvc\")"] = { cflags = { "/std:c17" } } },
    },
}
