package = {
    spec = "1",
    namespace = "mics",
    name = "macros",
    description = "MICS registration macros (header-only, mcpp branch)",
    licenses = {"Apache-2.0"},
    repo = "https://github.com/Sukanle/MICS",
    type = "package",

    xpm = {
        linux   = { ['0.1.0'] = { url = "https://github.com/Sukanle/MICS/releases/download/v0.1.0-mcpp/mics-mcpp-v0.1.0.tar.gz", sha256 = "2bdf2e8a85657ca4226c3a6e738579942818691ead51de921f3ae4b7b3f5330b" } },
        macosx  = { ['0.1.0'] = { url = "https://github.com/Sukanle/MICS/releases/download/v0.1.0-mcpp/mics-mcpp-v0.1.0.tar.gz", sha256 = "2bdf2e8a85657ca4226c3a6e738579942818691ead51de921f3ae4b7b3f5330b" } },
        windows = { ['0.1.0'] = { url = "https://github.com/Sukanle/MICS/releases/download/v0.1.0-mcpp/mics-mcpp-v0.1.0.tar.gz", sha256 = "2bdf2e8a85657ca4226c3a6e738579942818691ead51de921f3ae4b7b3f5330b" } },
    },

    mcpp = "*/macros/mcpp.toml",
}
