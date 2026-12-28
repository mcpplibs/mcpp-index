-- openlifa.opendesk --- the opendesk specification, an OpenLifa standard, and its operations as data (module `opendesk').
--
-- A desktop as whoever works at it finds it: what is on it, what can be done with it, and how one points something out to
-- another. An implementation is a package of its own.
package = {
    spec        = "1",
    namespace   = "openlifa",
    name        = "opendesk",
    description = "opendesk: a desktop as people and agents find it --- an OpenLifa specification and its operations as data",
    licenses    = {"Apache-2.0", "CC-BY-SA-4.0"},
    repo        = "https://github.com/openlifa/opendesk",
    type        = "package",

    xpm = {
        linux = {
            ["0.1.0"] = {
                url    = {
                    GLOBAL = "https://github.com/openlifa/opendesk/archive/refs/tags/0.1.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res-1/opendesk/releases/download/0.1.0/opendesk-0.1.0.tar.gz",
                },
                sha256 = "8b6c011bca61e08385c3a360729fa54f683ffc828bcbbe9053d87dee1929d8b7",
            },
            ["0.1.1"] = {
                url    = {
                    GLOBAL = "https://github.com/openlifa/opendesk/archive/refs/tags/0.1.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res-1/opendesk/releases/download/0.1.1/opendesk-0.1.1.tar.gz",
                },
                sha256 = "3cb278d0ec4db0ea4a80fed27bb0d85ff426c9353aba1395cdc3e0df2ba69427",
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}
