package = {
    spec        = "1",
    namespace   = "huxerui",
    name        = "speech",
    description = "Native speech recognition (STT) and text-to-speech (TTS) library for HuxerUI",
    licenses    = {"MIT"},
    repo        = "https://github.com/HuxerUI/Lib-Speech",
    type        = "package",
    maintainers = {"FinalScave"},

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/HuxerUI/Lib-Speech/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["0.1.0"] = {
                url    = "https://github.com/HuxerUI/Lib-Speech/archive/refs/tags/v0.1.0.tar.gz",
                sha256 = "b813af0ef08247ad0de3babab46cc6b77355c7769aa30101d9d1607f90ee51cd",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}
