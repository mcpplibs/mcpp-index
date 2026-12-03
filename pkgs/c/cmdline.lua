import("xim.libxpkg.pkginfo")
import("xim.libxpkg.log")

-- Form A: the upstream `mcpp.toml` carries every version from 0.0.2 on. The
-- 0.1.0 manifest also carries the agent-skills feature and the
-- `[build-dependencies]` path re-export of the mcpp/cmdline build package,
-- which a Form B table cannot state. 0.0.1 (the only version without a
-- manifest) is dropped.
--
-- The leading `*/` in the manifest glob absorbs the GitHub tarball's
-- `cmdline-<tag>/` wrap layer.
package = {
    spec        = "1",
    namespace = "mcpplibs",
    name        = "cmdline",
    description = "A simple command-line parsing library/framework for modern C++",
    licenses    = {"Apache-2.0"},
    repo        = "https://github.com/mcpplibs/cmdline",
    type        = "package",
    extensions  = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/mcpplibs/cmdline/archive/refs/tags/v${version}.tar.gz",
        },
    },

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
            ["0.1.0"] = {
                -- No CN mirror yet: a plain-string url (see docs/cn-mirror.md).
                url    = "https://github.com/mcpplibs/cmdline/archive/refs/tags/v0.1.0.tar.gz",
                sha256 = "2167b41288d7bdfcd8a22c33fb3bbfa2a9df2d5900bb00b282a4260ad615971d",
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
            ["0.1.0"] = {
                -- No CN mirror yet: a plain-string url (see docs/cn-mirror.md).
                url    = "https://github.com/mcpplibs/cmdline/archive/refs/tags/v0.1.0.tar.gz",
                sha256 = "2167b41288d7bdfcd8a22c33fb3bbfa2a9df2d5900bb00b282a4260ad615971d",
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
            ["0.1.0"] = {
                -- No CN mirror yet: a plain-string url (see docs/cn-mirror.md).
                url    = "https://github.com/mcpplibs/cmdline/archive/refs/tags/v0.1.0.tar.gz",
                sha256 = "2167b41288d7bdfcd8a22c33fb3bbfa2a9df2d5900bb00b282a4260ad615971d",
            },
        },
    },

    mcpp = "*/mcpp.toml",
}

-- 0.0.1 is the only archive without an upstream manifest. install() writes a
-- minimal one beside its sources so the `*/mcpp.toml` pointer resolves for it
-- too; every newer version ships its own and is left untouched.
local LEGACY_TOML = [==[
[package]
namespace  = "mcpplibs"
name       = "cmdline"
version    = "0.0.1"
standard   = "c++23"

[build]
sources = ["src/*.cppm"]

[modules]
exports = ["mcpplibs.cmdline"]
]==]

function install()
    if pkginfo.version() ~= "0.0.1" then return true end
    local layer = path.join(pkginfo.install_dir(), "cmdline-0.0.1")
    if not os.isfile(path.join(layer, "src", "cmdline.cppm")) then
        log.error("cmdline 0.0.1: no src/cmdline.cppm under %s after unpacking", layer)
        return false
    end
    io.writefile(path.join(layer, "mcpp.toml"), LEGACY_TOML)
    return true
end
