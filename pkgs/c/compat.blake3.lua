-- Form B pure-C portable in-graph build for BLAKE3 (c/ reference C implementation).
--
-- Compiles the 3 portable C translation units (`blake3.c`, `blake3_dispatch.c`,
-- `blake3_portable.c`) with SIMD/assembly disabled (`BLAKE3_NO_SSE2`,
-- `BLAKE3_NO_SSE41`, `BLAKE3_NO_AVX2`, `BLAKE3_NO_AVX512`, `BLAKE3_USE_NEON=0`)
-- so the exact same build works across Linux glibc/musl, macOS, Windows, Android,
-- and iOS without assembler or per-ISA compiler flag dependencies.
--
-- GLOBAL only: the CN mirror under mcpp-res is a maintainer step; the plain
-- string form is what the lint allows until then (docs/cn-mirror.md).
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "blake3",
    description = "BLAKE3 cryptographic hash function (portable C implementation)",
    licenses    = { "Apache-2.0", "CC0-1.0" },
    repo        = "https://github.com/BLAKE3-team/BLAKE3",
    type        = "package",

    extensions = {
        autoupdate = {
            tag = "${version}",
            url = "https://github.com/BLAKE3-team/BLAKE3/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["1.8.9"] = {
                url    = "https://github.com/BLAKE3-team/BLAKE3/archive/refs/tags/1.8.9.tar.gz",
                sha256 = "e5c4e4cc0cf38530aa34ed9db3579e0bcfb8a130029f724196a7e8ec9be69748",
            },
        },
        macosx = {
            ["1.8.9"] = {
                url    = "https://github.com/BLAKE3-team/BLAKE3/archive/refs/tags/1.8.9.tar.gz",
                sha256 = "e5c4e4cc0cf38530aa34ed9db3579e0bcfb8a130029f724196a7e8ec9be69748",
            },
        },
        windows = {
            ["1.8.9"] = {
                url    = "https://github.com/BLAKE3-team/BLAKE3/archive/refs/tags/1.8.9.tar.gz",
                sha256 = "e5c4e4cc0cf38530aa34ed9db3579e0bcfb8a130029f724196a7e8ec9be69748",
            },
        },
    },

    mcpp = {
        language      = "c++23",
        import_std    = false,
        c_standard    = "c11",
        include_dirs  = { "*/c" },
        license_files = { "*/LICENSE_A2", "*/LICENSE_A2LLVM", "*/LICENSE_CC0" },
        cflags        = {
            "-DBLAKE3_NO_SSE2",
            "-DBLAKE3_NO_SSE41",
            "-DBLAKE3_NO_AVX2",
            "-DBLAKE3_NO_AVX512",
            "-DBLAKE3_USE_NEON=0",
        },
        sources       = {
            "*/c/blake3.c",
            "*/c/blake3_dispatch.c",
            "*/c/blake3_portable.c",
        },
        targets       = { ["blake3"] = { kind = "lib" } },
        deps          = {},

        windows = {
            cflags = {
                "-DWIN32_LEAN_AND_MEAN",
                "-D_CRT_SECURE_NO_WARNINGS",
            },
        },
    },
}
