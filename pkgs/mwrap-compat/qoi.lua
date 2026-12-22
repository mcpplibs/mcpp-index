-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.qoi — Quite OK Image Format (QOI) single-header C codec (MIT).
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "qoi",
    description = "Quite OK Image Format (QOI) lossless image encoder and decoder",
    licenses    = { "MIT" },
    repo        = "https://github.com/phoboslab/qoi",
    type        = "package",

    xpm = {
        linux = {
            ["2026.9.27"] = {
                url = {
                    GLOBAL = "https://github.com/phoboslab/qoi/archive/ffb2d2cb74a1de60819b21b939f7209aa53e91c1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/qoi/releases/download/2026.9.27/qoi-2026.9.27.tar.gz",
                },
                sha256 = "3f1b2df41d4fecdc25a18c2f6a2add3182601a2182245d67da6aeb575e3a7724",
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
        include_dirs    = { "*" },
        generated_files = {
            ["mcpp_generated/qoi_impl.c"] = "#define QOI_IMPLEMENTATION\n#include <qoi.h>\n",
        },
        sources         = { "mcpp_generated/qoi_impl.c" },
        targets         = { qoi = { kind = "lib" } },
        deps            = {},
        windows = {
            cflags = { "-D_CRT_SECURE_NO_WARNINGS" },
        },
    },
}
