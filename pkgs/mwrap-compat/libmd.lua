-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- compat.libmd -- libmd 1.3.0, the BSD message digests (MD2, MD4, MD5, RIPEMD-160, SHA-1, SHA-2, SHA-3): the sources
-- src/Makefile.am lists, with the eleven *hl.c files the release archive carries already made from helper.c. Linux only.
--
-- config.h holds the one configure answer a source asks for on glibc 2.25+ and musl 1.1.20+: explicit_bzero exists, so
-- src/bzero.c is not built. Not built: the version script of the shared library (the old symbol versions of the ABI);
-- the library here is static, as compat.libbsd that depends on it.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "libmd",
    description = "libmd: the message digest functions of the BSDs (MD5, SHA-1, SHA-2, SHA-3, RIPEMD-160)",
    licenses    = { "BSD-3-Clause", "BSD-2-Clause", "ISC", "Beerware", "LicenseRef-public-domain" },
    repo        = "https://gitlab.freedesktop.org/libbsd/libmd",
    type        = "package",

    xpm = {
        linux = {
            ["1.3.0"] = {
                url    = {
                    GLOBAL = "https://libbsd.freedesktop.org/releases/libmd-1.3.0.tar.xz",
                    CN = "https://gitcode.com/mcpp-res-1/libmd/releases/download/1.3.0/libmd-1.3.0.tar.xz",
                },
                sha256 = "fc0f1eb6b6766470326f2c014693809190e67dba84274a6fbae9d4912d066706",
                -- 1: added CN mirror (gitcode mcpp-res-1); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
    },

    mcpp = {
        language      = "c++23",
        import_std    = false,
        c_standard    = "gnu11",
        license_files = { "*/COPYING" },
        generated_files = {
            ["mcpp_generated/private/config.h"] =
[[
/* compat.libmd: what configure answers on glibc and musl. */
#ifndef MCPP_LIBMD_CONFIG_H
#define MCPP_LIBMD_CONFIG_H
#define _GNU_SOURCE 1
#define HAVE_EXPLICIT_BZERO 1
#define HAVE_UNISTD_H 1
#define PACKAGE_VERSION "1.3.0"
#endif
]],
        },
        include_dirs         = { "*/include", "mcpp_generated/private" },
        private_include_dirs = { "mcpp_generated/private" },
        sources = {
            "*/src/keccak.c",
            "*/src/md2.c",
            "*/src/md2hl.c",
            "*/src/md4.c",
            "*/src/md4hl.c",
            "*/src/md5.c",
            "*/src/md5hl.c",
            "*/src/rmd160.c",
            "*/src/rmd160hl.c",
            "*/src/sha1.c",
            "*/src/sha1hl.c",
            "*/src/sha224hl.c",
            "*/src/sha256hl.c",
            "*/src/sha2.c",
            "*/src/sha384hl.c",
            "*/src/sha3.c",
            "*/src/sha512_224hl.c",
            "*/src/sha512_256hl.c",
            "*/src/sha512hl.c",
        },
        targets = { md = { kind = "lib" } },
        deps    = {},
    },
}
