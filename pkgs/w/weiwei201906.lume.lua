-- Form A: the release archive contains the native Lume manifest and the
-- Linux native install tree used by the consumer smoke test.
package = {
    spec = "1",
    namespace = "weiwei201906",
    name = "lume",
    description = "A modular C++23 UI framework with a Flutter-like layered architecture",
    licenses = {"GPL-3.0-or-later"},
    repo = "https://github.com/weiwei201906/Lume",
    type = "package",

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/weiwei201906/Lume/releases/download/v${version}/weiwei201906.lume-${version}.tar.gz",
        },
    },

    xpm = {
        linux   = {
        ['0.1.5'] = {
            url = {
                GLOBAL = "https://github.com/weiwei201906/Lume/releases/download/v0.1.5/weiwei201906.lume-0.1.5.tar.gz",
                CN = "https://gitcode.com/mcpp-res/lume/releases/download/0.1.5/lume-0.1.5.tar.gz",
            },
            sha256 = "f945578c340ae7bcdb85ce4b1204622b458ca7234ca98a973cf71079f68c1509",
            -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
            revision = 1,
        },
        ['0.1.7'] = {
            url = {
                GLOBAL = "https://github.com/weiwei201906/Lume/releases/download/v0.1.7/weiwei201906.lume-0.1.7.tar.gz",
                CN = "https://gitcode.com/mcpp-res/lume/releases/download/0.1.7/lume-0.1.7.tar.gz",
            },
            sha256 = "6e0dc775c449f28d40602ec54a3c29c27e35a3c7739dd44c5ca88f82cc2f4a9d",
            -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
            revision = 1,
        },
        ['0.1.8'] = {
            url = {
                GLOBAL = "https://github.com/weiwei201906/Lume/releases/download/v0.1.8/weiwei201906.lume-0.1.8.tar.gz",
                CN = "https://gitcode.com/mcpp-res/lume/releases/download/0.1.8/lume-0.1.8.tar.gz",
            },
            sha256 = "648d2a244acc3564e8ffd80cbc7f94669f2fb4b1111613d0593a8fab203d7200",
            -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
            revision = 1,
        },
        ['0.1.9'] = {
            url = {
                GLOBAL = "https://github.com/weiwei201906/Lume/releases/download/v0.1.9/weiwei201906.lume-0.1.9.tar.gz",
                CN = "https://gitcode.com/mcpp-res/lume/releases/download/0.1.9/lume-0.1.9.tar.gz",
            },
            sha256 = "ec4f3a3e5c4cacb02c4a59e38cac3f4150bfe0e01ecd88b7af091a22f3665377",
            -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
            revision = 1,
        },
        ['0.2.0'] = {
            url = {
                GLOBAL = "https://github.com/weiwei201906/Lume/releases/download/v0.2.0/weiwei201906.lume-0.2.0.tar.gz",
                CN = "https://gitcode.com/mcpp-res/lume/releases/download/0.2.0/lume-0.2.0.tar.gz",
            },
            sha256 = "1bae04d1e083e9c17a063ada2a861a69413c5adf538def27eb19111a69d91772",
            -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
            revision = 1,
        },
        ['0.2.1'] = {
            url = {
                GLOBAL = "https://github.com/weiwei201906/Lume/releases/download/v0.2.1/weiwei201906.lume-0.2.1.tar.gz",
                CN = "https://gitcode.com/mcpp-res/lume/releases/download/0.2.1/lume-0.2.1.tar.gz",
            },
            sha256 = "12767787f033bd41da86c2eb1ea6aa8aed82f7cfd35ae514ea58885d0285d5c9",
            -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
            revision = 1,
        },
        },
        -- The archive embeds both the Linux OpenGL install tree and the Windows
        -- MinGW install tree (build.mcpp picks the matching one). macOS is
        -- declared for identity/version parity only and remains experimental:
        -- a macOS consumer must supply its own native install tree.
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}








