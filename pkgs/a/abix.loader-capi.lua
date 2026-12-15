-- abix.loader-capi — ABIX loader C ABI: OS modules, backends, resolvers and integrity.
--
-- Form A: the manifest lives in Sukanle/ABIX, a C++23 module workspace.
-- One tag and archive back every ABIX package entry; this descriptor points
-- at the workspace member at packages/loader-capi/mcpp.toml.
package = {
    spec = "1",
    namespace = "abix",
    name = "loader-capi",
    description = "ABIX loader C ABI: OS modules, backends, resolvers and integrity",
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
        linux   = { ["0.7.0"] = { url = "https://github.com/Sukanle/ABIX/archive/refs/tags/v0.7.0.tar.gz", sha256 = "d462306b18ed1c9b425d1a1ac03a9891814fec6617f34f197c56eae1653beddc" } },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/packages/loader-capi/mcpp.toml",
}
