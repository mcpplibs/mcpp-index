package = {
    spec        = "1",
    namespace   = "huxerui",
    name        = "systemshare",
    description = "Cross-platform native system share sheet library for HuxerUI",
    licenses    = {"MIT"},
    repo        = "https://github.com/HuxerUI/Lib-SystemShare",
    type        = "package",
    maintainers = {"FinalScave"},

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/HuxerUI/Lib-SystemShare/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["0.1.0"] = {
                url    = "https://github.com/HuxerUI/Lib-SystemShare/archive/refs/tags/v0.1.0.tar.gz",
                sha256 = "c13a158166d4afacbd9fa129d447fd04a048db9300df2fff8caae64318e2dcd6",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}
