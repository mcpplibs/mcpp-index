-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- compat.ufbx — ufbx 0.25.0, a single-file FBX (and OBJ) scene loader in C (MIT or Unlicense). The library is
-- upstream's one translation unit, ufbx.c, with its default configuration: double precision (ufbx_real), stdio, assertions.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "ufbx",
    description = "FBX and OBJ scene loader (single C file, static)",
    licenses    = { "MIT", "Unlicense" },
    repo        = "https://github.com/ufbx/ufbx",
    type        = "package",

    xpm = {
        linux = {
            ["0.25.0"] = {
                url    = {
                    GLOBAL = "https://github.com/ufbx/ufbx/archive/refs/tags/v0.25.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res-1/ufbx/releases/download/0.25.0/ufbx-0.25.0.tar.gz",
                },
                sha256 = "1520332d3d01cdcaf1b2a6856d619084ac23cc9bde2dfbc9871e1665d9622775",
                -- 1: added CN mirror (gitcode mcpp-res-1); payload byte-identical, sha256 unchanged.
                revision = 1,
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
        include_dirs  = { "*" },
        sources       = { "*/ufbx.c" },
        targets       = { ufbx = { kind = "lib" } },
        deps          = {},
        linux         = { ldflags = { "-lm" } },
        macosx        = { ldflags = { "-lm" } },
        windows       = { cflags = { "-D_CRT_SECURE_NO_WARNINGS" } },
    },
}
