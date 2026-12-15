-- abix.abix — ABIX umbrella module: re-exports the core ABIX C++23 modules.
--
-- Form A: the manifest lives in Sukanle/ABIX, a C++23 module workspace.
-- One tag and archive back every ABIX package entry; this descriptor points
-- at the workspace member at packages/abix/mcpp.toml.
package = {
    spec = "1",
    namespace = "abix",
    name = "abix",
    description = "ABIX umbrella module: re-exports the core ABIX C++23 modules",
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

    mcpp = "*/packages/abix/mcpp.toml",
}
