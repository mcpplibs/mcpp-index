package = {
    spec        = "1",
    namespace   = "huxerui",
    name        = "codeeditor",
    description = "High-performance declarative code editor, diff editor, and LSP client library for HuxerUI",
    licenses    = {"MIT"},
    repo        = "https://github.com/HuxerUI/Lib-CodeEditor",
    type        = "package",
    maintainers = {"FinalScave"},

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/HuxerUI/Lib-CodeEditor/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["0.1.0"] = {
                url    = "https://github.com/HuxerUI/Lib-CodeEditor/archive/refs/tags/v0.1.0.tar.gz",
                sha256 = "b84d5cd4e493a6510d3cc03d636ab92e6e84c7f8286c9036f4712411bcb4a88a",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}
