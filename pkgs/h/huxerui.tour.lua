package = {
    spec        = "1",
    namespace   = "huxerui",
    name        = "tour",
    description = "Interactive product tours, feature discovery, and spotlight guides for HuxerUI applications.",
    licenses    = {"MIT"},
    repo        = "https://github.com/HuxerUI/Lib-Tour",
    type        = "package",
    maintainers = {"FinalScave"},

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/HuxerUI/Lib-Tour/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["0.1.0"] = {
                url    = "https://github.com/HuxerUI/Lib-Tour/archive/refs/tags/v0.1.0.tar.gz",
                sha256 = "ed944322810380f671f26694df445164ae4f30cfa0c24f5d97a3f9344d55384b",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}
