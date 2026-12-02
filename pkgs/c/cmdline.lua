-- Form B (inline mcpp = { ... }) carries the build info for ALL listed versions.
-- 0.0.2+ ships an upstream `mcpp.toml`, but `mcpp` is a package-level field
-- (not per-version) in xpkg.lua, so to keep 0.0.1 installable we keep the
-- workaround table here. The src/**/*.cppm layout is the same across 0.0.1,
-- 0.0.2, 0.0.3, 0.0.4, 0.0.5, 0.0.6 and 0.0.7 (0.0.3 adds src/completions*.cppm, which the glob takes in;
-- 0.0.6 replaces src/completions/ with src/complete.cppm; 0.0.7 changes src/cmdline.cppm only),
-- so a single Form B block describes every version correctly.
-- When 0.0.1 is dropped, this can be replaced with `mcpp = "*/mcpp.toml"`.
--
-- M6.x: Form B paths are globs relative to the verdir (the untouched
-- xlings extract dir). The leading `*/` absorbs the GitHub tarball's
-- `cmdline-<tag>/` wrap layer.
package = {
    spec        = "1",
    namespace = "mcpplibs",
    name        = "cmdline",
    description = "A simple command-line parsing library/framework for modern C++",
    licenses    = {"Apache-2.0"},
    repo        = "https://github.com/mcpplibs/cmdline",
    type        = "package",

    xpm = {
        linux = {
            ["0.0.1"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/cmdline/archive/refs/tags/0.0.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/cmdline/releases/download/0.0.1/cmdline-0.0.1.tar.gz",
                },
                sha256 = "3fb2f5495c1a144485b3cbb2e43e27059151633460f702af0f3851cbff387ef0",
            },
            ["0.0.2"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/cmdline/archive/refs/tags/v0.0.2.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/cmdline/releases/download/0.0.2/cmdline-0.0.2.tar.gz",
                },
                sha256 = "4f3e2b8dc4d9f11bdd9a784a9914e889234ac305e1020282ffa03f506b75d52a",
            },
            ["0.0.3"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/cmdline/archive/refs/tags/v0.0.3.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/cmdline/releases/download/0.0.3/cmdline-0.0.3.tar.gz",
                },
                sha256 = "a7854898e083f6df203ef7f14ec668812f3a5c28739fdc84d05d9dc39b990ca0",
            },
            ["0.0.4"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/cmdline/archive/refs/tags/v0.0.4.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/cmdline/releases/download/0.0.4/cmdline-0.0.4.tar.gz",
                },
                sha256 = "8428e829bec2f74b2841b33fc2f319cdd1316bdcd7a6c5839bdc641c7e85fd1a",
            },
            ["0.0.5"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/cmdline/archive/refs/tags/v0.0.5.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/cmdline/releases/download/0.0.5/cmdline-0.0.5.tar.gz",
                },
                sha256 = "a8fad9858ffaa6399f299f7b66c042cb0632d9139f8b917c5b35b9add1885abf",
            },
            ["0.0.6"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/cmdline/archive/refs/tags/v0.0.6.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/cmdline/releases/download/0.0.6/cmdline-0.0.6.tar.gz",
                },
                sha256 = "24716d498f29544c56bff1015ecf8e2c06a0ae40443ee0d9edaeb8f770d8bdb5",
            },
            ["0.0.7"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/cmdline/archive/refs/tags/v0.0.7.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/cmdline/releases/download/0.0.7/cmdline-0.0.7.tar.gz",
                },
                sha256 = "2e998d70953c0da856dc2131902414ab25bc9faafd0bae255290d833ad0e9b49",
            },
        },
        macosx = {
            ["0.0.1"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/cmdline/archive/refs/tags/0.0.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/cmdline/releases/download/0.0.1/cmdline-0.0.1.tar.gz",
                },
                sha256 = "3fb2f5495c1a144485b3cbb2e43e27059151633460f702af0f3851cbff387ef0",
            },
            ["0.0.2"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/cmdline/archive/refs/tags/v0.0.2.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/cmdline/releases/download/0.0.2/cmdline-0.0.2.tar.gz",
                },
                sha256 = "4f3e2b8dc4d9f11bdd9a784a9914e889234ac305e1020282ffa03f506b75d52a",
            },
            ["0.0.3"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/cmdline/archive/refs/tags/v0.0.3.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/cmdline/releases/download/0.0.3/cmdline-0.0.3.tar.gz",
                },
                sha256 = "a7854898e083f6df203ef7f14ec668812f3a5c28739fdc84d05d9dc39b990ca0",
            },
            ["0.0.4"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/cmdline/archive/refs/tags/v0.0.4.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/cmdline/releases/download/0.0.4/cmdline-0.0.4.tar.gz",
                },
                sha256 = "8428e829bec2f74b2841b33fc2f319cdd1316bdcd7a6c5839bdc641c7e85fd1a",
            },
            ["0.0.5"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/cmdline/archive/refs/tags/v0.0.5.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/cmdline/releases/download/0.0.5/cmdline-0.0.5.tar.gz",
                },
                sha256 = "a8fad9858ffaa6399f299f7b66c042cb0632d9139f8b917c5b35b9add1885abf",
            },
            ["0.0.6"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/cmdline/archive/refs/tags/v0.0.6.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/cmdline/releases/download/0.0.6/cmdline-0.0.6.tar.gz",
                },
                sha256 = "24716d498f29544c56bff1015ecf8e2c06a0ae40443ee0d9edaeb8f770d8bdb5",
            },
            ["0.0.7"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/cmdline/archive/refs/tags/v0.0.7.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/cmdline/releases/download/0.0.7/cmdline-0.0.7.tar.gz",
                },
                sha256 = "2e998d70953c0da856dc2131902414ab25bc9faafd0bae255290d833ad0e9b49",
            },
        },
        windows = {
            ["0.0.1"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/cmdline/archive/refs/tags/0.0.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/cmdline/releases/download/0.0.1/cmdline-0.0.1.tar.gz",
                },
                sha256 = "3fb2f5495c1a144485b3cbb2e43e27059151633460f702af0f3851cbff387ef0",
            },
            ["0.0.2"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/cmdline/archive/refs/tags/v0.0.2.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/cmdline/releases/download/0.0.2/cmdline-0.0.2.tar.gz",
                },
                sha256 = "4f3e2b8dc4d9f11bdd9a784a9914e889234ac305e1020282ffa03f506b75d52a",
            },
            ["0.0.3"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/cmdline/archive/refs/tags/v0.0.3.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/cmdline/releases/download/0.0.3/cmdline-0.0.3.tar.gz",
                },
                sha256 = "a7854898e083f6df203ef7f14ec668812f3a5c28739fdc84d05d9dc39b990ca0",
            },
            ["0.0.4"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/cmdline/archive/refs/tags/v0.0.4.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/cmdline/releases/download/0.0.4/cmdline-0.0.4.tar.gz",
                },
                sha256 = "8428e829bec2f74b2841b33fc2f319cdd1316bdcd7a6c5839bdc641c7e85fd1a",
            },
            ["0.0.5"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/cmdline/archive/refs/tags/v0.0.5.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/cmdline/releases/download/0.0.5/cmdline-0.0.5.tar.gz",
                },
                sha256 = "a8fad9858ffaa6399f299f7b66c042cb0632d9139f8b917c5b35b9add1885abf",
            },
            ["0.0.6"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/cmdline/archive/refs/tags/v0.0.6.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/cmdline/releases/download/0.0.6/cmdline-0.0.6.tar.gz",
                },
                sha256 = "24716d498f29544c56bff1015ecf8e2c06a0ae40443ee0d9edaeb8f770d8bdb5",
            },
            ["0.0.7"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/cmdline/archive/refs/tags/v0.0.7.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/cmdline/releases/download/0.0.7/cmdline-0.0.7.tar.gz",
                },
                sha256 = "2e998d70953c0da856dc2131902414ab25bc9faafd0bae255290d833ad0e9b49",
            },
        },
    },

    mcpp = {
        schema     = "0.1",
        language   = "c++23",
        import_std = true,
        modules    = { "mcpplibs.cmdline" },
        sources    = { "*/src/**/*.cppm" },
        targets    = { ["cmdline"] = { kind = "lib" } },
        deps       = { },
    },
}
