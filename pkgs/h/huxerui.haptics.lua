package = {
    spec        = "1",
    namespace   = "huxerui",
    name        = "haptics",
    description = "Haptic feedback and vibration for HuxerUI",
    licenses    = {"MIT"},
    repo        = "https://github.com/HuxerUI/Lib-Haptics",
    type        = "package",
    maintainers = {"FinalScave"},

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/HuxerUI/Lib-Haptics/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["0.1.0"] = {
                url    = "https://github.com/HuxerUI/Lib-Haptics/archive/refs/tags/v0.1.0.tar.gz",
                sha256 = "112530b59cfc346ad1a89ff65322054b1dfaed3efc5d296bb0066e52b61e4e07",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}
