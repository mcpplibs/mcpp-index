package = {
    spec        = "1",
    namespace   = "huxerui",
    name        = "a2ui",
    description = "A2UI 1.0 renderer for HuxerUI",
    licenses    = {"MIT"},
    repo        = "https://github.com/HuxerUI/Lib-A2UI",
    type        = "package",
    maintainers = {"FinalScave"},

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/HuxerUI/Lib-A2UI/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["0.1.0"] = {
                url    = "https://github.com/HuxerUI/Lib-A2UI/archive/refs/tags/v0.1.0.tar.gz",
                sha256 = "744b2673fca00ab0a5c60a66c6f60a1b2e56402b2cca91d561947bf2c417b99e",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}
