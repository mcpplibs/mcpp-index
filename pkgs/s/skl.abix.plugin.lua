-- skl.abix.plugin — ABIX plugin manifest, dependency graph, static registry and transactional reload.
--
-- Form A: the manifest lives in Sukanle/ABIX, a C++23 module workspace.
-- One tag and archive back every ABIX package entry; this descriptor points
-- at the workspace member at packages/plugin/mcpp.toml.
--
-- 0.7.1 declares cross-package dependencies by version instead of
-- archive-relative path dependencies, so Form A extracts do not emit
-- dependency source-override warnings in consumers.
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
        linux = {
            ["0.7.0"] = {
                url = {
                    GLOBAL = "https://github.com/Sukanle/ABIX/archive/refs/tags/v0.7.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/abix/releases/download/0.7.0/abix-0.7.0.tar.gz",
                },
                sha256 = "776b24fa67259554213aa898dde6333b0c7f804e952bdd43d79f7a74c47fa893",
                -- 1: rebuilt tag archive with transitive header dependencies and smaller BMI surfaces.
                -- 2: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 2,
            },
            ["0.7.1"] = {
                url = {
                    GLOBAL = "https://github.com/Sukanle/ABIX/archive/refs/tags/v0.7.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/abix/releases/download/0.7.1/abix-0.7.1.tar.gz",
                },
                sha256 = "7a0fb4dc27b5d2efa92624c5b4c129bd277c54ebecd0c945ac3eabdca2b4bfb0",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/packages/plugin/mcpp.toml",
}
