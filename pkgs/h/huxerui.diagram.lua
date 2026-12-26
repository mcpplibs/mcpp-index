package = {
    spec        = "1",
    namespace   = "huxerui",
    name        = "diagram",
    description = "Native Mermaid and PlantUML diagrams and vector and bitmap export for HuxerUI",
    licenses    = {"MIT"},
    repo        = "https://github.com/HuxerUI/Lib-Diagram",
    type        = "package",
    maintainers = {"FinalScave"},

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/HuxerUI/Lib-Diagram/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["0.1.0"] = {
                url    = "https://github.com/HuxerUI/Lib-Diagram/archive/refs/tags/v0.1.0.tar.gz",
                sha256 = "5ef03aadd0975f4093e0c22863d89adfe0f91649dfa1910c68a6fa01a1f33445",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}
