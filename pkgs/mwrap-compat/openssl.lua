-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.openssl — OpenSSL 3.5 LTS (3.5.10, 3.5.9, 3.5.1) and 4.1 (4.1.1) as a
-- static library that mcpp compiles from source.
--
-- Every version's archive is the release asset of github.com/mcpplibs/openssl:
-- upstream's release plus what OpenSSL's own Configure generates (headers, C and
-- assembly sources) and an mcpp.toml that lists the library's sources. The
-- consumer's toolchain compiles it inside the build graph: no Perl, no Make, no
-- install-time build, and musl or cross targets work like any other.
--
-- Assembly is built for x86_64 and aarch64 on Linux and macOS; Windows and other
-- 64-bit targets are `no-asm`. That repository's CI requires the exported symbols
-- of OpenSSL's own build and 90% of its speed (85% on macOS). The default feature
-- `optimized` compiles the library with -O3; `default-features = false` follows
-- the consumer's profile.
--
-- OPENSSLDIR is /usr/local/ssl on unix and C:/Program Files/Common Files/SSL on
-- Windows. The install-time builds 3.5.9 and 3.5.1 had before pointed it at their
-- install directory, which held no certificates. They also declared
-- `platform-sdk`, which no longer applies: nothing here is bound to the host's C
-- library.
--
-- PUBLISHED VERSIONS WHOSE BYTES CHANGED (2026-12-22). 3.5.1, 3.5.9, 3.5.10 and
-- 4.1.1 were re-released under new urls and sha256, with `revision` raised so an
-- installed copy is replaced. A one-time exception to "a published name@version
-- keeps its bytes", decided by the maintainer to remove the install() hook. The
-- previous archives stay published. From here on a corrected archive is a new
-- version entry.
--
-- tests/standalone/versions/compat.openssl builds and runs every version on every platform.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "openssl",
    description = "OpenSSL — TLS/crypto library (static, built from source by mcpp)",
    licenses    = {"Apache-2.0"},
    repo        = "https://github.com/openssl/openssl",
    type        = "package",

    xpm = {
        linux = {
            ["4.1.1"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/openssl/releases/download/v4.1.1-mcpp2/openssl-4.1.1-mcpp2.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openssl/releases/download/4.1.1/openssl-4.1.1-mcpp2.tar.gz",
                },
                sha256 = "4189c5d7b7a34b99b2bebe383f21a2d90debf30ce55258522b37cd5e9c1e7ca2",
                -- 1: the archive builds OpenSSL's assembly and -O3 (mcpp2).
                revision = 1,
            },
            ["3.5.10"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/openssl/releases/download/v3.5.10-mcpp2/openssl-3.5.10-mcpp2.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openssl/releases/download/3.5.10/openssl-3.5.10-mcpp2.tar.gz",
                },
                sha256 = "5ce182e13b49399b25c5f20ab7ef3b9bbedda349a55e320c72a37a3393b17e11",
                -- 1: the archive builds OpenSSL's assembly and -O3 (mcpp2).
                revision = 1,
            },
            ["3.5.9"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/openssl/releases/download/v3.5.9-mcpp1/openssl-3.5.9-mcpp1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openssl/releases/download/3.5.9/openssl-3.5.9-mcpp1.tar.gz",
                },
                sha256 = "7a42331ecfb242b39a500b32bd4ca982fb0de892aadac1619f5b24db3a6a1f4e",
                -- 2: install()-time build -> source package (mcpplibs/openssl).
                revision = 2,
            },
            ["3.5.1"] = {
                mcpp_prebuilt = "xim:openssl-dev@3.5.1",
                url = {
                    GLOBAL = "https://github.com/mcpplibs/openssl/releases/download/v3.5.1-mcpp1/openssl-3.5.1-mcpp1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openssl/releases/download/3.5.1/openssl-3.5.1-mcpp1.tar.gz",
                },
                sha256 = "c8f4c40cc14b14bb93db908a75a6629562469d8ea89bd9c37b7728602931ea2d",
                -- 2: install()-time build -> source package (mcpplibs/openssl).
                revision = 2,
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    -- `*` absorbs the archive's openssl-<version>/ layer.
    mcpp = "*/mcpp.toml",
}
