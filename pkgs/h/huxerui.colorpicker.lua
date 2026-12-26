package = {
    spec        = "1",
    namespace   = "huxerui",
    name        = "colorpicker",
    description = "Cross-platform C++20 color picker, palette, and HSV/HSL/OKLCH color space library for HuxerUI.",
    licenses    = {"MIT"},
    repo        = "https://github.com/HuxerUI/Lib-ColorPicker",
    type        = "package",
    maintainers = {"FinalScave"},

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/HuxerUI/Lib-ColorPicker/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["0.1.0"] = {
                url    = "https://github.com/HuxerUI/Lib-ColorPicker/archive/refs/tags/v0.1.0.tar.gz",
                sha256 = "31c2cf6df29c8d97c35b4f5b0cf94500709f5b981b5833fda842a512ebd24e6b",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}
