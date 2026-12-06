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
            url = "https://github.com/weiwei201906/Lume/releases/download/v${version}/lume-${version}.tar.gz",
        },
    },

    xpm = {
        linux   = {
        ['0.1.1'] = { url = "https://github.com/weiwei201906/Lume/releases/download/v0.1.1/lume-0.1.1.tar.gz", sha256 = "06a202354cd42759dd9da716c6835200251a75e2d9eb7097c418de7c64278697" },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}
