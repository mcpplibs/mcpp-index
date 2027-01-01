package = {
    spec        = "1",
    namespace   = "huxerui",
    name        = "nfc",
    description = "NFC reader sessions and NDEF messages for HuxerUI",
    licenses    = {"MIT"},
    repo        = "https://github.com/HuxerUI/Lib-NFC",
    type        = "package",
    maintainers = {"FinalScave"},

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/HuxerUI/Lib-NFC/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["0.1.0"] = {
                url    = "https://github.com/HuxerUI/Lib-NFC/archive/refs/tags/v0.1.0.tar.gz",
                sha256 = "2ac0756efb2825f96ca05720a3b6e83dafe09e8710899062aa71db2ed32ded43",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}
