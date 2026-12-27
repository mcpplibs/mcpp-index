package = {
    spec        = "1",
    namespace   = "huxerui",
    name        = "push",
    description = "Cross-platform remote push notification and pluggable provider bridge for HuxerUI",
    licenses    = {"MIT"},
    repo        = "https://github.com/HuxerUI/Lib-Push",
    type        = "package",
    maintainers = {"FinalScave"},

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/HuxerUI/Lib-Push/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["0.1.0"] = {
                url    = "https://github.com/HuxerUI/Lib-Push/archive/refs/tags/v0.1.0.tar.gz",
                sha256 = "ff269401d750b9d95230b6fe87fa90dd7d3fcde6e5c88ef131716778e26cd0e3",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}
