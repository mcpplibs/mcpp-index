package = {
    spec        = "1",
    namespace   = "huxerui",
    name        = "amap",
    description = "AMap options and overlay validation with native views on Android and iOS",
    licenses    = {"MIT"},
    repo        = "https://github.com/HuxerUI/Lib-AMap",
    type        = "package",
    maintainers = {"FinalScave"},

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/HuxerUI/Lib-AMap/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["0.1.0"] = {
                url    = "https://github.com/HuxerUI/Lib-AMap/archive/refs/tags/v0.1.0.tar.gz",
                sha256 = "a8f2e0409fb1f577195abc6add666e1bff21cc3912a6eebd9eb82c5743110510",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}
