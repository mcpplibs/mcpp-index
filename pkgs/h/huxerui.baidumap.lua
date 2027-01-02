package = {
    spec        = "1",
    namespace   = "huxerui",
    name        = "baidumap",
    description = "Baidu Map options and overlay validation with native views on Android and iOS",
    licenses    = {"MIT"},
    repo        = "https://github.com/HuxerUI/Lib-BaiduMap",
    type        = "package",
    maintainers = {"FinalScave"},

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/HuxerUI/Lib-BaiduMap/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["0.1.0"] = {
                url    = "https://github.com/HuxerUI/Lib-BaiduMap/archive/refs/tags/v0.1.0.tar.gz",
                sha256 = "bff70618b600f2fff7010d26362e8ddeb890aa3724413c005f6bb1c5605788a6",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}
