-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- simdutf, SIMD validation and transcoding of Unicode, Latin-1 and base64, built as upstream builds its library:
-- the one unit src/simdutf.cpp, which includes every kernel and the C interface (simdutf_c.cpp). The kernels
-- are compiled with their own target attributes and picked at run time, so no -m flag is needed. All features
-- on (the headers' defaults), no static initialization.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "simdutf",
    description = "simdutf 9.6.0, Unicode validation and transcoding and base64 with SIMD (static)",
    licenses    = { "Apache-2.0", "MIT" },
    repo        = "https://github.com/simdutf/simdutf",
    type        = "package",

    xpm = {
        linux = {
            ["9.6.0"] = {
                url = {
                    GLOBAL = "https://github.com/simdutf/simdutf/archive/refs/tags/v9.6.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res-1/simdutf/releases/download/9.6.0/simdutf-9.6.0.tar.gz",
                },
                sha256 = "ed3d1a58a617bd377ee146bc55aed914cd87c6cecfffa2304ba34717199ca276",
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
        license_files        = { "*/LICENSE-APACHE", "*/LICENSE-MIT" },
        include_dirs         = { "*/include", "*/src" },
        private_include_dirs = { "*/src" },
        sources              = { "*/src/simdutf.cpp" },
        targets              = { simdutf = { kind = "lib" } },
        deps                 = {},
    },
}
