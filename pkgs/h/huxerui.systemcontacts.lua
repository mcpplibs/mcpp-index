package = {
    spec        = "1",
    namespace   = "huxerui",
    name        = "systemcontacts",
    description = "Cross-platform operating-system contacts access library for HuxerUI",
    licenses    = {"MIT"},
    repo        = "https://github.com/HuxerUI/Lib-SystemContacts",
    type        = "package",
    maintainers = {"FinalScave"},

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/HuxerUI/Lib-SystemContacts/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["0.1.0"] = {
                url    = "https://github.com/HuxerUI/Lib-SystemContacts/archive/refs/tags/v0.1.0.tar.gz",
                sha256 = "521b5861f050e7d517d18f507c7a7e2b4d971ce17eb637dfcf3a94831cfbc94f",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}
