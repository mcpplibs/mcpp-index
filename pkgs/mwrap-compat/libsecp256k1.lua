-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.libsecp256k1 — libsecp256k1 0.8.0, ECDSA and Schnorr signatures on the curve secp256k1 (MIT). The
-- three C files of upstream's build with every module (ECDH, recovery, extrakeys, schnorrsig, MuSig2,
-- ElligatorSwift, silent payments; upstream leaves recovery off by default) and its default table sizes
-- (ecmult window 15, 86 KiB signing table). Portable C: the x86_64 assembly is not used.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "libsecp256k1",
    description = "libsecp256k1, signatures and key operations on the elliptic curve secp256k1 (static)",
    licenses    = { "MIT" },
    repo        = "https://github.com/bitcoin-core/secp256k1",
    type        = "package",

    xpm = {
        linux = {
            ["0.8.0"] = {
                url    = {
                    GLOBAL = "https://github.com/bitcoin-core/secp256k1/archive/refs/tags/v0.8.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/libsecp256k1/releases/download/0.8.0/libsecp256k1-0.8.0.tar.gz",
                },
                sha256 = "eb52b0e9239dff7dc26be5f9623567141b8720ec47da29eb3c1e0a660d17c8bb",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language      = "c++23",
        import_std    = false,
        c_standard    = "c99",
        license_files = { "*/COPYING" },
        include_dirs  = { "*/include" },
        cflags        = {
            "-DENABLE_MODULE_ECDH=1",
            "-DENABLE_MODULE_RECOVERY=1",
            "-DENABLE_MODULE_EXTRAKEYS=1",
            "-DENABLE_MODULE_SCHNORRSIG=1",
            "-DENABLE_MODULE_MUSIG=1",
            "-DENABLE_MODULE_ELLSWIFT=1",
            "-DENABLE_MODULE_SILENTPAYMENTS=1",
            "-DECMULT_WINDOW_SIZE=15",
            "-DCOMB_BLOCKS=43",
            "-DCOMB_TEETH=6",
        },
        sources       = {
            "*/src/precomputed_ecmult.c",
            "*/src/precomputed_ecmult_gen.c",
            "*/src/secp256k1.c",
        },
        -- SECP256K1_STATIC: without it the headers declare every function __declspec(dllimport) on Windows.
        features      = {
            ["default"]   = { implies = { "staticlib" } },
            ["staticlib"] = { defines = { "SECP256K1_STATIC" } },
        },
        targets       = { ["secp256k1"] = { kind = "lib" } },
        deps          = {},
        -- mcpp does not pass c_standard to cl.exe.
        target_cfg    = { ["cfg(compiler = \"msvc\")"] = { cflags = { "/std:c17" } } },
    },
}
