package = {
    spec        = "1",
    namespace   = "huxerui",
    name        = "remoterender",
    description = "Out-of-process remote HuxerUI component hosting and IDE preview library",
    licenses    = {"MIT"},
    repo        = "https://github.com/HuxerUI/Lib-RemoteRender",
    type        = "package",
    maintainers = {"FinalScave"},

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/HuxerUI/Lib-RemoteRender/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["0.1.0"] = {
                url    = "https://github.com/HuxerUI/Lib-RemoteRender/archive/refs/tags/v0.1.0.tar.gz",
                sha256 = "0e0b59df342703b6bfd3fbd578a732c01c25f9fd8a63f7b4ab7dc5e9239a3afc",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}
