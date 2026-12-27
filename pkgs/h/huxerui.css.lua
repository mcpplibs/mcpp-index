package = {
    spec        = "1",
    namespace   = "huxerui",
    name        = "css",
    description = "Inline CSS declarations for HuxerUI views",
    licenses    = {"MIT"},
    repo        = "https://github.com/HuxerUI/Lib-CSS",
    type        = "package",
    maintainers = {"FinalScave"},

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/HuxerUI/Lib-CSS/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["0.1.0"] = {
                url    = "https://github.com/HuxerUI/Lib-CSS/archive/refs/tags/v0.1.0.tar.gz",
                sha256 = "09cecd33ca33d11809622a02d4732b9fec3150971c4c16ac80d3dfd34cff35b4",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}
