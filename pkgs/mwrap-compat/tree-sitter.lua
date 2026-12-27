-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.tree-sitter — tree-sitter 0.27.3, the incremental parsing runtime (MIT; the UTF decoding headers of
-- lib/src/unicode come from ICU, Unicode-DFS-2016). One unit, lib/src/lib.c, as upstream's builds compile it,
-- with their definitions. Without the Wasm feature (it needs wasmtime). Grammars are not part of this package:
-- a program compiles the parser.c that tree-sitter generates for its language.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "tree-sitter",
    description = "Incremental parsing library (the tree-sitter runtime), C (static)",
    licenses    = { "MIT", "Unicode-DFS-2016" },
    repo        = "https://github.com/tree-sitter/tree-sitter",
    type        = "package",

    xpm = {
        linux = {
            ["0.27.3"] = {
                url = {
                    GLOBAL = "https://github.com/tree-sitter/tree-sitter/archive/refs/tags/v0.27.3.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/tree-sitter/releases/download/0.27.3/tree-sitter-0.27.3.tar.gz",
                },
                sha256 = "4aa0c32f52ea3088a26e96caded6c663ff8f10069a0e11011f15f320c0e0e0d7",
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
        license_files        = { "*/LICENSE", "*/lib/src/unicode/LICENSE" },
        -- private_include_dirs names the entries of include_dirs that stop at this package.
        include_dirs         = { "*/lib/include", "*/lib/src" },
        private_include_dirs = { "*/lib/src" },
        sources              = { "*/lib/src/lib.c" },
        linux                = {
            cflags = { "-D_POSIX_C_SOURCE=200112L", "-D_DEFAULT_SOURCE", "-D_BSD_SOURCE" },
        },
        macosx               = {
            cflags = { "-D_POSIX_C_SOURCE=200112L", "-D_DEFAULT_SOURCE", "-D_DARWIN_C_SOURCE" },
        },
        windows              = {
            cflags = { "-D_CRT_SECURE_NO_WARNINGS" },
        },
        -- cl.exe is not given c_standard.
        target_cfg           = {
            ['cfg(compiler = "msvc")'] = { cflags = { "/std:c17" } },
        },
        targets              = { ["tree-sitter"] = { kind = "lib" } },
        deps                 = {},
    },
}
