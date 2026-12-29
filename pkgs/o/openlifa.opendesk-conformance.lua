-- openlifa.opendesk-conformance --- the conformance suite of opendesk, for the tests of an implementation:
-- `opendesk.conformance'.
--
-- A member of openlifa/opendesk (one tag, one archive). It takes opendesk from the same archive.
package = {
    spec        = "1",
    namespace   = "openlifa",
    name        = "opendesk-conformance",
    description = "The checks an implementation of opendesk runs against itself.",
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
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/tests/cts/mcpp.toml",
}
