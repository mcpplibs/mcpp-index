-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.libsamplerate — libsamplerate 0.2.2, sample rate conversion of audio (BSD-2-Clause). The four sources
-- of upstream's library with the three sinc converters on, as its CMake and configure builds have them; the
-- clipping of the integer helpers is done in code (CPU_CLIPS_* 0), which is right on every processor.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "libsamplerate",
    description = "libsamplerate (Secret Rabbit Code), audio sample rate conversion (static)",
    licenses    = { "BSD-2-Clause" },
    repo        = "https://github.com/libsndfile/libsamplerate",
    type        = "package",

    xpm = {
        linux = {
            ["0.2.2"] = {
                url    = {
                    GLOBAL = "https://github.com/libsndfile/libsamplerate/releases/download/0.2.2/libsamplerate-0.2.2.tar.xz",
                    CN     = "https://gitcode.com/mcpp-res/libsamplerate/releases/download/0.2.2/libsamplerate-0.2.2.tar.xz",
                },
                sha256 = "3258da280511d24b49d6b08615bbe824d0cacc9842b0e4caf11c52cf2b043893",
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
        -- config.h is in include_dirs for the sources to find it and in private_include_dirs for it to stop there.
        include_dirs         = { "*/include", "mcpp_generated/config" },
        private_include_dirs = { "mcpp_generated/config" },
        generated_files      = {
            ["mcpp_generated/config/config.h"] = [==[
#ifndef MCPP_LIBSAMPLERATE_CONFIG_H
#define MCPP_LIBSAMPLERATE_CONFIG_H
#define PACKAGE "libsamplerate"
#define VERSION "0.2.2"
#define ENABLE_SINC_BEST_CONVERTER 1
#define ENABLE_SINC_MEDIUM_CONVERTER 1
#define ENABLE_SINC_FAST_CONVERTER 1
#define HAVE_STDBOOL_H 1
#define HAVE_STDINT_H 1
#define HAVE_LRINT 1
#define HAVE_LRINTF 1
#define CPU_CLIPS_POSITIVE 0
#define CPU_CLIPS_NEGATIVE 0
#endif
]==],
        },
        cflags               = { "-DHAVE_CONFIG_H" },
        sources              = {
            "*/src/samplerate.c",
            "*/src/src_linear.c",
            "*/src/src_sinc.c",
            "*/src/src_zoh.c",
        },
        linux                = {
            ldflags = { "-lm" },
        },
        windows              = {
            cflags = { "-D_CRT_SECURE_NO_WARNINGS" },
        },
        targets              = { samplerate = { kind = "lib" } },
        deps                 = {},
        -- mcpp does not pass c_standard to cl.exe.
        target_cfg           = { ["cfg(compiler = \"msvc\")"] = { cflags = { "/std:c17" } } },
    },
}
