-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.llhttp — llhttp, the HTTP/1.1 parser of Node.js, MIT.
--
-- SHAPE: the generated C sources of upstream's release tag (release/v<version>, the `release` branch
-- that the llparse grammar is generated into): src/llhttp.c, src/http.c and src/api.c, with
-- include/llhttp.h. No build step is needed.
--
-- The portable parser. On x86-64 (not MSVC) upstream's CMake build also compiles
-- src/llhttp_sse42.c with -msse4.2 and defines LLHTTP_SSE42_DISPATCH, so that llhttp_execute()
-- picks a second instantiation of the parser at run time. A descriptor cannot give one file flags of
-- its own, so this package builds what upstream builds everywhere else (MSVC, arm64, Wasm): the same
-- parser, without the SSE4.2 span scanners.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "llhttp",
    description = "llhttp — the HTTP/1.1 parser of Node.js (static)",
    licenses    = {"MIT"},
    repo        = "https://github.com/nodejs/llhttp",
    type        = "package",

    xpm = {
        linux = {
            ["9.5.0"] = {
                url    = {
                    GLOBAL = "https://github.com/nodejs/llhttp/archive/refs/tags/release/v9.5.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/llhttp/releases/download/9.5.0/llhttp-9.5.0.tar.gz",
                },
                sha256 = "956d68fbe263eecd774aadc4e8880fdb380526f712745ab4ee1402d251a3b362",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language      = "c++23",
        import_std    = false,
        c_standard    = "c99",
        license_files = { "*/LICENSE", "*/LICENSE-MIT" },
        include_dirs  = { "*/include" },
        sources       = { "*/src/llhttp.c", "*/src/http.c", "*/src/api.c" },
        targets       = { ["llhttp"] = { kind = "lib" } },
        deps          = { },
    },
}
