package = {
    spec        = "1",
    namespace   = "huxerui",
    name        = "sensors",
    description = "Cross-platform device motion and environment sensors library for HuxerUI",
    licenses    = {"MIT"},
    repo        = "https://github.com/HuxerUI/Lib-Sensors",
    type        = "package",
    maintainers = {"FinalScave"},

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/HuxerUI/Lib-Sensors/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["0.1.0"] = {
                url    = "https://github.com/HuxerUI/Lib-Sensors/archive/refs/tags/v0.1.0.tar.gz",
                sha256 = "45ba6760257d10e564858b767b05c60a6eb7e19f0fc9e1751013cad4adce5d6c",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}
