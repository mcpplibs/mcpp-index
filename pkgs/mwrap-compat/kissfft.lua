-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.kissfft — Keep It Simple, Stupid FFT library (BSD-3-Clause).
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "kissfft",
    description = "Fast Fourier Transform (FFT) library for complex, real, and multi-dimensional transforms",
    licenses    = { "BSD-3-Clause" },
    repo        = "https://github.com/mborgerding/kissfft",
    type        = "package",

    xpm = {
        linux = {
            ["131.2.0"] = {
                url = {
                    GLOBAL = "https://github.com/mborgerding/kissfft/archive/refs/tags/131.2.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/kissfft/releases/download/131.2.0/kissfft-131.2.0.tar.gz",
                },
                sha256 = "205a8f6a448ef12b091f8ac6a514b5091bb5f6b0b543431ed75f673116cf5cbf",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language      = "c++23",
        import_std    = false,
        c_standard    = "c11",
        license_files = { "*/COPYING", "*/LICENSES/BSD-3-Clause" },
        include_dirs  = { "*" },
        sources       = {
            "*/kiss_fft.c",
            "*/kiss_fftr.c",
            "*/kiss_fftnd.c",
            "*/kiss_fftndr.c",
            "*/kfc.c",
        },
        targets       = { kissfft = { kind = "lib" } },
        deps          = {},
        linux = {
            ldflags = { "-lm" },
        },
    },
}
