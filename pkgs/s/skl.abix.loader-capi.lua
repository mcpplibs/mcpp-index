-- skl.abix.loader-capi — ABIX loader C ABI: OS modules, backends, resolvers and integrity.
--
-- Form A: the manifest lives in Sukanle/ABIX, a C++23 module workspace.
-- One tag and archive back every ABIX package entry; this descriptor points
-- at the workspace member at packages/loader-capi/mcpp.toml.
package = {
    spec = "1",
    namespace = "skl.abix",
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
        linux = {
            ["0.7.0"] = {
                url = "https://github.com/Sukanle/ABIX/archive/refs/tags/v0.7.0.tar.gz",
                sha256 = "776b24fa67259554213aa898dde6333b0c7f804e952bdd43d79f7a74c47fa893",
                -- 1: rebuilt tag archive with transitive header dependencies and smaller BMI surfaces.
                revision = 1,
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/packages/loader-capi/mcpp.toml",
}
