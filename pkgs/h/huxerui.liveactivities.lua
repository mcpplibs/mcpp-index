package = {
    spec        = "1",
    namespace   = "huxerui",
    name        = "liveactivities",
    description = "Live activity presentation and task progress for HuxerUI",
    licenses    = {"MIT"},
    repo        = "https://github.com/HuxerUI/Lib-LiveActivities",
    type        = "package",
    maintainers = {"FinalScave"},

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/HuxerUI/Lib-LiveActivities/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["0.1.0"] = {
                url    = "https://github.com/HuxerUI/Lib-LiveActivities/archive/refs/tags/v0.1.0.tar.gz",
                sha256 = "da5478dc6241efed01e4d8d6b9589dc7e97ae4c9b9cbcf99d947567a095f568c",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}
