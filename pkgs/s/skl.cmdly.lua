-- skl.cmdly — the cmdly line editor as one C++23 module package.
--
-- Form A: a tagged release carries the whole mcpp workspace, and this
-- descriptor points mcpp at the library member (`packages/cmdly/mcpp.toml`).
-- That manifest declares the same identity (`namespace = "skl"`,
-- `name = "cmdly"`) and exports the public module `skl.cmdly`; mcpp compares
-- the manifest name against this dependency key at prepare time.
--
-- One entry is enough. The workspace's other members are the examples and the
-- test suite; neither exposes an API a consumer can reach without this one.
--
-- 2.0.0 is the first release under the `skl` namespace and the first built
-- with mcpp alone (C++23 modules, no CMake, no fmt).
package = {
    spec        = "1",
    namespace   = "skl",
    name        = "cmdly",
    description = "A readline/zle-style C++23 line editor: UTF-8 input, history search, autosuggestions, completion and syntax highlighting",
    licenses    = {"Apache-2.0", "BSD-3-Clause"},
    repo        = "https://github.com/Sukanle/cmdly",
    type        = "package",

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/Sukanle/cmdly/releases/download/${tag}/cmdly-v${version}.tar.gz",
        },
    },

    xpm = {
        linux   = {
            ["2.0.0"] = {
                url = {
                    GLOBAL = "https://github.com/Sukanle/cmdly/releases/download/v2.0.0/cmdly-v2.0.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/cmdly/releases/download/2.0.0/cmdly-2.0.0.tar.gz",
                },
                sha256 = "86f2f4dfe75315f73caafdea47700d5a91a548181bd0745cb7c85c8281efc32d",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
            ["2.0.1"] = {
                url = {
                    GLOBAL = "https://github.com/Sukanle/cmdly/releases/download/v2.0.1/cmdly-v2.0.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/cmdly/releases/download/2.0.1/cmdly-2.0.1.tar.gz",
                },
                sha256 = "fe2780711d40ca22526a0c7d52b1f6a3339941845f5d0beacf2e0620e6eb2f78",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/packages/cmdly/mcpp.toml",
}
