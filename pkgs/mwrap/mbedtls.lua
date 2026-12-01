-- Immutable upstream-aligned mwrap source release (mbedtls-m mwrap-3.6.8;
-- mwrap-3.6.8.1 is a wrapper revision: each hash group its own sub-module, as
-- the mwrap spec names them, the root re-exporting the six).
-- GLOBAL only: the CN mirror under mcpp-res is a maintainer's step; the
-- plain string form is what the lint allows until then (docs/cn-mirror.md).
--
-- The wrapper is Apache-2.0; the library it links, compat.mbedtls (Mbed TLS
-- 3.6.8), is Apache-2.0 OR GPL-2.0-or-later, linked statically: the package
-- deploys Mbed TLS's README and LICENSE beside programs (runtime.deploy).
package = {
    spec = "1",
    namespace = "mcpplibs.mwrap",
    name = "mbedtls",
    description = "mbedtls-m: Mbed TLS 3.6.8 hashes (SHA-1, SHA-224/256, SHA-384/512, SHA-3, MD5, the generic digest and HMAC) as C++23 modules over compat.mbedtls",
    licenses = { "Apache-2.0" },
    repo = "https://github.com/mcpplibs/mbedtls-m",
    type = "package",
    extensions = {
        autoupdate = {
            tag = "mwrap-${version}",
            url = "https://github.com/mcpplibs/mbedtls-m/releases/download/${tag}/mbedtls-m-${version}.tar.gz",
        },
    },
    xpm = {
        linux = {
            ["3.6.8"] = {
                url = "https://github.com/mcpplibs/mbedtls-m/releases/download/mwrap-3.6.8/mbedtls-m-3.6.8.tar.gz",
                sha256 = "91a2ecb55857499426bc764a3b7c1a1f2f94d3f8051e962cb4ff1db99f2c1584",
            },
            ["3.6.8.1"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/mbedtls-m/releases/download/mwrap-3.6.8.1/mbedtls-m-3.6.8.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mwrap-mbedtls/releases/download/3.6.8.1/mbedtls-m-3.6.8.1.tar.gz",
                },
                sha256 = "bcd9eb19871be089bf1add6672941425eab92a0310ec236a63115ca0b3a15e94",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx = {
            ["3.6.8"] = {
                url = "https://github.com/mcpplibs/mbedtls-m/releases/download/mwrap-3.6.8/mbedtls-m-3.6.8.tar.gz",
                sha256 = "91a2ecb55857499426bc764a3b7c1a1f2f94d3f8051e962cb4ff1db99f2c1584",
            },
            ["3.6.8.1"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/mbedtls-m/releases/download/mwrap-3.6.8.1/mbedtls-m-3.6.8.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mwrap-mbedtls/releases/download/3.6.8.1/mbedtls-m-3.6.8.1.tar.gz",
                },
                sha256 = "bcd9eb19871be089bf1add6672941425eab92a0310ec236a63115ca0b3a15e94",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        windows = {
            ["3.6.8"] = {
                url = "https://github.com/mcpplibs/mbedtls-m/releases/download/mwrap-3.6.8/mbedtls-m-3.6.8.tar.gz",
                sha256 = "91a2ecb55857499426bc764a3b7c1a1f2f94d3f8051e962cb4ff1db99f2c1584",
            },
            ["3.6.8.1"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/mbedtls-m/releases/download/mwrap-3.6.8.1/mbedtls-m-3.6.8.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mwrap-mbedtls/releases/download/3.6.8.1/mbedtls-m-3.6.8.1.tar.gz",
                },
                sha256 = "bcd9eb19871be089bf1add6672941425eab92a0310ec236a63115ca0b3a15e94",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
    },
}
