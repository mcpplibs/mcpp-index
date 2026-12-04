-- Immutable upstream-aligned mwrap source release (brotli-m mwrap-1.2.1).
-- GLOBAL only: the CN mirror under mcpp-res is a maintainer step; the plain
-- string form is what the lint allows until then (docs/cn-mirror.md).
--
-- The wrapper is Apache-2.0; the library it links, compat.brotli (Brotli
-- 1.2.1), is MIT, linked statically: the package deploys Brotli's README and
-- LICENSE beside programs (runtime.deploy).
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
        linux = {
            ["1.2.1"] = {
                url      = "https://github.com/FarnaHerry/brotli-m/releases/download/mwrap-1.2.1/brotli-m-1.2.1.tar.gz",
                sha256   = "747c48e466902ef2b2996a20794fd6e99225d01ab5ac048af4ac73fa9a3ec18b",
                -- 1: convergence-window identity alignment to farnaherry.mwrap.brotli (#964).
                revision = 1,
            },
        },
        macosx = {
            ["1.2.1"] = {
                url      = "https://github.com/FarnaHerry/brotli-m/releases/download/mwrap-1.2.1/brotli-m-1.2.1.tar.gz",
                sha256   = "747c48e466902ef2b2996a20794fd6e99225d01ab5ac048af4ac73fa9a3ec18b",
                -- 1: convergence-window identity alignment to farnaherry.mwrap.brotli (#964).
                revision = 1,
            },
        },
        windows = {
            ["1.2.1"] = {
                url      = "https://github.com/FarnaHerry/brotli-m/releases/download/mwrap-1.2.1/brotli-m-1.2.1.tar.gz",
                sha256   = "747c48e466902ef2b2996a20794fd6e99225d01ab5ac048af4ac73fa9a3ec18b",
                -- 1: convergence-window identity alignment to farnaherry.mwrap.brotli (#964).
                revision = 1,
            },
        },
    },
}
