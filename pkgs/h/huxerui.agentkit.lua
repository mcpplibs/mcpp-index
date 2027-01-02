package = {
    spec        = "1",
    namespace   = "huxerui",
    name        = "agentkit",
    description = "Agent runtime, tools, skills and conversation UI for HuxerUI",
    licenses    = {"MIT"},
    repo        = "https://github.com/HuxerUI/Lib-AgentKit",
    type        = "package",
    maintainers = {"FinalScave"},

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/HuxerUI/Lib-AgentKit/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["0.1.0"] = {
                url    = "https://github.com/HuxerUI/Lib-AgentKit/archive/refs/tags/v0.1.0.tar.gz",
                sha256 = "07e25dddc0af2be8146e5d99f2177e8913aefad445894507d07b972e3b024421",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}
