-- openlifa.openself --- the openself specification, an OpenLifa standard, and the C++ modules that declare it.
--
-- Who says something, and how that is proved: subjects, statements signed with Ed25519, the card, and what stays the same
-- agent while its program, model, machine or name changes. The modules are `openself' (words and bounds) and
-- `openself.conformance' (the check of an implementation, by vectors).
--
-- No `deps'. Standard library only.
package = {
    spec        = "1",
    namespace   = "openlifa",
    name        = "openself",
    description = "openself: a name nobody issues, one format for every signed sentence, and what stays the same agent --- an OpenLifa specification and its C++ modules",
    licenses    = {"Apache-2.0", "CC-BY-SA-4.0"},
    repo        = "https://github.com/openlifa/openself",
    type        = "package",

    xpm = {
        linux = {
            ["0.2.0"] = {
                url    = {
                    GLOBAL = "https://github.com/openlifa/openself/archive/refs/tags/0.2.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res-1/openself/releases/download/0.2.0/openself-0.2.0.tar.gz",
                },
                sha256 = "71f4fc7ec1adf507e254371ef6c5a9462f0a163c3d66fe3b20f47f6c633cf388",
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}
