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
                sha256 = "5c2c3acd60fdb9a5d5fc0b092e5ac5f9cf63ae5d218d0ccc305e69996a4efa3b",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}
