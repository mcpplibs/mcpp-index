package = {
    spec = "1",
    namespace = "mics",
    name = "macros",
    description = "MICS registration macros (header-only, mcpp branch)",
    licenses = {"Apache-2.0"},
    repo = "https://github.com/Sukanle/MICS",
    type = "package",

    xpm = {
        linux   = { ['0.1.0'] = { url = "https://github.com/Sukanle/MICS/releases/download/v0.1.0-mcpp/mics-mcpp-v0.1.0.tar.gz", sha256 = "173ff6e5ffdfab998563141ce8481e395c4e586dccf173d029904ced6a99001e" } },
        macosx  = { ['0.1.0'] = { url = "https://github.com/Sukanle/MICS/releases/download/v0.1.0-mcpp/mics-mcpp-v0.1.0.tar.gz", sha256 = "173ff6e5ffdfab998563141ce8481e395c4e586dccf173d029904ced6a99001e" } },
        windows = { ['0.1.0'] = { url = "https://github.com/Sukanle/MICS/releases/download/v0.1.0-mcpp/mics-mcpp-v0.1.0.tar.gz", sha256 = "173ff6e5ffdfab998563141ce8481e395c4e586dccf173d029904ced6a99001e" } },
    },

    mcpp = "*/macros/mcpp.toml",
}
