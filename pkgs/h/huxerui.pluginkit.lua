package = {
    spec        = "1",
    namespace   = "huxerui",
    name        = "pluginkit",
    description = "Plugin contracts, packaging and worker processes for HuxerUI",
    licenses    = {"MIT"},
    repo        = "https://github.com/HuxerUI/Lib-PluginKit",
    type        = "package",
    maintainers = {"FinalScave"},

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/HuxerUI/Lib-PluginKit/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["0.1.0"] = {
                url    = "https://github.com/HuxerUI/Lib-PluginKit/archive/refs/tags/v0.1.0.tar.gz",
                sha256 = "91ec9d0b506ba96f8df20b808a8fed9cf7e3ffeccbb203b81c8b1f4a3a499075",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}
