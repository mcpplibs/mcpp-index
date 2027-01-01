-- The mwrap collection: C++23 module wrappers for well-known C and C++ libraries, one feature per library
-- (`import mcpplibs.mwrap.<lib>;`, or `import mcpplibs.mwrap;` for every library whose feature is on).
-- Form A: the repository's own `mcpp.toml` carries the features, the compat.* dependencies of each and the
-- agent sheet (`agent_skill_doc`: `mcpp info mcpplibs.mwrap --agent-skill-doc`). The leading `*/` in the
-- manifest glob absorbs the GitHub tarball's `mwrap-<version>/` wrap layer.
--
-- The version is a calendar version, YYYY.M.D.N as mcpp's. The package is `mcpplibs.mwrap` (namespace `mcpplibs`,
-- name `mwrap`); the wrappers of single libraries that are repositories of their own stay
-- `mcpplibs.mwrap.<lib>` descriptors in pkgs/mwrap/.
package = {
    spec        = "1",
    namespace   = "mcpplibs",
    name        = "mwrap",
    description = "import mcpplibs.mwrap; - C++23 module wrappers for well-known C and C++ libraries: zlib, SQLite, Lua, libpng, Dear ImGui and more",
    licenses    = {"Apache-2.0"},
    repo        = "https://github.com/mcpplibs/mwrap",
    type        = "package",
    xpm = {
        linux = {
            ["2026.12.12.1"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/mwrap/archive/refs/tags/v2026.12.12.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/mwrap/releases/download/2026.12.12.1/mwrap-2026.12.12.1.tar.gz",
                },
                sha256 = "f78f48237c64952723ea900fa5d2703d792c9c89bcb67e7e04b53b49da089bc5",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
            ["2026.12.12.2"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/mwrap/archive/refs/tags/v2026.12.12.2.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/mwrap/releases/download/2026.12.12.2/mwrap-2026.12.12.2.tar.gz",
                },
                sha256 = "e2ab160f9a8d648a75334e29d01c309fbfb855218ff61587a7d9d78788983b8a",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
            ["2026.12.13.1"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/mwrap/archive/refs/tags/v2026.12.13.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/mwrap/releases/download/2026.12.13.1/mwrap-2026.12.13.1.tar.gz",
                },
                sha256 = "066be0ccc750d86f6d78b52e7c12526f4173f388f599ac4d3977decbb7504a48",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
            ["2026.12.14.1"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/mwrap/archive/refs/tags/v2026.12.14.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/mwrap/releases/download/2026.12.14.1/mwrap-2026.12.14.1.tar.gz",
                },
                sha256 = "9ae1d3ace472c255465b0825181992486b7df799222e199b7c6cac96704e1c85",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
            ["2026.12.17.1"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/mwrap/archive/refs/tags/v2026.12.17.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/mwrap/releases/download/2026.12.17.1/mwrap-2026.12.17.1.tar.gz",
                },
                sha256 = "177e64bd6f784b50927d0a39b8b16f2d841e51db3338ff34b7a68917e0fedd8e",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
            ["2026.12.18.1"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/mwrap/archive/refs/tags/v2026.12.18.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/mwrap/releases/download/2026.12.18.1/mwrap-2026.12.18.1.tar.gz",
                },
                sha256 = "238ac3addb53ba5ea7f61492010ce24396bb53225bb3ff6172d98cb43c0a54b0",
            },
            ["2026.12.18.2"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/mwrap/archive/refs/tags/v2026.12.18.2.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/mwrap/releases/download/2026.12.18.2/mwrap-2026.12.18.2.tar.gz",
                },
                sha256 = "c6b70b878af1ae78957e0f5db5b4083f79fda9c6c6ed715612b3eac366710ec0",
            },
            ["2026.12.20.1"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/mwrap/archive/refs/tags/v2026.12.20.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/mwrap/releases/download/2026.12.20.1/mwrap-2026.12.20.1.tar.gz",
                },
                sha256 = "4f63c80b5c3320381bb7f8cf7ccccf5dd4be91c1044de7c9a8944e96fa22b2f8",
            },
            ["2026.12.20.2"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/mwrap/archive/refs/tags/v2026.12.20.2.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/mwrap/releases/download/2026.12.20.2/mwrap-2026.12.20.2.tar.gz",
                },
                sha256 = "8bc724d50941a9c99b0d10d6ab94626bc21fe16c9d70fe76904795c7d9b8b8ed",
            },
            ["2026.12.21.2"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/mwrap/archive/refs/tags/v2026.12.21.2.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/mwrap/releases/download/2026.12.21.2/mwrap-2026.12.21.2.tar.gz",
                },
                sha256 = "f054b3dc8c067383747a531be7676f630b182b62241c3bf7a342143764825f66",
            },
            ["2026.12.22.1"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/mwrap/archive/refs/tags/v2026.12.22.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/mwrap/releases/download/2026.12.22.1/mwrap-2026.12.22.1.tar.gz",
                },
                sha256 = "c0def0ff8a3ad8c23e2689b3b134f3f80453d3f36ebd454a20df1a3b6518a3b5",
            },
            ["2026.12.23.1"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/mwrap/archive/refs/tags/v2026.12.23.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/mwrap/releases/download/2026.12.23.1/mwrap-2026.12.23.1.tar.gz",
                },
                sha256 = "5c44a8720a7aca1bab0058c0ca0976aeff99df0a890b95b0b743933f21123d37",
            },
            ["2026.12.24.1"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/mwrap/archive/refs/tags/v2026.12.24.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/mwrap/releases/download/2026.12.24.1/mwrap-2026.12.24.1.tar.gz",
                },
                sha256 = "4ee8ab785233806593860205901465d0cf5d7af0ae150efaffd1bd8c62d07753",
            },
            ["2026.12.24.2"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/mwrap/archive/refs/tags/v2026.12.24.2.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/mwrap/releases/download/2026.12.24.2/mwrap-2026.12.24.2.tar.gz",
                },
                sha256 = "daf6c7a98ccb1f61e08f0f102872e7c035dfcc62e6e99bd204e83259bed12ba0",
            },
            ["2026.12.24.3"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/mwrap/archive/refs/tags/v2026.12.24.3.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/mwrap/releases/download/2026.12.24.3/mwrap-2026.12.24.3.tar.gz",
                },
                sha256 = "d2ab378f44f29ec7a78f43ed9ad6f348aaf2dd13a424328caf4db5e07ff14826",
            },
            ["2026.12.26.1"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/mwrap/archive/refs/tags/v2026.12.26.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/mwrap/releases/download/2026.12.26.1/mwrap-2026.12.26.1.tar.gz",
                },
                sha256 = "3fb9e103d7d0e8ed2c370d4cd811e9e0f6179c369dcb1af87b39836bd68064ab",
            },
            ["2026.12.28.1"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/mwrap/archive/refs/tags/v2026.12.28.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/mwrap/releases/download/2026.12.28.1/mwrap-2026.12.28.1.tar.gz",
                },
                sha256 = "4f260b9a3e3b7eb2d94d50c4b1a157adfc915e3b44c4692ff71eda0871b25acf",
            },
            ["2027.1.1.1"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/mwrap/archive/refs/tags/v2027.1.1.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/mwrap/releases/download/2027.1.1.1/mwrap-2027.1.1.1.tar.gz",
                },
                sha256 = "6ca919b513c663ef8339cf6632287d0de86da0f6a6abffeae35a0d859a23b3b9",
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}

import("xim.libxpkg.pkginfo")
