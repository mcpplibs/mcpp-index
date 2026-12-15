-- abix.runtime-capi — ABIX runtime search and slot-pool C ABI.
--
-- Form A: the manifest lives in Sukanle/ABIX, a C++23 module workspace.
-- One tag and archive back every ABIX package entry; this descriptor points
-- at the workspace member at packages/runtime-capi/mcpp.toml.
package = {
    spec = "1",
    namespace = "abix",
    name = "runtime-capi",
    description = "ABIX runtime search and slot-pool C ABI",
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

    mcpp = "*/packages/runtime-capi/mcpp.toml",
}
