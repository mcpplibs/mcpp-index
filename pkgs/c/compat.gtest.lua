-- M6.x glob-aware Form B descriptor for gtest.
-- All paths inside `mcpp = {}` are GLOBS relative to the verdir
-- (~/.mcpp/registry/data/xpkgs/<idx>-x-gtest/<ver>/).  `*` matches any
-- single path segment (so it absorbs the GitHub `<repo>-<tag>/` wrap).

package = {
    spec        = "1",
    namespace = "compat",
    name        = "gtest",
    description = "Google's C++ test framework",
    licenses    = {"BSD-3-Clause"},
    repo        = "https://github.com/google/googletest",
    type        = "package",

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/google/googletest/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["1.17.0"] = {
                url    = "https://github.com/google/googletest/archive/refs/tags/v1.17.0.tar.gz",
                sha256 = "65fab701d9829d38cb77c14acdc431d2108bfdbf8979e40eb8ae567edf10b27c",
            },
            ["1.16.0"] = {
                url    = "https://github.com/google/googletest/archive/refs/tags/v1.16.0.tar.gz",
                sha256 = "78c676fc63881529bf97bf9d45948d905a66833fbfa5318ea2cd7478cb98f399",
            },
            ["1.15.2"] = {
                url    = {
                    GLOBAL = "https://github.com/google/googletest/archive/refs/tags/v1.15.2.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/gtest/releases/download/1.15.2/gtest-1.15.2.tar.gz",
                },
                sha256 = "7b42b4d6ed48810c5362c265a17faebe90dc2373c885e5216439d37927f02926",
            },
            ["1.18.0"] = {
                url = {
                    GLOBAL = "https://github.com/google/googletest/archive/refs/tags/v1.18.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/gtest/releases/download/1.18.0/gtest-1.18.0.tar.gz",
                },
                sha256 = "6e3191c1455468b3fc35a417fb565c1c5071aee1b7e7f85e30cf48a98d37d8b5",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx = {
            ["1.17.0"] = {
                url    = "https://github.com/google/googletest/archive/refs/tags/v1.17.0.tar.gz",
                sha256 = "65fab701d9829d38cb77c14acdc431d2108bfdbf8979e40eb8ae567edf10b27c",
            },
            ["1.16.0"] = {
                url    = "https://github.com/google/googletest/archive/refs/tags/v1.16.0.tar.gz",
                sha256 = "78c676fc63881529bf97bf9d45948d905a66833fbfa5318ea2cd7478cb98f399",
            },
            ["1.15.2"] = {
                url    = {
                    GLOBAL = "https://github.com/google/googletest/archive/refs/tags/v1.15.2.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/gtest/releases/download/1.15.2/gtest-1.15.2.tar.gz",
                },
                sha256 = "7b42b4d6ed48810c5362c265a17faebe90dc2373c885e5216439d37927f02926",
            },
            ["1.18.0"] = {
                url = {
                    GLOBAL = "https://github.com/google/googletest/archive/refs/tags/v1.18.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/gtest/releases/download/1.18.0/gtest-1.18.0.tar.gz",
                },
                sha256 = "6e3191c1455468b3fc35a417fb565c1c5071aee1b7e7f85e30cf48a98d37d8b5",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        windows = {
            ["1.17.0"] = {
                url    = "https://github.com/google/googletest/archive/refs/tags/v1.17.0.tar.gz",
                sha256 = "65fab701d9829d38cb77c14acdc431d2108bfdbf8979e40eb8ae567edf10b27c",
            },
            ["1.16.0"] = {
                url    = "https://github.com/google/googletest/archive/refs/tags/v1.16.0.tar.gz",
                sha256 = "78c676fc63881529bf97bf9d45948d905a66833fbfa5318ea2cd7478cb98f399",
            },
            ["1.15.2"] = {
                url    = {
                    GLOBAL = "https://github.com/google/googletest/archive/refs/tags/v1.15.2.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/gtest/releases/download/1.15.2/gtest-1.15.2.tar.gz",
                },
                sha256 = "7b42b4d6ed48810c5362c265a17faebe90dc2373c885e5216439d37927f02926",
            },
            ["1.18.0"] = {
                url = {
                    GLOBAL = "https://github.com/google/googletest/archive/refs/tags/v1.18.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/gtest/releases/download/1.18.0/gtest-1.18.0.tar.gz",
                },
                sha256 = "6e3191c1455468b3fc35a417fb565c1c5071aee1b7e7f85e30cf48a98d37d8b5",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
    },

    mcpp = {
        language     = "c++23",
        sources      = {
            "*/googletest/src/gtest-all.cc",
            "*/googletest/src/gtest_main.cc",
        },
        include_dirs = {
            "*/googletest/include",
            "*/googletest",
        },
        targets      = { ["gtest"] = { kind = "lib" } },
        -- gtest_main.cc provides its own main(); it must NOT be linked by
        -- default (it would collide with a binary's own main, e.g. an app via
        -- `mcpp add gtest` + `mcpp build`, or a test that writes its own main).
        -- It is listed BOTH in `sources` (so OLD mcpp, which ignores `features`,
        -- keeps today's behavior — no regression) AND here under the `main`
        -- feature: NEW mcpp treats a feature-listed source as gated → excluded
        -- by default, included only when `features = ["main"]` is requested on
        -- the gtest dependency. See
        -- mcpp .agents/docs/2026-06-25-gtest-main-feature-and-add-dev-design.md.
        features     = {
            ["main"] = { sources = { "*/googletest/src/gtest_main.cc" } },
        },
        deps         = { },
    },
}
