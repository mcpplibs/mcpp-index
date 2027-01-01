package = {
    spec        = "1",
    namespace   = "huxerui",
    name        = "desktopupdater",
    description = "Desktop update discovery, verification and installation for HuxerUI",
    licenses    = {"MIT"},
    repo        = "https://github.com/HuxerUI/Lib-DesktopUpdater",
    type        = "package",
    maintainers = {"FinalScave"},

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/HuxerUI/Lib-DesktopUpdater/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["0.1.0"] = {
                url    = "https://github.com/HuxerUI/Lib-DesktopUpdater/archive/refs/tags/v0.1.0.tar.gz",
                sha256 = "ad10314c70ff60b6ed126ea6d50d955bebcfcd079205b77f33749ffde8029664",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}
