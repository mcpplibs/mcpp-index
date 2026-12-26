package = {
    spec        = "1",
    namespace   = "huxerui",
    name        = "mvc",
    description = "Imperative OOP MVC UI wrapper library built on HuxerUI",
    licenses    = {"MIT"},
    repo        = "https://github.com/HuxerUI/Lib-MVC",
    type        = "package",
    maintainers = {"FinalScave"},

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/HuxerUI/Lib-MVC/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["0.1.0"] = {
                url    = "https://github.com/HuxerUI/Lib-MVC/archive/refs/tags/v0.1.0.tar.gz",
                sha256 = "b1909e4a63107dd2ac29f60f502495e1a6511d3b8104b8ac629924191468f20e",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}
