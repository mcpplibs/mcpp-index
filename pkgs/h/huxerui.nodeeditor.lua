package = {
    spec        = "1",
    namespace   = "huxerui",
    name        = "nodeeditor",
    description = "Infinite canvas and controlled node graph editor for HuxerUI with arbitrary embedded Views, Bezier edges, viewport culling, and minimap.",
    licenses    = {"MIT"},
    repo        = "https://github.com/HuxerUI/Lib-NodeEditor",
    type        = "package",
    maintainers = {"FinalScave"},

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/HuxerUI/Lib-NodeEditor/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["0.1.0"] = {
                url    = "https://github.com/HuxerUI/Lib-NodeEditor/archive/refs/tags/v0.1.0.tar.gz",
                sha256 = "70a41a16ccc755caf44365fe9f8307b6107e1276cb96ba17366ed0e33b5b2d10",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}
