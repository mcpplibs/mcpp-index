package = {
    spec = "1",
    namespace = "mics",
    name = "all",
    description = "MICS umbrella package (mcpp branch)",
    licenses = {"Apache-2.0"},
    repo = "https://github.com/Sukanle/MICS",
    type = "package",

    xpm = {
        linux   = { ['0.1.0'] = { url = "https://github.com/Sukanle/MICS/releases/download/v0.1.0-mcpp/mics-mcpp-v0.1.0.tar.gz", sha256 = "064cb7f3a45ebd60cb08e3fd4cdec40179ebde56f420452c57ecc8cde1f83284" } },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/packages/mics/mcpp.toml",
}
