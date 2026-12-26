-- openlifa.openidl-gen --- the build plugin `mcpp.openlifa.openidl_gen': the module of an openidl interface is
-- generated from the declarations its author wrote.
--
-- It is for the package of an interface, on Linux, where the index's GCC 16 reads the declarations by reflection. The
-- package carries what was generated, and its users generate nothing.
--
--     [build-dependencies]
--     openlifa.openidl-gen = "0.2.1"
--
-- A member of openlifa/openidl (one tag, one archive).
package = {
    spec        = "1",
    namespace   = "openlifa",
    name        = "openidl-gen",
    description = "A build plugin: the module of an openidl interface is generated from the declarations its author wrote.",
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

    mcpp = "*/gen/mcpp.toml",
}
