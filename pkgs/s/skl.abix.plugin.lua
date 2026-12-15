-- skl.abix.plugin — ABIX plugin manifest, dependency graph, static registry and transactional reload.
--
-- Form A: the manifest lives in Sukanle/ABIX, a C++23 module workspace.
-- One tag and archive back every ABIX package entry; this descriptor points
-- at the workspace member at packages/plugin/mcpp.toml.
package = {
    spec = "1",
    namespace = "skl.abix",
    name = "plugin",
    description = "ABIX plugin manifest, dependency graph, static registry and transactional reload",
    licenses = {"Apache-2.0"},
    repo = "https://github.com/Sukanle/ABIX",
    type = "package",

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/Sukanle/ABIX/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux   = { ["0.7.0"] = { url = "https://github.com/Sukanle/ABIX/archive/refs/tags/v0.7.0.tar.gz", sha256 = "10f82d9396ffe16fb9a0dba9744a18297733fe679d51fa2d21d0caf2680b188b" } },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/packages/plugin/mcpp.toml",
}
