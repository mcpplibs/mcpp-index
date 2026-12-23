-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- libSRTP, SRTP and SRTCP (RFC 3711, RFC 7714), built from the source list of upstream's CMakeLists.txt as the static
-- library. config.h (config_in_cmake.h) and the installed headers <srtp2/*.h> are written here.
--
--   default   upstream's own AES-CM and HMAC-SHA1 (ENABLE_OPENSSL=OFF, ENABLE_MBEDTLS=OFF); no AES-GCM.
--   openssl   compat.openssl does the crypto, AES-GCM included.
--   mbedtls   compat.mbedtls does the crypto, AES-GCM included. With both features on, OpenSSL is used.
--
-- A feature can add sources but not take them out, so the backend-dependent files are included by the mwrap_*.c units,
-- which choose by the features' defines. Upstream's symbols are all srtp_* but the v128_* helpers of crypto/math and
-- the cryptographic self-test data, which are renamed below (MWRAP_SRTP_RENAMES).
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "libsrtp",
    description = "libSRTP: Secure Real-time Transport Protocol (SRTP and SRTCP); OpenSSL or mbedTLS by feature",
    licenses    = { "BSD-3-Clause" },
    repo        = "https://github.com/cisco/libsrtp",
    type        = "package",

    xpm = {
        linux = {
            ["2.8.3"] = {
                url = {
                    GLOBAL = "https://github.com/cisco/libsrtp/archive/refs/tags/v2.8.3.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/libsrtp/releases/download/2.8.3/libsrtp-2.8.3.tar.gz",
                },
                sha256 = "dd658603493bfca0c66acee174c9655083a267f56f69d92a9d931300eb21b059",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language      = "c++23",
        import_std    = false,
        c_standard    = "gnu99",
        license_files = { "*/LICENSE" },
        generated_files = {
            ["mcpp_generated/public/srtp2/srtp.h"] =
[[
/* <srtp2/srtp.h>, the name upstream installs include/srtp.h under. */
#include "../../../libsrtp-2.8.3/include/srtp.h"
]],
            ["mcpp_generated/public/srtp2/cipher.h"] =
[[
/* <srtp2/cipher.h>, the name upstream installs crypto/include/cipher.h under. */
#include "../../../libsrtp-2.8.3/crypto/include/cipher.h"
]],
            ["mcpp_generated/public/srtp2/auth.h"] =
[[
/* <srtp2/auth.h>, the name upstream installs crypto/include/auth.h under. */
#include "../../../libsrtp-2.8.3/crypto/include/auth.h"
]],
            ["mcpp_generated/public/srtp2/crypto_types.h"] =
[[
/* <srtp2/crypto_types.h>, the name upstream installs crypto/include/crypto_types.h under. */
#include "../../../libsrtp-2.8.3/crypto/include/crypto_types.h"
]],
            -- The private headers of crypto/include, for the library's own units only: see include_dirs.
            ["mcpp_generated/private/aes.h"] =
[[
#if defined(MWRAP_LIBSRTP_BUILD)
#include "../../libsrtp-2.8.3/crypto/include/aes.h"
#elif defined(__has_include_next)
#if __has_include_next(<aes.h>)
#include_next <aes.h>
#endif
#endif
]],
            ["mcpp_generated/private/aes_gcm.h"] =
[[
#if defined(MWRAP_LIBSRTP_BUILD)
#include "../../libsrtp-2.8.3/crypto/include/aes_gcm.h"
#elif defined(__has_include_next)
#if __has_include_next(<aes_gcm.h>)
#include_next <aes_gcm.h>
#endif
#endif
]],
            ["mcpp_generated/private/aes_icm.h"] =
[[
#if defined(MWRAP_LIBSRTP_BUILD)
#include "../../libsrtp-2.8.3/crypto/include/aes_icm.h"
#elif defined(__has_include_next)
#if __has_include_next(<aes_icm.h>)
#include_next <aes_icm.h>
#endif
#endif
]],
            ["mcpp_generated/private/aes_icm_ext.h"] =
[[
#if defined(MWRAP_LIBSRTP_BUILD)
#include "../../libsrtp-2.8.3/crypto/include/aes_icm_ext.h"
#elif defined(__has_include_next)
#if __has_include_next(<aes_icm_ext.h>)
#include_next <aes_icm_ext.h>
#endif
#endif
]],
            ["mcpp_generated/private/alloc.h"] =
[[
#if defined(MWRAP_LIBSRTP_BUILD)
#include "../../libsrtp-2.8.3/crypto/include/alloc.h"
#elif defined(__has_include_next)
#if __has_include_next(<alloc.h>)
#include_next <alloc.h>
#endif
#endif
]],
            ["mcpp_generated/private/auth.h"] =
[[
#if defined(MWRAP_LIBSRTP_BUILD)
#include "../../libsrtp-2.8.3/crypto/include/auth.h"
#elif defined(__has_include_next)
#if __has_include_next(<auth.h>)
#include_next <auth.h>
#endif
#endif
]],
            ["mcpp_generated/private/cipher.h"] =
[[
#if defined(MWRAP_LIBSRTP_BUILD)
#include "../../libsrtp-2.8.3/crypto/include/cipher.h"
#elif defined(__has_include_next)
#if __has_include_next(<cipher.h>)
#include_next <cipher.h>
#endif
#endif
]],
            ["mcpp_generated/private/cipher_priv.h"] =
[[
#if defined(MWRAP_LIBSRTP_BUILD)
#include "../../libsrtp-2.8.3/crypto/include/cipher_priv.h"
#elif defined(__has_include_next)
#if __has_include_next(<cipher_priv.h>)
#include_next <cipher_priv.h>
#endif
#endif
]],
            ["mcpp_generated/private/cipher_types.h"] =
[[
#if defined(MWRAP_LIBSRTP_BUILD)
#include "../../libsrtp-2.8.3/crypto/include/cipher_types.h"
#elif defined(__has_include_next)
#if __has_include_next(<cipher_types.h>)
#include_next <cipher_types.h>
#endif
#endif
]],
            ["mcpp_generated/private/crypto_kernel.h"] =
[[
#if defined(MWRAP_LIBSRTP_BUILD)
#include "../../libsrtp-2.8.3/crypto/include/crypto_kernel.h"
#elif defined(__has_include_next)
#if __has_include_next(<crypto_kernel.h>)
#include_next <crypto_kernel.h>
#endif
#endif
]],
            ["mcpp_generated/private/crypto_types.h"] =
[[
#if defined(MWRAP_LIBSRTP_BUILD)
#include "../../libsrtp-2.8.3/crypto/include/crypto_types.h"
#elif defined(__has_include_next)
#if __has_include_next(<crypto_types.h>)
#include_next <crypto_types.h>
#endif
#endif
]],
            ["mcpp_generated/private/datatypes.h"] =
[[
#if defined(MWRAP_LIBSRTP_BUILD)
#include "../../libsrtp-2.8.3/crypto/include/datatypes.h"
#elif defined(__has_include_next)
#if __has_include_next(<datatypes.h>)
#include_next <datatypes.h>
#endif
#endif
]],
            ["mcpp_generated/private/err.h"] =
[[
#if defined(MWRAP_LIBSRTP_BUILD)
#include "../../libsrtp-2.8.3/crypto/include/err.h"
#elif defined(__has_include_next)
#if __has_include_next(<err.h>)
#include_next <err.h>
#endif
#endif
]],
            ["mcpp_generated/private/hmac.h"] =
[[
#if defined(MWRAP_LIBSRTP_BUILD)
#include "../../libsrtp-2.8.3/crypto/include/hmac.h"
#elif defined(__has_include_next)
#if __has_include_next(<hmac.h>)
#include_next <hmac.h>
#endif
#endif
]],
            ["mcpp_generated/private/integers.h"] =
[[
#if defined(MWRAP_LIBSRTP_BUILD)
#include "../../libsrtp-2.8.3/crypto/include/integers.h"
#elif defined(__has_include_next)
#if __has_include_next(<integers.h>)
#include_next <integers.h>
#endif
#endif
]],
            ["mcpp_generated/private/key.h"] =
[[
#if defined(MWRAP_LIBSRTP_BUILD)
#include "../../libsrtp-2.8.3/crypto/include/key.h"
#elif defined(__has_include_next)
#if __has_include_next(<key.h>)
#include_next <key.h>
#endif
#endif
]],
            ["mcpp_generated/private/null_auth.h"] =
[[
#if defined(MWRAP_LIBSRTP_BUILD)
#include "../../libsrtp-2.8.3/crypto/include/null_auth.h"
#elif defined(__has_include_next)
#if __has_include_next(<null_auth.h>)
#include_next <null_auth.h>
#endif
#endif
]],
            ["mcpp_generated/private/null_cipher.h"] =
[[
#if defined(MWRAP_LIBSRTP_BUILD)
#include "../../libsrtp-2.8.3/crypto/include/null_cipher.h"
#elif defined(__has_include_next)
#if __has_include_next(<null_cipher.h>)
#include_next <null_cipher.h>
#endif
#endif
]],
            ["mcpp_generated/private/rdb.h"] =
[[
#if defined(MWRAP_LIBSRTP_BUILD)
#include "../../libsrtp-2.8.3/crypto/include/rdb.h"
#elif defined(__has_include_next)
#if __has_include_next(<rdb.h>)
#include_next <rdb.h>
#endif
#endif
]],
            ["mcpp_generated/private/rdbx.h"] =
[[
#if defined(MWRAP_LIBSRTP_BUILD)
#include "../../libsrtp-2.8.3/crypto/include/rdbx.h"
#elif defined(__has_include_next)
#if __has_include_next(<rdbx.h>)
#include_next <rdbx.h>
#endif
#endif
]],
            ["mcpp_generated/private/sha1.h"] =
[[
#if defined(MWRAP_LIBSRTP_BUILD)
#include "../../libsrtp-2.8.3/crypto/include/sha1.h"
#elif defined(__has_include_next)
#if __has_include_next(<sha1.h>)
#include_next <sha1.h>
#endif
#endif
]],
            ["mcpp_generated/private/config.h"] =
[[
/* config_in_cmake.h of libsrtp 2.8.3, with what CMake finds on each platform. */
#if !defined(MWRAP_LIBSRTP_BUILD)
/* A consumer's own <config.h>, not this one. */
#if defined(__has_include_next)
#if __has_include_next(<config.h>)
#include_next <config.h>
#endif
#endif
#elif !defined(MWRAP_LIBSRTP_CONFIG_H)
#define MWRAP_LIBSRTP_CONFIG_H

#define PACKAGE_VERSION "2.8.3"
#define PACKAGE_STRING "libsrtp2 2.8.3"

#if defined(MWRAP_SRTP_OPENSSL)
#define OPENSSL 1
#define GCM 1
#elif defined(MWRAP_SRTP_MBEDTLS)
#define MBEDTLS 1
#define GCM 1
#endif

#define CPU_CISC 1
#if !defined(__APPLE__) && (defined(__x86_64__) || defined(_M_X64))
#define HAVE_X86 1
#endif
#if defined(__BYTE_ORDER__) && __BYTE_ORDER__ == __ORDER_BIG_ENDIAN__
#define WORDS_BIGENDIAN 1
#endif

#define HAVE_INTTYPES_H 1
#define HAVE_STDINT_H 1
#define HAVE_STDLIB_H 1
#define HAVE_SYS_TYPES_H 1
#if defined(_WIN32)
#define HAVE_WINDOWS_H 1
#define HAVE_WINSOCK2_H 1
#define SIZEOF_UNSIGNED_LONG 4
#else
#define HAVE_ARPA_INET_H 1
#define HAVE_NETINET_IN_H 1
#define HAVE_SYS_SOCKET_H 1
#define HAVE_UNISTD_H 1
#define HAVE_INET_ATON 1
#define HAVE_INET_PTON 1
#define HAVE_SIGACTION 1
#define HAVE_USLEEP 1
#if defined(__linux__)
#define HAVE_BYTESWAP_H 1
#endif
#if defined(__LP64__)
#define SIZEOF_UNSIGNED_LONG 8
#else
#define SIZEOF_UNSIGNED_LONG 4
#endif
#endif
#define SIZEOF_UNSIGNED_LONG_LONG 8

#define HAVE_UINT8_T 1
#define HAVE_UINT16_T 1
#define HAVE_UINT32_T 1
#define HAVE_UINT64_T 1
#define HAVE_INT32_T 1
#define HAVE_INLINE 1

/* As upstream's template: MSVC does not say which vector instructions it may use. */
#if !defined(__SSE2__) && defined(_MSC_VER) && !defined(__clang__) && defined(_M_X64)
#define __SSE2__
#endif

#endif
]],
            ["mcpp_generated/mwrap_cipher_icm.c"] =
[[
/* AES counter mode of the chosen backend. */
#if defined(MWRAP_SRTP_OPENSSL)
#include "../libsrtp-2.8.3/crypto/cipher/aes_icm_ossl.c"
#elif defined(MWRAP_SRTP_MBEDTLS)
#include "../libsrtp-2.8.3/crypto/cipher/aes_icm_mbedtls.c"
#else
#include "../libsrtp-2.8.3/crypto/cipher/aes_icm.c"
#endif
]],
            ["mcpp_generated/mwrap_cipher_gcm.c"] =
[[
/* AES-GCM, which only the external backends have. */
#if defined(MWRAP_SRTP_OPENSSL)
#include "../libsrtp-2.8.3/crypto/cipher/aes_gcm_ossl.c"
#elif defined(MWRAP_SRTP_MBEDTLS)
#include "../libsrtp-2.8.3/crypto/cipher/aes_gcm_mbedtls.c"
#else
typedef int mwrap_srtp_no_gcm;
#endif
]],
            ["mcpp_generated/mwrap_hmac.c"] =
[[
/* HMAC-SHA1 of the chosen backend. */
#if defined(MWRAP_SRTP_OPENSSL)
#include "../libsrtp-2.8.3/crypto/hash/hmac_ossl.c"
#elif defined(MWRAP_SRTP_MBEDTLS)
#include "../libsrtp-2.8.3/crypto/hash/hmac_mbedtls.c"
#else
#include "../libsrtp-2.8.3/crypto/hash/hmac.c"
#endif
]],
            ["mcpp_generated/mwrap_aes.c"] =
[[
/* Upstream's own AES, only without an external backend. */
#if !defined(MWRAP_SRTP_OPENSSL) && !defined(MWRAP_SRTP_MBEDTLS)
#include "../libsrtp-2.8.3/crypto/cipher/aes.c"
#else
typedef int mwrap_srtp_external_aes;
#endif
]],
            ["mcpp_generated/mwrap_sha1.c"] =
[[
/* Upstream's own SHA-1, only without an external backend. */
#if !defined(MWRAP_SRTP_OPENSSL) && !defined(MWRAP_SRTP_MBEDTLS)
#include "../libsrtp-2.8.3/crypto/hash/sha1.c"
#else
typedef int mwrap_srtp_external_sha1;
#endif
]],
        },
        -- A consumer sees <srtp2/srtp.h>, <srtp2/cipher.h>, <srtp2/auth.h> and <srtp2/crypto_types.h>; cipher.h and
        -- auth.h include "srtp.h", found in include/. mcpp puts every include directory on the consumer's path, so
        -- crypto/include is not one: its err.h would hide the C library's <err.h>. The library's units find those
        -- headers through mcpp_generated/private, which steps aside (#include_next) for everyone else.
        include_dirs         = { "mcpp_generated/public", "mcpp_generated/private", "*/include" },
        private_include_dirs = { "mcpp_generated/private" },
        sources = {
            "*/srtp/srtp.c",
            "*/crypto/cipher/cipher.c",
            "*/crypto/cipher/cipher_test_cases.c",
            "*/crypto/cipher/null_cipher.c",
            "*/crypto/hash/auth.c",
            "*/crypto/hash/auth_test_cases.c",
            "*/crypto/hash/null_auth.c",
            "*/crypto/kernel/alloc.c",
            "*/crypto/kernel/crypto_kernel.c",
            "*/crypto/kernel/err.c",
            "*/crypto/kernel/key.c",
            "*/crypto/math/datatypes.c",
            "*/crypto/replay/rdb.c",
            "*/crypto/replay/rdbx.c",
            "mcpp_generated/mwrap_cipher_icm.c",
            "mcpp_generated/mwrap_cipher_gcm.c",
            "mcpp_generated/mwrap_hmac.c",
            "mcpp_generated/mwrap_aes.c",
            "mcpp_generated/mwrap_sha1.c",
        },
        cflags = {
            "-DHAVE_CONFIG_H", "-DMWRAP_LIBSRTP_BUILD",
            -- The global names of upstream without the library's prefix (MWRAP_SRTP_RENAMES).
            "-DSHA_K0=mwrap_srtp_SHA_K0",
            "-DSHA_K1=mwrap_srtp_SHA_K1",
            "-DSHA_K2=mwrap_srtp_SHA_K2",
            "-DSHA_K3=mwrap_srtp_SHA_K3",
            "-Dbitvector_alloc=mwrap_srtp_bitvector_alloc",
            "-Dbitvector_dealloc=mwrap_srtp_bitvector_dealloc",
            "-Dbitvector_left_shift=mwrap_srtp_bitvector_left_shift",
            "-Dbitvector_set_to_zero=mwrap_srtp_bitvector_set_to_zero",
            "-Dget_protect_trailer_length=mwrap_srtp_get_protect_trailer_length",
            "-Dmod_srtp=mwrap_srtp_mod_srtp",
            "-Doctet_string_set_to_zero=mwrap_srtp_octet_string_set_to_zero",
            "-Dstream_get_protect_trailer_length=mwrap_srtp_stream_get_protect_trailer_length",
            "-Dv128_bit_string=mwrap_srtp_v128_bit_string",
            "-Dv128_copy_octet_string=mwrap_srtp_v128_copy_octet_string",
            "-Dv128_hex_string=mwrap_srtp_v128_hex_string",
            "-Dv128_left_shift=mwrap_srtp_v128_left_shift",
        },
        features = {
            ["openssl"] = {
                defines = { "MWRAP_SRTP_OPENSSL" },
                deps = { ["compat.openssl"] = "~3.5.9" },
            },
            ["mbedtls"] = {
                defines = { "MWRAP_SRTP_MBEDTLS" },
                deps = { ["compat.mbedtls"] = "~3.6.8" },
            },
        },
        targets = { srtp2 = { kind = "lib" } },
        deps    = {},
        windows = {
            -- By name: cl.exe's link.exe does not read `-l`.
            runtime = { libraries = { "ws2_32" } },
        },
        target_cfg = {
            ['cfg(compiler = "msvc")'] = { cflags = { "/std:c17" } },
        },
    },
}
