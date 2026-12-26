package = {
    spec        = "1",
    namespace   = "huxerui",
    name        = "systemcontacts",
    description = "Cross-platform operating-system contacts access library for HuxerUI",
    licenses    = {"MIT"},
    repo        = "https://github.com/HuxerUI/Lib-SystemContacts",
    type        = "package",
    maintainers = {"FinalScave"},

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/HuxerUI/Lib-SystemContacts/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["0.1.0"] = {
                url    = "https://github.com/HuxerUI/Lib-SystemContacts/archive/refs/tags/v0.1.0.tar.gz",
                sha256 = "7cee000d8340537dfbe0414fcd93e91122b9f03708dd41e38bd847c57f20c1b3",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}
