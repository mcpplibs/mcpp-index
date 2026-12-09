package = {
    spec = "1",
    namespace = "mics",
    name = "all",
    description = "MICS umbrella package (mcpp branch)",
    licenses = {"Apache-2.0"},
    repo = "https://github.com/Sukanle/MICS",
    type = "package",

    xpm = {
        linux   = { ['0.1.0'] = { url = "https://github.com/Sukanle/MICS/releases/download/v0.1.0-mcpp/mics-mcpp-v0.1.0.tar.gz", sha256 = "514de5ef618ad7df3b0da027b12ed20aab3ede2038c095a145ad6ae01d4e49ed" } },
        macosx  = { ['0.1.0'] = { url = "https://github.com/Sukanle/MICS/releases/download/v0.1.0-mcpp/mics-mcpp-v0.1.0.tar.gz", sha256 = "514de5ef618ad7df3b0da027b12ed20aab3ede2038c095a145ad6ae01d4e49ed" } },
        windows = { ['0.1.0'] = { url = "https://github.com/Sukanle/MICS/releases/download/v0.1.0-mcpp/mics-mcpp-v0.1.0.tar.gz", sha256 = "514de5ef618ad7df3b0da027b12ed20aab3ede2038c095a145ad6ae01d4e49ed" } },
    },

    mcpp = "*/packages/mics/mcpp.toml",
}
