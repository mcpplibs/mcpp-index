package = {
    spec        = "1",
    namespace   = "huxerui",
    name        = "inapppurchase",
    description = "Cross-platform in-app purchase and subscription library for HuxerUI",
    licenses    = {"MIT"},
    repo        = "https://github.com/HuxerUI/Lib-InAppPurchase",
    type        = "package",
    maintainers = {"FinalScave"},

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/HuxerUI/Lib-InAppPurchase/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["0.1.0"] = {
                url    = "https://github.com/HuxerUI/Lib-InAppPurchase/archive/refs/tags/v0.1.0.tar.gz",
                sha256 = "883ee048763c553e0877699a0185c4e3ecb18b8b45b30da3ca82a005a20cd8b4",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}
