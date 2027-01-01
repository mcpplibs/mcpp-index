package = {
    spec        = "1",
    namespace   = "huxerui",
    name        = "deviceio",
    description = "USB and serial device access for HuxerUI",
    licenses    = {"MIT", "LGPL-2.1-or-later"},
    repo        = "https://github.com/HuxerUI/Lib-DeviceIO",
    type        = "package",
    maintainers = {"FinalScave"},

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/HuxerUI/Lib-DeviceIO/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["0.1.0"] = {
                url    = "https://github.com/HuxerUI/Lib-DeviceIO/archive/refs/tags/v0.1.0.tar.gz",
                sha256 = "40003a1c2057db526e6b0b493423e974412e6a31c2cd175293e700016aff8d50",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}
