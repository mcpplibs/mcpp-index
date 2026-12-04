-- Immutable upstream-aligned mwrap source release (boringssl-m mwrap-0.20261105.0).
-- GLOBAL only: the CN mirror under mcpp-res is a maintainer step; the plain
-- string form is what the lint allows until then (docs/cn-mirror.md).
--
-- The wrapper is Apache-2.0; the library it links, compat.boringssl
-- (BoringSSL 0.20261105.0, built natively in-graph with -DOPENSSL_NO_ASM), is
-- Apache-2.0, linked statically: the package deploys BoringSSL's README and
-- LICENSE beside programs (runtime.deploy). The module surface is recorded in
-- the archive's src/surface.tsv and rendered by its build.mcpp at build time.
package = {
    spec        = "1",
    namespace   = "farnaherry.mwrap",
    name        = "boringssl",
    description = "boringssl-m: BoringSSL 0.20261105.0 (libcrypto and libssl: TLS 1.3, uTLS/GREASE/ALPS, QUIC-TLS, AEAD, X25519/Ed25519, ML-KEM-768) as C++23 modules over compat.boringssl",
    licenses    = { "Apache-2.0" },
    repo        = "https://github.com/FarnaHerry/boringssl-m",
    type        = "package",
    extensions  = {
        autoupdate = {
            tag = "mwrap-${version}",
            url = "https://github.com/FarnaHerry/boringssl-m/releases/download/${tag}/boringssl-m-${version}.tar.gz",
        },
    },
    xpm = {
        linux = {
            ["0.20261105.0"] = {
                url      = "https://github.com/FarnaHerry/boringssl-m/releases/download/mwrap-0.20261105.0/boringssl-m-0.20261105.0.tar.gz",
                sha256   = "ef5f80781f801f5b4975af7a4ddbb78729b56214c1ea058c537eab110f397bbc",
                -- 1: convergence-window identity alignment to farnaherry.mwrap.boringssl (#964).
                revision = 1,
            },
        },
        macosx = {
            ["0.20261105.0"] = {
                url      = "https://github.com/FarnaHerry/boringssl-m/releases/download/mwrap-0.20261105.0/boringssl-m-0.20261105.0.tar.gz",
                sha256   = "ef5f80781f801f5b4975af7a4ddbb78729b56214c1ea058c537eab110f397bbc",
                -- 1: convergence-window identity alignment to farnaherry.mwrap.boringssl (#964).
                revision = 1,
            },
        },
        windows = {
            ["0.20261105.0"] = {
                url      = "https://github.com/FarnaHerry/boringssl-m/releases/download/mwrap-0.20261105.0/boringssl-m-0.20261105.0.tar.gz",
                sha256   = "ef5f80781f801f5b4975af7a4ddbb78729b56214c1ea058c537eab110f397bbc",
                -- 1: convergence-window identity alignment to farnaherry.mwrap.boringssl (#964).
                revision = 1,
            },
        },
    },
}
