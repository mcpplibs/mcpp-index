import("xim.libxpkg.pkginfo")
import("xim.libxpkg.log")

-- Form A: the upstream `mcpp.toml` carries every version from 0.0.3 on. The
-- 0.1.0 manifest also carries the agent-skills feature and the
-- `[build-dependencies]` path re-export of the mcpp/cmdline build package,
-- which a Form B table cannot state. 0.0.1 and 0.0.2 predate the manifest
-- (0.0.2 is an xmake project) and stay listed: install() writes one into their
-- trees (below).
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
                -- 1: install() writes the manifest into the tree (#979); a payload
                -- installed before it has none, so it is installed again.
                revision = 1,
            },
            ["0.0.2"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/cmdline/archive/refs/tags/v0.0.2.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/cmdline/releases/download/0.0.2/cmdline-0.0.2.tar.gz",
                },
                sha256 = "4f3e2b8dc4d9f11bdd9a784a9914e889234ac305e1020282ffa03f506b75d52a",
                -- 1: install() writes the manifest into the tree (#979); a payload
                -- installed before it has none, so it is installed again.
                revision = 1,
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
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/cmdline/archive/refs/tags/v0.1.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/cmdline/releases/download/0.1.0/cmdline-0.1.0.tar.gz",
                },
                sha256 = "2167b41288d7bdfcd8a22c33fb3bbfa2a9df2d5900bb00b282a4260ad615971d",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
            ["0.2.0"] = {
                -- No CN mirror yet: a plain-string url (see docs/cn-mirror.md).
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/cmdline/archive/refs/tags/v0.2.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/cmdline/releases/download/0.2.0/cmdline-0.2.0.tar.gz",
                },
                sha256 = "2b84d9681e392243be42d20340d0cc3fc7fcf7f3a153260136f52c12054a7e7b",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
            ["0.3.0"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/cmdline/archive/refs/tags/v0.3.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/cmdline/releases/download/0.3.0/cmdline-0.3.0.tar.gz",
                },
                sha256 = "b30026156e321b15720d8f1deaa7310ed83dbfbe0cbbc4b3ad15368fd8a9fc42",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
            ["0.4.0"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/cmdline/archive/refs/tags/v0.4.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/cmdline/releases/download/0.4.0/cmdline-0.4.0.tar.gz",
                },
                sha256 = "4e4ed409b9d56f57bbbf863447e077ec81f325909dba73b04b25f346b0e222b5",
            },
            ["0.4.1"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/cmdline/archive/refs/tags/v0.4.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/cmdline/releases/download/0.4.1/cmdline-0.4.1.tar.gz",
                },
                sha256 = "5d3ed1446c96126219c03c143ab6c8a5f3af53fe0a7ad6b4ababf9c14eac8353",
            },
            ["0.5.0"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/cmdline/archive/refs/tags/v0.5.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/cmdline/releases/download/0.5.0/cmdline-0.5.0.tar.gz",
                },
                sha256 = "2e99b2daa23d0acad885da134a0fb8fb5c9fe8262f3826db2adfac25a9e5cd01",
            },
            ["0.6.0"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/cmdline/archive/refs/tags/v0.6.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/cmdline/releases/download/0.6.0/cmdline-0.6.0.tar.gz",
                },
                sha256 = "73363187d954a24565141cff0e516bc31a97c4476071b033fc83f18137b74841",
            },
            ["0.7.0"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/cmdline/archive/refs/tags/v0.7.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/cmdline/releases/download/0.7.0/cmdline-0.7.0.tar.gz",
                },
                sha256 = "9276b5f7723b0f20c1bc361ac8987fe1904bd3bc028fdfbe585e0c99fd927f5c",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
            ["0.8.0"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/cmdline/archive/refs/tags/v0.8.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/cmdline/releases/download/0.8.0/cmdline-0.8.0.tar.gz",
                },
                sha256 = "9c9c7bb46410b2174aec741d2713c3ed7f51a08b28ce6f8a4dfda04047c3ae57",
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}

-- 0.0.1 and 0.0.2 are the archives without an upstream manifest. The installer
-- runs install() in the directory the archive was unpacked into and stages that
-- tree itself only when the hook leaves install_dir empty (docs/32 of mcpp: the
-- hook places the tree). For these two the hook therefore writes the manifest
-- into the unpacked tree and places it; every newer version ships its own
-- manifest and is staged by the installer. The manifest states what the Form B
-- table stated for them before 0.1.0.
local WITHOUT_MANIFEST = { ["0.0.1"] = true, ["0.0.2"] = true }

local LEGACY_TOML = [==[
[package]
namespace  = "mcpplibs"
name       = "cmdline"
version    = "%s"
standard   = "c++23"

[build]
sources = ["src/**/*.cppm"]

[modules]
exports = ["mcpplibs.cmdline"]
]==]

function install()
    local version = pkginfo.version()
    if not WITHOUT_MANIFEST[version] then return true end
    local tree = "cmdline-" .. version
    if not os.isfile(path.join(tree, "src", "cmdline.cppm")) then
        log.error("cmdline %s: no src/cmdline.cppm under the unpacked %s", version, tree)
        return false
    end
    io.writefile(path.join(tree, "mcpp.toml"), string.format(LEGACY_TOML, version))
    local prefix = pkginfo.install_dir()
    os.tryrm(prefix)
    os.mkdir(prefix)
    os.mv(tree, path.join(prefix, tree))
    return true
end
