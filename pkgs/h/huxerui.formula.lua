package = {
    spec        = "1",
    namespace   = "huxerui",
    name        = "formula",
    description = "Pure C++ native TeX mathematical formula typesetting and vector rendering library for HuxerUI",
    licenses    = {"MIT", "LicenseRef-GUST-Font-License"},
    repo        = "https://github.com/HuxerUI/Lib-Formula",
    type        = "package",
    maintainers = {"FinalScave"},

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/HuxerUI/Lib-Formula/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["0.1.0"] = {
                url    = "https://github.com/HuxerUI/Lib-Formula/archive/refs/tags/v0.1.0.tar.gz",
                sha256 = "5c24239da8b45cab83976fbfe46c8a9ca2a696a498211fee429a86f13af02567",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}
