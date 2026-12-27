package = {
    spec        = "1",
    namespace   = "huxerui",
    name        = "icons",
    description = "Out-of-the-box standard vector icon library for HuxerUI (Lucide) with link-time dead-stripping and theme integration",
    licenses    = {"MIT", "ISC"},
    repo        = "https://github.com/HuxerUI/Lib-Icons",
    type        = "package",
    maintainers = {"FinalScave"},

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/HuxerUI/Lib-Icons/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["0.1.0"] = {
                url    = "https://github.com/HuxerUI/Lib-Icons/archive/refs/tags/v0.1.0.tar.gz",
                sha256 = "499fd344eb72adec414a0cfdae8081b508549d19c1a46ad658ef0ff24def894f",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}
