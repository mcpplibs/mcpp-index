package = {
    spec        = "1",
    namespace   = "huxerui",
    name        = "googlemap",
    description = "Google Maps camera and marker types with native views on Android and iOS",
    licenses    = {"MIT"},
    repo        = "https://github.com/HuxerUI/Lib-GoogleMap",
    type        = "package",
    maintainers = {"FinalScave"},

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/HuxerUI/Lib-GoogleMap/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["0.1.0"] = {
                url    = "https://github.com/HuxerUI/Lib-GoogleMap/archive/refs/tags/v0.1.0.tar.gz",
                sha256 = "d0a36db8ef456f238cfdf039e6142980fe09d25a8a55d64e4e03c2b9a8a26ab5",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}
