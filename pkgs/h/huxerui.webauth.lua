package = {
    spec        = "1",
    namespace   = "huxerui",
    name        = "webauth",
    description = "Cross-platform system browser OAuth 2.0 / OIDC authentication library for HuxerUI",
    licenses    = {"MIT"},
    repo        = "https://github.com/HuxerUI/Lib-WebAuth",
    type        = "package",
    maintainers = {"FinalScave"},

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/HuxerUI/Lib-WebAuth/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["0.1.0"] = {
                url    = "https://github.com/HuxerUI/Lib-WebAuth/archive/refs/tags/v0.1.0.tar.gz",
                sha256 = "4df29932dfcc58deca393a69e9535ca7097fb6988c39d2507add6ffa08b66664",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}
