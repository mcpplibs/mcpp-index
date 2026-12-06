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
        ['0.1.4'] = { url = "https://github.com/weiwei201906/Lume/releases/download/v0.1.4/weiwei201906.lume-0.1.4.tar.gz", sha256 = "9bf1dbe6a2341a20aaf35d14bca1e144299670e97ca62fe0fc97db07384ac156" },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}

