package = {
    spec        = "1",
    namespace   = "huxerui",
    name        = "location",
    description = "Cross-platform location services and geofencing library for HuxerUI",
    licenses    = {"MIT"},
    repo        = "https://github.com/HuxerUI/Lib-Location",
    type        = "package",
    maintainers = {"FinalScave"},

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/HuxerUI/Lib-Location/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["0.1.0"] = {
                url    = "https://github.com/HuxerUI/Lib-Location/archive/refs/tags/v0.1.0.tar.gz",
                sha256 = "a5fe34ac7cf91122fcf102ef3c446dfac7c2145885ad0511818ebe984d6f8b31",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}
