-- skl.epcd.interface-capi — EPCD stable C ABI: domain registry and category handles.
--
-- Form A: the manifest lives in Sukanle/EPCD, a C++23 module workspace.
-- One archive backs every EPCD package entry; this descriptor points at the
-- workspace member at packages/interface-capi/mcpp.toml.
--
-- The upstream has no release tag yet, so this version pins the commit snapshot
-- 963762976c2cbf0afb9c434f48ee2b9c4a67b5f3; autoupdate is intentionally absent
-- until a release tag exists.
package = {
    spec = "1",
    namespace = "skl.epcd",
    name = "interface-capi",
    description = "EPCD stable C ABI implementation: domain registry and category handles",
    licenses = {"Apache-2.0"},
    repo = "https://github.com/Sukanle/EPCD",
    type = "package",

    xpm = {
        linux   = { ["0.2.0"] = { url = "https://github.com/Sukanle/EPCD/archive/963762976c2cbf0afb9c434f48ee2b9c4a67b5f3.tar.gz", sha256 = "b434ad6cfc841d48e6623ded7a326cd9595cb99a147300f805f06e55098692be" } },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/packages/interface-capi/mcpp.toml",
}
