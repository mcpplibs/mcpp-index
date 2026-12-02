-- Immutable upstream-aligned mwrap source release (brotli-m mwrap-1.2.1).
-- GLOBAL only: the CN mirror under mcpp-res is a maintainer step; the plain
-- string form is what the lint allows until then (docs/cn-mirror.md).
--
-- The wrapper is Apache-2.0; the library it links, compat.brotli (Brotli
-- 1.2.1), is MIT, linked statically: the package deploys Brotli's README and
-- LICENSE beside programs (runtime.deploy).
local versions = {
    ["1.2.1"] = {
        url    = "https://github.com/FarnaHerry/brotli-m/releases/download/mwrap-1.2.1/brotli-m-1.2.1.tar.gz",
        sha256 = "5b974300cc59a3cb3e948c69c1d541abe4f95e1beac84879613a5f0aa35e0ce2",
    },
}

package = {
    spec        = "1",
    namespace   = "farnaherry.mwrap",
    name        = "brotli",
    description = "brotli-m: Brotli 1.2.1 encoder, decoder and shared dictionary API as C++23 modules over compat.brotli",
    licenses    = { "Apache-2.0" },
    repo        = "https://github.com/FarnaHerry/brotli-m",
    type        = "package",
    extensions  = {
        autoupdate = {
            tag = "mwrap-${version}",
            url = "https://github.com/FarnaHerry/brotli-m/releases/download/${tag}/brotli-m-${version}.tar.gz",
        },
    },
    xpm = {
        linux   = { ["1.2.1"] = versions["1.2.1"] },
        macosx  = { ["1.2.1"] = versions["1.2.1"] },
        windows = { ["1.2.1"] = versions["1.2.1"] },
    },
}
