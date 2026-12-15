-- abix.plugin — ABIX plugin manifest, dependency graph, static registry and transactional reload.
--
-- Form A: the manifest lives in Sukanle/ABIX, a C++23 module workspace.
-- One tag and archive back every ABIX package entry; this descriptor points
-- at the workspace member at packages/plugin/mcpp.toml.
package = {
    spec = "1",
    namespace = "abix",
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
        linux   = { ["0.7.0"] = { url = "https://github.com/Sukanle/ABIX/archive/refs/tags/v0.7.0.tar.gz", sha256 = "01bd32424fd68b7a07e5ca0cf7c2a7fb9975a50f386fc721a43abfd2e079dfd7" } },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/packages/plugin/mcpp.toml",
}
