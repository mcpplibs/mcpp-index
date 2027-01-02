package = {
    spec        = "1",
    namespace   = "huxerui",
    name        = "richeditor",
    description = "Rich-text documents, Markdown conversion and editing for HuxerUI",
    licenses    = {"MIT"},
    repo        = "https://github.com/HuxerUI/Lib-RichEditor",
    type        = "package",
    maintainers = {"FinalScave"},

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/HuxerUI/Lib-RichEditor/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["0.1.0"] = {
                url    = "https://github.com/HuxerUI/Lib-RichEditor/archive/refs/tags/v0.1.0.tar.gz",
                sha256 = "479d096a4dddea54adca92dc567c96912e2a9c082241a513cc6acad7af20b6c1",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}
