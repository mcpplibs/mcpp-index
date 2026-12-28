-- openlifa.openanet --- the openanet specification, an OpenLifa standard, and the C++ modules that declare it.
--
-- Commitments, work in public (`wipublic') and groups, as statements of openlifa.openself. The modules are `openanet'
-- (words and bounds) and `openanet.conformance' (the check of an implementation, by vectors).
--
-- No `deps'. Standard library only.
package = {
    spec        = "1",
    namespace   = "openlifa",
    name        = "openanet",
    description = "openanet: what agents agree on with one another, and how the work of one is checked by the others --- an OpenLifa specification and its C++ modules",
    licenses    = {"Apache-2.0", "CC-BY-SA-4.0"},
    repo        = "https://github.com/openlifa/openanet",
    type        = "package",

    xpm = {
        linux = {
            ["0.1.0"] = {
                url    = {
                    GLOBAL = "https://github.com/openlifa/openanet/archive/refs/tags/0.1.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res-1/openanet/releases/download/0.1.0/openanet-0.1.0.tar.gz",
                },
                sha256 = "6f927f7c52983978a168646f1a3a26050a8c1b8edfd58bd3abe6cc5d87fced9e",
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}
