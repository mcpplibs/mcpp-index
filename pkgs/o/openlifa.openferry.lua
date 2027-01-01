-- openlifa.openferry --- the openferry specification, an OpenLifa standard, and the C++ modules that declare it.
--
-- Nodes, letters, paths, relays, contacts, and how one's own nodes are found on a link. The modules are `openferry' (words
-- and bounds) and `openferry.conformance' (the check of an implementation, by vectors).
--
-- No `deps'. Standard library only.
package = {
    spec        = "1",
    namespace   = "openlifa",
    name        = "openferry",
    description = "openferry: letters that are kept until they are fetched, and paths between nodes that know each other by name --- an OpenLifa specification and its C++ modules",
    licenses    = {"Apache-2.0", "CC-BY-SA-4.0"},
    repo        = "https://github.com/openlifa/openferry",
    type        = "package",

    xpm = {
        linux = {
            ["0.1.0"] = {
                url    = {
                    GLOBAL = "https://github.com/openlifa/openferry/archive/refs/tags/0.1.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res-1/openferry/releases/download/0.1.0/openferry-0.1.0.tar.gz",
                },
                sha256 = "2babf49d2a4da62fcf5d5a6cf7c5d69fd5396bbc45846bee48cbae121bb9eef1",
            },
            ["0.1.1"] = {
                url    = {
                    GLOBAL = "https://github.com/openlifa/openferry/archive/refs/tags/0.1.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res-1/openferry/releases/download/0.1.1/openferry-0.1.1.tar.gz",
                },
                sha256 = "1bc019efbba877fec44631211d519bc2100e36b168fe736aac68fca4975bdf1f",
            },
            ["0.2.0"] = {
                url    = {
                    GLOBAL = "https://github.com/openlifa/openferry/archive/refs/tags/0.2.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res-1/openferry/releases/download/0.2.0/openferry-0.2.0.tar.gz",
                },
                sha256 = "dc07fd43024abc259dbae51690cb3e23f391cd32cb8bd145796e5481334649b7",
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}
