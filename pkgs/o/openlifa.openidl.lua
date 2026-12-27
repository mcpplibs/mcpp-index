-- openlifa.openidl --- the run-time of an openidl interface, an OpenLifa standard: the module `openidl'.
--
-- A value's bytes, the objects of a side, failures, and the comparison of two descriptions of an interface. An
-- interface is a class of virtual functions in a module of its own; openlifa.openidl-gen generates the rest.
--
-- No `deps'. Standard library only.
package = {
    spec        = "1",
    namespace   = "openlifa",
    name        = "openidl",
    description = "The run-time of an openidl interface: its values' bytes, the objects of a side, failures and the comparison of two descriptions.",
    licenses    = {"Apache-2.0"},
    repo        = "https://github.com/openlifa/openidl",
    type        = "package",

    xpm = {
        linux = {
            ["0.2.1"] = {
                url = {
                    GLOBAL = "https://github.com/openlifa/openidl/archive/refs/tags/0.2.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res-1/openidl/releases/download/0.2.1/openidl-0.2.1.tar.gz",
                },
                sha256 = "79f52eb8602d0c1f4f24f2167b39de6c61a3dd7cf58a7f854b879395abe1a293",
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}
