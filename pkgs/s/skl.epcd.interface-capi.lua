-- skl.epcd.interface-capi — EPCD stable C ABI: domain registry and category handles.
--
-- Form A: the manifest lives in Sukanle/EPCD, a C++23 module workspace.
-- One archive backs every EPCD package entry; this descriptor points at the
-- workspace member at packages/interface-capi/mcpp.toml.
--
-- 0.2.0 pinned the commit snapshot 963762976c2cbf0afb9c434f48ee2b9c4a67b5f3
-- before a release tag existed. 0.2.1 is the first tagged release and declared
-- inter-package dependencies by version. 0.3.0 opens owners 2..15 to user
-- namespaces and restores relative path dependencies between workspace members;
-- consuming this archive needs mcpp 2026.12.20.1 or newer for its #1098 path fix.
-- 0.3.1 updates MICS to 0.1.2 and mtest to 0.11.8, removes the hard-coded
-- shared cxx_runtime contract (owned by the build root since mcpp
-- 2026.12.29.1; mcpp#1168), and needs mcpp 2026.12.29.1 or newer.
package = {
    spec = "1",
    namespace = "skl.epcd",
    name = "interface-capi",
    description = "EPCD stable C ABI implementation: domain registry and category handles",
    licenses = {"Apache-2.0"},
    repo = "https://github.com/Sukanle/EPCD",
    type = "package",

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/Sukanle/EPCD/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux   = {
            ["0.2.0"] = {
                url = {
                    GLOBAL = "https://github.com/Sukanle/EPCD/archive/963762976c2cbf0afb9c434f48ee2b9c4a67b5f3.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/epcd/releases/download/0.2.0/epcd-0.2.0.tar.gz",
                },
                sha256 = "b434ad6cfc841d48e6623ded7a326cd9595cb99a147300f805f06e55098692be",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
            ["0.2.1"] = {
                url = {
                    GLOBAL = "https://github.com/Sukanle/EPCD/archive/refs/tags/v0.2.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/epcd/releases/download/0.2.1/epcd-0.2.1.tar.gz",
                },
                sha256 = "bd4000afffa1b8218b983aa006f79148e3f66c6bfa99be2b514d5ffa69b921a1",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
            ["0.3.0"] = {
                url = {
                    GLOBAL = "https://github.com/Sukanle/EPCD/archive/refs/tags/v0.3.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/epcd/releases/download/0.3.0/epcd-0.3.0.tar.gz",
                },
                sha256 = "4c9003d4e2c9de0009e8c4e6fb8e895855d108212cd688a8cb6a03a336f9a5f7",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
            ["0.3.1"] = {
                url = "https://github.com/Sukanle/EPCD/archive/refs/tags/v0.3.1.tar.gz",
                sha256 = "e87ba71dd584edf335050747a6528e611b5585e694da690750a6fe10f209ce44",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/packages/interface-capi/mcpp.toml",
}
