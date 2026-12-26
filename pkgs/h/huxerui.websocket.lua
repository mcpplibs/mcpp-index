package = {
    spec        = "1",
    namespace   = "huxerui",
    name        = "websocket",
    description = "Cross-platform WebSocket client library for HuxerUI applications.",
    licenses    = {"MIT"},
    repo        = "https://github.com/HuxerUI/Lib-WebSocket",
    type        = "package",
    maintainers = {"FinalScave"},

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/HuxerUI/Lib-WebSocket/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["0.1.0"] = {
                url    = "https://github.com/HuxerUI/Lib-WebSocket/archive/refs/tags/v0.1.0.tar.gz",
                sha256 = "beb1e02a5069c11a0a20cc48745d861a247c0a44c1d303d8e916ad38a852d0b2",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}
