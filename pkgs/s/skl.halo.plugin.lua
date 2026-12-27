-- skl.halo.plugin — HALO host-side ABIX plugin adapter: manifest capability
-- validation, generation ownership, transactional reconcile and the ABIX
-- LogState/LogRecord diagnostic bridge.
--
-- Form A: the manifest lives in Sukanle/HALO, a C++23 module workspace.
-- One tag and archive back every HALO package entry; this descriptor points at
-- the workspace member at packages/plugin/mcpp.toml.
--
-- 0.1.0 is the first tagged release. Its package manifests declare
-- inter-package dependencies by version so Form A extracts resolve one copy of
-- each published package.
package = {
    spec = "1",
    namespace = "skl.halo",
    name = "plugin",
    description = "HALO ABIX plugin adapter and LogState/LogRecord diagnostic bridge",
    licenses = {"Apache-2.0"},
    repo = "https://github.com/Sukanle/HALO",
    type = "package",

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/Sukanle/HALO/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux   = { ["0.1.0"] = {
            url = {
                GLOBAL = "https://github.com/Sukanle/HALO/archive/refs/tags/v0.1.0.tar.gz",
                CN = "https://gitcode.com/mcpp-res/halo/releases/download/0.1.0/halo-0.1.0.tar.gz",
            },
            sha256 = "56ed4b3e7d979ef6733bdfe9d2176a6b78d18ca8724b1afba70cad4826e9890e",
            -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
            revision = 1,
        } },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/packages/plugin/mcpp.toml",
}
