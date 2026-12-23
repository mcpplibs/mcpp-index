-- skl.ljson — LJSON 5.0.6 as a C++23 module package.
--
-- Form A: the release asset is the package archive produced by
-- `mcpp publish --workspace`, with `mcpp.toml` at its root. The manifest states
-- the same identity (`namespace = "skl"`, `name = "ljson"`) and exports the
-- public modules `skl.ljson` (C++ API) and `skl.mwrap.ljson` (C interface).
--
-- One entry is enough: the C interface is re-exported by the C++ module, and
-- the macros module is re-exported by the C interface, so every public name is
-- reachable through this package.
package = {
    spec = "1",
    namespace = "skl",
    name = "ljson",
    description = "LJSON 5.0.6 as C++23 modules: an RAII/STL C++ API (skl.ljson) and the upstream C interface (skl.mwrap.ljson) for JSON5 parsing/printing and jnum",
    licenses = {"Apache-2.0"},
    repo = "https://github.com/Sukanle/LJSON",
    type = "package",

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/Sukanle/LJSON/releases/download/${tag}/skl.ljson-${version}.tar.gz",
        },
    },

    xpm = {
        linux   = {
            ["5.0.6"] = {
                url = {
                    GLOBAL = "https://github.com/Sukanle/LJSON/releases/download/v5.0.6/skl.ljson-5.0.6.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/ljson/releases/download/5.0.6/ljson-5.0.6.tar.gz",
                },
                sha256 = "a082fb604e51ed38cf8057d7915ee3fee2a0cc0a9450b6eee6ecc095e0ee9ee9",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}
