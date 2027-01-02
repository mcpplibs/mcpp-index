package = {
    spec        = "1",
    namespace   = "huxerui",
    name        = "systemshare",
    description = "Cross-platform native system share sheet library for HuxerUI",
    licenses    = {"MIT"},
    repo        = "https://github.com/HuxerUI/Lib-SystemShare",
    type        = "package",
    maintainers = {"FinalScave"},

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/HuxerUI/Lib-SystemShare/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["0.1.0"] = {
                url    = "https://github.com/HuxerUI/Lib-SystemShare/archive/refs/tags/v0.1.0.tar.gz",
                sha256 = "360b65279f010a5e60a6394fd4a225a9e86964243c32489dcd1524e6cebbd8b7",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}
