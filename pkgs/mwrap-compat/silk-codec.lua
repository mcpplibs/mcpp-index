-- SPDX-License-Identifier: CC0-1.0
-- compat.silk-codec — pure-C SKP_Silk_SDK static library (foyoux/silk-codec).
--
-- Pure-C99 source build matching the upstream SDK layout: compiles `src/*.c`
-- into `SKP_Silk_SDK`, exposes `interface/` publicly, and keeps `src/` private
-- for internal headers. No platform-specific headers or external deps are
-- required, so it builds cleanly on Linux, macOS, Windows, and OpenKal.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "silk-codec",
    description = "SKP_Silk_SDK pure-C SILK audio codec library",
    licenses    = { "GPL-3.0-only" },
    repo        = "https://github.com/foyoux/silk-codec",
    type        = "package",

    xpm = {
        linux = {
            ["2022.1.23"] = {
                -- Pinned commit archive; versioned by commit date (a14c7b07aa4a313238a6d9fd7cef4e11e74ec206).
                url    = "https://github.com/foyoux/silk-codec/archive/a14c7b07aa4a313238a6d9fd7cef4e11e74ec206.tar.gz",
                sha256 = "354737b6cca4c8357b3d09a8b8ca6a2294ae6281dbb5f471aa7c72caa0d1c8ce",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language             = "c++23",
        import_std           = false,
        c_standard           = "c99",
        include_dirs         = { "*/interface", "*/src" },
        private_include_dirs = { "*/src" },
        sources              = { "*/src/*.c" },
        cflags               = { "-w" },
        license_files        = { "*/LICENSE" },
        targets              = {
            ["SKP_Silk_SDK"] = { kind = "lib" },
        },
        deps                 = {},
    },
}
