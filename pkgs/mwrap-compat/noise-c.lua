-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- Noise-C: the Noise Protocol Framework in C (libnoiseprotocol), with its libsodium back end, as
-- upstream's src/protocol/Makefile.am builds it with --with-libsodium: Curve25519, ChaChaPoly, AES-GCM
-- (libsodium's where the CPU has it, the reference code otherwise), SHA-256, SHA-512, BLAKE2b and Ed25519
-- from compat.libsodium; Curve448, BLAKE2s and NewHope from Noise-C's own reference code. Upstream cuts
-- no releases: the archive of a commit is pinned under a date version (2023.12.06 is cfe25410's commit
-- date), as compat.nanosvg has it. Ed448-Goldilocks' field arithmetic is its portable 32-bit one
-- (arch_32) on every target, so the Web builds the same code. The key loader and protobufs libraries
-- (libnoisekeys, libnoiseprotobufs) are not built.
package = {
    spec = "1",
    namespace = "compat",
    name = "noise-c",
    description = "Noise-C: the Noise Protocol Framework in C, its libsodium back end",
    licenses = {"MIT"},
    repo = "https://github.com/rweather/noise-c",
    type = "package",

    xpm = {
        linux = {
            ["2023.12.06"] = {
                url    = {
                    GLOBAL = "https://github.com/rweather/noise-c/archive/cfe25410979a87391bb9ac8d4d4bef64e9f268c6.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/noise-c/releases/download/2023.12.06/noise-c-2023.12.06.tar.gz",
                },
                sha256 = "d95cdd666124e9d1175c0c24024d7cabcd71149a9dbfe0de3aca43c562f7ac12",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language = "c++23",
        import_std = false,
        c_standard = "gnu11",
        license_files = { "*/COPYING" },
        -- <noise/protocol.h>; the sources' own headers are the package's.
        include_dirs = {
            "*/include", "*/src", "*/src/protocol", "*/src/crypto/goldilocks/src/include",
            "*/src/crypto/goldilocks/src/p448", "*/src/crypto/goldilocks/src/p448/arch_32",
        },
        private_include_dirs = {
            "*/src", "*/src/protocol", "*/src/crypto/goldilocks/src/include",
            "*/src/crypto/goldilocks/src/p448", "*/src/crypto/goldilocks/src/p448/arch_32",
        },
        sources = {
            "*/src/protocol/cipherstate.c", "*/src/protocol/dhstate.c", "*/src/protocol/errors.c",
            "*/src/protocol/handshakestate.c", "*/src/protocol/hashstate.c", "mcpp_generated/internal_with_sodium.c",
            "*/src/protocol/names.c", "*/src/protocol/patterns.c", "*/src/protocol/randstate.c",
            "*/src/protocol/signstate.c", "*/src/protocol/symmetricstate.c", "*/src/protocol/util.c",
            "*/src/protocol/rand_sodium.c",
            "*/src/backend/ref/dh-curve448.c", "*/src/backend/ref/dh-newhope.c", "*/src/backend/ref/hash-blake2s.c",
            "*/src/backend/ref/cipher-aesgcm.c",
            "*/src/backend/sodium/cipher-aesgcm.c", "*/src/backend/sodium/cipher-chachapoly.c",
            "*/src/backend/sodium/dh-curve25519.c", "*/src/backend/sodium/hash-blake2b.c",
            "*/src/backend/sodium/hash-sha256.c", "*/src/backend/sodium/hash-sha512.c",
            "*/src/backend/sodium/sign-ed25519.c",
            "*/src/crypto/blake2/blake2s.c", "mcpp_generated/curve448_portable.c",
            "mcpp_generated/p448_portable.c",
            "*/src/crypto/newhope/batcher.c", "*/src/crypto/newhope/error_correction.c",
            "*/src/crypto/newhope/fips202.c", "*/src/crypto/newhope/newhope.c", "*/src/crypto/newhope/ntt.c",
            "*/src/crypto/newhope/poly.c", "*/src/crypto/newhope/precomp.c", "*/src/crypto/newhope/reduce.c",
            "*/src/crypto/aes/rijndael-alg-fst.c", "*/src/crypto/ghash/ghash.c",
        },
        -- src/protocol/internal.c calls crypto_aead_aes256gcm_is_available() without including <sodium.h>: an
        -- implicit declaration, which C99 and later refuse (GCC 14, Clang 16 by default). This unit compiles it
        -- with the header first.
        -- goldilocks' word.h (through field.h) defines malloc_vector with posix_memalign, which the Universal CRT does
        -- not have: C99 refuses the implicit declaration. These two units are compiled after a definition of it over
        -- _aligned_malloc on Windows; malloc_vector is never called in them (scalarmul.c, its user, is not built).
        generated_files = {
            ["mcpp_generated/internal_with_sodium.c"] = "#include <sodium.h>\n#include \"internal.c\"\n",
            ["mcpp_generated/curve448_portable.c"] = "#include \"posix_memalign_windows.h\"\n#include \"crypto/curve448/curve448.c\"\n",
            ["mcpp_generated/p448_portable.c"] = "#include \"posix_memalign_windows.h\"\n#include \"crypto/goldilocks/src/p448/arch_32/p448.c\"\n",
            ["mcpp_generated/posix_memalign_windows.h"] = "#if defined(_WIN32)\n#include <malloc.h>\n#include <stddef.h>\nstatic int posix_memalign(void **out, size_t alignment, size_t size) { *out = _aligned_malloc(size, alignment); return *out ? 0 : 12; }\n#endif\n",
        },
        cflags = { "-DUSE_LIBSODIUM=1" },
        -- Upstream tells Windows by WIN32 (its Visual Studio projects define it): <malloc.h> for alloca instead of
        -- <alloca.h>, and the byte order of ghash and BLAKE2s. Clang and MSVC define only _WIN32.
        windows = { cflags = { "-DWIN32=1" } },
        targets = { ["noise-c"] = { kind = "lib" } },
        deps = { ["compat.libsodium"] = "^1.0.22" },
    },
}
