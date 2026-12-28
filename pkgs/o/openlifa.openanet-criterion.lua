-- openlifa.openanet-criterion --- the interface of a criterion of openanet, for whoever writes one and whoever runs it: the
-- module `openlifa.openanet.criterion'.
--
-- A member of openlifa/openanet (one tag, one archive). It names openlifa.openidl in its own manifest.
package = {
    spec        = "1",
    namespace   = "openlifa",
    name        = "openanet-criterion",
    description = "The interface of a criterion of openanet, described by openidl: a program that is given a result and says whether it holds.",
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

    mcpp = "*/criterion/mcpp.toml",
}
