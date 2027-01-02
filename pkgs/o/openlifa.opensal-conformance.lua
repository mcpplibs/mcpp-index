-- openlifa.opensal-conformance --- the conformance suite of opensal, for the tests of an implementation:
-- `opensal.conformance.surface'.
--
-- A member of openlifa/opensal (one tag, one archive). It takes opensal from the same archive.
package = {
    spec        = "1",
    namespace   = "openlifa",
    name        = "opensal-conformance",
    description = "The checks an implementation of opensal runs against itself.",
    licenses    = {"Apache-2.0", "CC-BY-SA-4.0"},
    repo        = "https://github.com/openlifa/opensal",
    type        = "package",

    xpm = {
        linux = {
            ["0.8.0"] = {
                url    = {
                    GLOBAL = "https://github.com/openlifa/opensal/archive/refs/tags/0.8.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res-1/opensal/releases/download/0.8.0/opensal-0.8.0.tar.gz",
                },
                sha256 = "cd4a922b5b14a250f4f697dd04a0ec7279c45dc763f0510fabde0f881199cac8",
            },
            ["0.8.1"] = {
                url    = {
                    GLOBAL = "https://github.com/openlifa/opensal/archive/refs/tags/0.8.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res-1/opensal/releases/download/0.8.1/opensal-0.8.1.tar.gz",
                },
                sha256 = "d23db27ec58c2e340a56d5800cf1ed3c1067ab1d1521043479bb41f30d495939",
            },
            ["0.8.2"] = {
                url    = {
                    GLOBAL = "https://github.com/openlifa/opensal/archive/refs/tags/0.8.2.tar.gz",
                    CN = "https://gitcode.com/mcpp-res-1/opensal/releases/download/0.8.2/opensal-0.8.2.tar.gz",
                },
                sha256 = "78b4cd2c51ba19c25262ec0a98c361749df9578733d10cb99c9c74ef2adfc803",
            },
            ["0.8.3"] = {
                url    = {
                    GLOBAL = "https://github.com/openlifa/opensal/archive/refs/tags/0.8.3.tar.gz",
                    CN = "https://gitcode.com/mcpp-res-1/opensal/releases/download/0.8.3/opensal-0.8.3.tar.gz",
                },
                sha256 = "3b28679caf3dd419361be9f1bb5af40d217d98384686d7c246b692d5ac76d9c4",
            },
            ["0.8.4"] = {
                url    = {
                    GLOBAL = "https://github.com/openlifa/opensal/archive/refs/tags/0.8.4.tar.gz",
                    CN = "https://gitcode.com/mcpp-res-1/opensal/releases/download/0.8.4/opensal-0.8.4.tar.gz",
                },
                sha256 = "4d85f9db0d90204aa4f95387045d78ff735c80e4368d8a476aa4bd47444c143e",
            },
            ["0.8.7"] = {
                url    = {
                    GLOBAL = "https://github.com/openlifa/opensal/archive/refs/tags/0.8.7.tar.gz",
                    CN = "https://gitcode.com/mcpp-res-1/opensal/releases/download/0.8.7/opensal-0.8.7.tar.gz",
                },
                sha256 = "f4dc70956a6aedc10f7b9dbf6e168a303fa1a2cea8768823987c1f9b4656bff3",
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/tests/cts/mcpp.toml",
}
