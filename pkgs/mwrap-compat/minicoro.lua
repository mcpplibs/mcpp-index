-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- compat.minicoro -- minicoro 0.1.3, stackful asymmetric coroutines in a single C header (Unlicense OR MIT-0).
--
-- SHAPE: the implementation is one generated unit (MINICORO_IMPL); the only public header is minicoro.h, through a
-- forwarding header. Upstream's defaults are kept: the context switch is chosen by the header (assembly on x86-64,
-- ARM, ARM64 and RISC-V, Windows fibers on Windows ARM64), and a debug build (no NDEBUG) logs a misuse with puts.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "minicoro",
    description = "minicoro -- stackful asymmetric coroutines in C (static)",
    licenses    = { "Unlicense OR MIT-0" },
    repo        = "https://github.com/edubart/minicoro",
    type        = "package",

    xpm = {
        linux = {
            ["0.1.3"] = {
                url    = "https://github.com/edubart/minicoro/archive/refs/tags/v0.1.3.tar.gz",
                sha256 = "4f9d4c3b5f6473f8141ee45e9947a6e7e7ee6665b4d9a8c373c0602495c5f6c9",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language      = "c++23",
        import_std    = false,
        c_standard    = "c11",
        license_files = { "*/LICENSE" },
        include_dirs  = { "mcpp_generated/public" },
        generated_files = {
            ["mcpp_generated/public/minicoro.h"] = '#include "../../minicoro-0.1.3/minicoro.h"\n',
            ["mcpp_generated/minicoro_impl.c"]   = '#define MINICORO_IMPL\n#include "minicoro.h"\n',
        },
        sources       = { "mcpp_generated/minicoro_impl.c" },
        targets       = { minicoro = { kind = "lib" } },
        deps          = {},
    },
}
