package = {
    spec        = "1",
    namespace   = "huxerui",
    name        = "sensors",
    description = "Cross-platform device motion and environment sensors library for HuxerUI",
    licenses    = {"MIT"},
    repo        = "https://github.com/HuxerUI/Lib-Sensors",
    type        = "package",
    maintainers = {"FinalScave"},

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/HuxerUI/Lib-Sensors/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["0.1.0"] = {
                url    = "https://github.com/HuxerUI/Lib-Sensors/archive/refs/tags/v0.1.0.tar.gz",
                sha256 = "2bcb73c9068259ec41882dfb9cd610e477b05b3c262c6b4262f04e0519772ef4",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}
