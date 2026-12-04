-- Form B C-source compat descriptor for Brotli. The three source globs match
-- upstream v1.2.0's BROTLI_COMMON_SOURCES, BROTLI_DEC_SOURCES, and
-- BROTLI_ENC_SOURCES CMake sets; the CLI, tests, fuzzers, and the optional C++
-- lazy static-initialization implementation are outside those sets.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "brotli",
    description = "Brotli compression library",
    licenses    = {"MIT"},
    repo        = "https://github.com/google/brotli",
    type        = "package",

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/google/brotli/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["1.2.0"] = {
                url    = "https://github.com/google/brotli/archive/refs/tags/v1.2.0.tar.gz",
                sha256 = "816c96e8e8f193b40151dad7e8ff37b1221d019dbcb9c35cd3fadbfe6477dfec",
            },
            ["1.2.1"] = {
                url = {
                    GLOBAL = "https://github.com/google/brotli/archive/refs/tags/v1.2.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/brotli/releases/download/1.2.1/brotli-1.2.1.tar.gz",
                },
                sha256 = "98d35d11a78dc453aebb7d10c3748f3f73ff78c8267c0dc697b8631f67bf7e8f",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx = {
            ["1.2.0"] = {
                url    = "https://github.com/google/brotli/archive/refs/tags/v1.2.0.tar.gz",
                sha256 = "816c96e8e8f193b40151dad7e8ff37b1221d019dbcb9c35cd3fadbfe6477dfec",
            },
            ["1.2.1"] = {
                url = {
                    GLOBAL = "https://github.com/google/brotli/archive/refs/tags/v1.2.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/brotli/releases/download/1.2.1/brotli-1.2.1.tar.gz",
                },
                sha256 = "98d35d11a78dc453aebb7d10c3748f3f73ff78c8267c0dc697b8631f67bf7e8f",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        windows = {
            ["1.2.0"] = {
                url    = "https://github.com/google/brotli/archive/refs/tags/v1.2.0.tar.gz",
                sha256 = "816c96e8e8f193b40151dad7e8ff37b1221d019dbcb9c35cd3fadbfe6477dfec",
            },
            ["1.2.1"] = {
                url = {
                    GLOBAL = "https://github.com/google/brotli/archive/refs/tags/v1.2.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/brotli/releases/download/1.2.1/brotli-1.2.1.tar.gz",
                },
                sha256 = "98d35d11a78dc453aebb7d10c3748f3f73ff78c8267c0dc697b8631f67bf7e8f",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
    },

    mcpp = {
        language     = "c++23",
        import_std   = false,
        c_standard   = "c11",
        include_dirs = { "*/c/include" },
        sources      = {
            "*/c/common/*.c",
            "*/c/dec/*.c",
            "*/c/enc/*.c",
        },
        targets = { ["brotli"] = { kind = "lib" } },
        deps    = {},

        -- Upstream detects libm and propagates it for static builds.
        linux   = { ldflags = { "-lm" } },
        macosx  = { ldflags = { "-lm" } },
        windows = {
            -- This is upstream's only MSVC-specific library definition.
            cflags = { "-D_CRT_SECURE_NO_WARNINGS" },
        },
    },
}
