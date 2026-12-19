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
        ['0.1.6'] = { url = "https://github.com/weiwei201906/Lume/releases/download/v0.1.6/weiwei201906.lume-0.1.6.tar.gz", sha256 = "72f1d32c034a201495c2c435e9435dfbc151d5fab6ec0a94bd3c40bf1b5bd5a9" },
        },
        -- The release payload embeds a Linux OpenGL install tree. Windows and
        -- macOS are declared for identity/version parity only: a consumer on
        -- those platforms must supply its own native install tree. The macOS
        -- adapter is still experimental; Windows is verified locally and by
        -- the Windows CI job, not by this Linux payload.
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}
