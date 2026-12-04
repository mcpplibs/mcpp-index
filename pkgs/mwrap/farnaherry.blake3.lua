-- Immutable upstream-aligned mwrap source release (blake3-m mwrap-1.8.9).
-- GLOBAL only: the CN mirror under mcpp-res is a maintainer step; the plain
-- string form is what the lint allows until then (docs/cn-mirror.md).
--
-- The wrapper is Apache-2.0; the library it links, compat.blake3 (BLAKE3
-- 1.8.9), is CC0-1.0 / Apache-2.0 / Apache-2.0 WITH LLVM-exception, linked
-- statically: the package deploys BLAKE3's README and license files beside
-- programs (runtime.deploy).
package = {
    spec        = "1",
    namespace   = "farnaherry.mwrap",
    name        = "blake3",
    description = "blake3-m: BLAKE3 1.8.9 cryptographic hash, keyed hash, KDF and XOF API as C++23 modules over compat.blake3",
    licenses    = { "Apache-2.0" },
    repo        = "https://github.com/FarnaHerry/blake3-m",
    type        = "package",
    extensions  = {
        autoupdate = {
            tag = "mwrap-${version}",
            url = "https://github.com/FarnaHerry/blake3-m/releases/download/${tag}/blake3-m-${version}.tar.gz",
        },
    },
    xpm = {
        linux = {
            ["1.8.9"] = {
                url      = "https://github.com/FarnaHerry/blake3-m/releases/download/mwrap-1.8.9/blake3-m-1.8.9.tar.gz",
                sha256   = "11df5c510a87fde090e9635999b8c2f2578dab94318151b727f14b01bb8c633f",
                -- 1: convergence-window identity alignment to farnaherry.mwrap.blake3 (#964).
                revision = 1,
            },
        },
        macosx = {
            ["1.8.9"] = {
                url      = "https://github.com/FarnaHerry/blake3-m/releases/download/mwrap-1.8.9/blake3-m-1.8.9.tar.gz",
                sha256   = "11df5c510a87fde090e9635999b8c2f2578dab94318151b727f14b01bb8c633f",
                -- 1: convergence-window identity alignment to farnaherry.mwrap.blake3 (#964).
                revision = 1,
            },
        },
        windows = {
            ["1.8.9"] = {
                url      = "https://github.com/FarnaHerry/blake3-m/releases/download/mwrap-1.8.9/blake3-m-1.8.9.tar.gz",
                sha256   = "11df5c510a87fde090e9635999b8c2f2578dab94318151b727f14b01bb8c633f",
                -- 1: convergence-window identity alignment to farnaherry.mwrap.blake3 (#964).
                revision = 1,
            },
        },
    },
}
