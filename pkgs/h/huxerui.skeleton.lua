package = {
    spec        = "1",
    namespace   = "huxerui",
    name        = "skeleton",
    description = "Loading skeleton placeholders and shimmer overlays for HuxerUI",
    licenses    = {"MIT"},
    repo        = "https://github.com/HuxerUI/Lib-Skeleton",
    type        = "package",
    maintainers = {"FinalScave"},

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/HuxerUI/Lib-Skeleton/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["0.1.0"] = {
                url    = "https://github.com/HuxerUI/Lib-Skeleton/archive/refs/tags/v0.1.0.tar.gz",
                sha256 = "466925226cdb390f4a8690459461e517c4fb3e490d263db0257c33e94f79e99f",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}
