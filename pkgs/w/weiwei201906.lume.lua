-- Form A: the release archive contains the native Lume manifest.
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
        ['0.1.3'] = { url = "https://github.com/weiwei201906/Lume/releases/download/v0.1.3/weiwei201906.lume-0.1.3.tar.gz", sha256 = "5ff39e0c7d457255dfd33341d2713abe8f44507e5126b4ebde646b30df935f73" },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}
