package = {
    spec        = "1",
    namespace   = "huxerui",
    name        = "systemstatus",
    description = "Lightweight zero-dependency system battery, memory, network, and thermal status library for HuxerUI",
    licenses    = {"MIT"},
    repo        = "https://github.com/HuxerUI/Lib-SystemStatus",
    type        = "package",
    maintainers = {"FinalScave"},

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/HuxerUI/Lib-SystemStatus/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["0.1.0"] = {
                url    = "https://github.com/HuxerUI/Lib-SystemStatus/archive/refs/tags/v0.1.0.tar.gz",
                sha256 = "80288395b3bdae6f9a83f22cf370c89f23a76e7901d597ab4b4b39fe908618d9",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}
