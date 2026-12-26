package = {
    spec        = "1",
    namespace   = "huxerui",
    name        = "systemcalendar",
    description = "Cross-platform system calendar access library for HuxerUI",
    licenses    = {"MIT"},
    repo        = "https://github.com/HuxerUI/Lib-SystemCalendar",
    type        = "package",
    maintainers = {"FinalScave"},

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/HuxerUI/Lib-SystemCalendar/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["0.1.0"] = {
                url    = "https://github.com/HuxerUI/Lib-SystemCalendar/archive/refs/tags/v0.1.0.tar.gz",
                sha256 = "d01d18845373c5d4c6db936c68960a5c10e5df54f1bc1d94c6f846c943d7d2cd",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}
