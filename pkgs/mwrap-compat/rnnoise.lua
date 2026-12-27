-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- compat.rnnoise — RNNoise 0.2, noise suppression for speech by a small recurrent network. The weights of the default
-- model are in the release archive (src/rnnoise_data.c), so a build downloads nothing else. Built with upstream's
-- default options: no run-time choice of x86 instruction sets (--enable-x86-rtcd is off upstream), so the kernels are
-- the ones the compiler's baseline allows (SSE2 on x86_64, NEON on AArch64). The internal functions without a prefix
-- of their own are built as rnn_int_<name>.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "rnnoise",
    description = "RNNoise recurrent neural network noise suppression (static)",
    licenses    = { "BSD-3-Clause" },
    repo        = "https://github.com/xiph/rnnoise",
    type        = "package",

    xpm = {
        linux = {
            ["0.2"] = {
                url    = {
                    GLOBAL = "https://github.com/xiph/rnnoise/releases/download/v0.2/rnnoise-0.2.tar.gz",
                    CN = "https://gitcode.com/mcpp-res-1/rnnoise/releases/download/0.2/rnnoise-0.2.tar.gz",
                },
                sha256 = "90fce4b00b9ff24c08dbfe31b82ffd43bae383d85c5535676d28b0a2b11c0d37",
                -- 1: added CN mirror (gitcode mcpp-res-1); payload byte-identical, sha256 unchanged.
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
        license_files        = { "*/COPYING" },
        -- include/ holds the public rnnoise.h; src/ and the generated header are for the build alone.
        include_dirs         = { "*/include", "*/src", "mcpp_generated/private" },
        private_include_dirs = { "*/src", "mcpp_generated/private" },
        cflags               = {
            "-DRNNOISE_BUILD",
            "-DDISABLE_DEBUG_FLOAT",
            "-Dcompute_rnn=rnn_int_compute_rnn",
            "-Deband20ms=rnn_int_eband20ms",
            "-Dinit_rnnoise=rnn_int_init_rnnoise",
        },
        generated_files      = {
            -- vec.h and vec_neon.h include opus's os_support.h, which the release archive lacks; where neither
            -- x86 path is taken (ARM, or cl.exe) they use OPUS_CLEAR of it.
            ["mcpp_generated/private/os_support.h"] = [==[
#ifndef OS_SUPPORT_H
#define OS_SUPPORT_H
#include <string.h>
#define OPUS_CLEAR(dst, n) (memset((dst), 0, (n) * sizeof(*(dst))))
#endif
]==],
        },
        sources              = {
            "*/src/denoise.c",
            "*/src/rnn.c",
            "*/src/pitch.c",
            "*/src/kiss_fft.c",
            "*/src/celt_lpc.c",
            "*/src/nnet.c",
            "*/src/nnet_default.c",
            "*/src/parse_lpcnet_weights.c",
            "*/src/rnnoise_data.c",
            "*/src/rnnoise_tables.c",
        },
        targets              = { rnnoise = { kind = "lib" } },
        linux                = {
            cflags  = { "-D_GNU_SOURCE" },
            ldflags = { "-lm" },
        },
        macosx               = {
            ldflags = { "-lm" },
        },
        windows              = {
            cflags = { "-D_CRT_SECURE_NO_WARNINGS" },
        },
    },
}
