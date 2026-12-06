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
        ['0.1.5'] = { url = "https://github.com/weiwei201906/Lume/releases/download/v0.1.5/weiwei201906.lume-0.1.5.tar.gz", sha256 = "f945578c340ae7bcdb85ce4b1204622b458ca7234ca98a973cf71079f68c1509" },
        },
        -- The release payload embeds a Linux OpenGL install tree. Windows and
        -- macOS are declared for identity/version parity only: a consumer on
        -- those platforms must supply its own native install tree. The macOS
        -- adapter is still experimental; Windows is verified locally, not by
        -- this Linux payload.
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}




