package = {
    spec        = "1",
    namespace   = "huxerui",
    name        = "bluetooth",
    description = "Bluetooth discovery, connections and GATT services for HuxerUI",
    licenses    = {"MIT"},
    repo        = "https://github.com/HuxerUI/Lib-Bluetooth",
    type        = "package",
    maintainers = {"FinalScave"},

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/HuxerUI/Lib-Bluetooth/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["0.1.0"] = {
                url    = "https://github.com/HuxerUI/Lib-Bluetooth/archive/refs/tags/v0.1.0.tar.gz",
                sha256 = "c1033740a12bdb5a974c84ff4328f78d79f93d3fcfa863eefe556c1aa353898f",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}
