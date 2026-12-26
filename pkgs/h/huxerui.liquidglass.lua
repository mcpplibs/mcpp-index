package = {
    spec        = "1",
    namespace   = "huxerui",
    name        = "liquidglass",
    description = "Real-time liquid glass materials and interactive controls for HuxerUI",
    licenses    = {"MIT"},
    repo        = "https://github.com/HuxerUI/Lib-LiquidGlass",
    type        = "package",
    maintainers = {"FinalScave"},

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/HuxerUI/Lib-LiquidGlass/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["0.1.0"] = {
                url    = "https://github.com/HuxerUI/Lib-LiquidGlass/archive/refs/tags/v0.1.0.tar.gz",
                sha256 = "c8c1f24016b1a017aee5750df9a0e3d29179fcb8c0fcbc910a9ff775f0200ac3",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}
