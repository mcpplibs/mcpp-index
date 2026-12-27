-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- libpq, the C client library of PostgreSQL, by itself: the files upstream's meson.build and Makefile give to the
-- static libpq (src/interfaces/libpq with what it takes from src/common and src/port). The headers that configure
-- generates (pg_config.h, pg_config_os.h, pg_config_paths.h) are written here for 64-bit Linux, macOS and Windows,
-- with upstream's defaults (port 5432, prefix /usr/local/pgsql). Without GSSAPI, LDAP, NLS and OAuth device flow.
--
--   default         no TLS (upstream's configure default); SCRAM and MD5 authentication with libpq's own hashes.
--   openssl         TLS by compat.openssl (configure --with-openssl): fe-secure-openssl.c, and the hashes by OpenSSL.
--
-- Consumers see <libpq-fe.h>, <libpq-events.h>, <postgres_ext.h> and <libpq/libpq-fs.h>.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "libpq",
    description = "libpq: the C client library of PostgreSQL; TLS by the openssl feature",
    licenses    = { "PostgreSQL" },
    repo        = "https://github.com/postgres/postgres",
    type        = "package",

    xpm = {
        linux = {
            ["19.0"] = {
                url = {
                    GLOBAL = "https://ftp.postgresql.org/pub/source/v19.0/postgresql-19.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/libpq/releases/download/19.0/libpq-19.0.tar.gz",
                },
                sha256 = "763a0da85d78278db309b7fdc63dc7f980b256507a97384f074a6c78dd6d926a",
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
        c_standard    = "gnu11",
        license_files = { "*/COPYRIGHT" },
        generated_files = {
            ["mcpp_generated/public/libpq-fe.h"] =
[[
/* <libpq-fe.h> as upstream installs it. */
#include "../../postgresql-19.0/src/interfaces/libpq/libpq-fe.h"
]],
            ["mcpp_generated/public/libpq-events.h"] =
[[
/* <libpq-events.h> as upstream installs it. */
#include "../../postgresql-19.0/src/interfaces/libpq/libpq-events.h"
]],
            ["mcpp_generated/public/postgres_ext.h"] =
[[
/* <postgres_ext.h> as upstream installs it. */
#include "../../postgresql-19.0/src/include/postgres_ext.h"
]],
            ["mcpp_generated/public/libpq/libpq-fs.h"] =
[[
/* <libpq/libpq-fs.h> as upstream installs it. */
#include "../../../postgresql-19.0/src/include/libpq/libpq-fs.h"
]],
            ["mcpp_generated/private/pg_config.h"] =
[[
/* pg_config.h of PostgreSQL 19.0 for libpq, written from src/include/pg_config.h.in with what upstream's meson.build
   finds on each platform: 64-bit Linux (glibc or musl), macOS and Windows; GCC, Clang or MSVC. */
#ifndef MWRAP_PG_CONFIG_H
#define MWRAP_PG_CONFIG_H

#if defined(__linux__)
#include <features.h>
#endif

#define PG_MAJORVERSION "19"
#define PG_MAJORVERSION_NUM 19
#define PG_MINORVERSION_NUM 0
#define PG_VERSION "19.0"
#define PG_VERSION_NUM 190000
#define DEF_PGPORT 5432
#define DEF_PGPORT_STR "5432"
#define PG_KRB_SRVNAM "postgres"
#define BLCKSZ 8192
#define XLOG_BLCKSZ 8192
#define MEMSET_LOOP_LIMIT 1024

#define ALIGNOF_SHORT 2
#define ALIGNOF_INT 4
#define ALIGNOF_INT64_T 8
#define ALIGNOF_DOUBLE 8
#define MAXIMUM_ALIGNOF 8
#define SIZEOF_LONG_LONG 8
#define SIZEOF_VOID_P 8
#define SIZEOF_SIZE_T 8
#define SIZEOF_INTMAX_T 8
#define pg_restrict __restrict

#if defined(_MSC_VER) && !defined(__clang__)
#define SIZEOF_LONG 4
#define ALIGNOF_LONG 4
#define typeof __typeof__
#else
#define SIZEOF_LONG __SIZEOF_LONG__
#define ALIGNOF_LONG __SIZEOF_LONG__
/* For the MSVC target, with clang too, c.h writes its alignment as __declspec(align) after the declarator, which is
   not allowed there: no 128-bit integers then, as upstream has none. */
#if !defined(_MSC_VER)
#define PG_INT128_TYPE __int128
#define ALIGNOF_PG_INT128_TYPE 16
#endif
#define HAVE_TYPEOF 1
#define HAVE_VISIBILITY_ATTRIBUTE 1
#define HAVE__BUILTIN_BSWAP16 1
#define HAVE__BUILTIN_BSWAP32 1
#define HAVE__BUILTIN_BSWAP64 1
#define HAVE__BUILTIN_CLZ 1
#define HAVE__BUILTIN_CTZ 1
#define HAVE__BUILTIN_CONSTANT_P 1
#define HAVE__BUILTIN_OP_OVERFLOW 1
#define HAVE__BUILTIN_TYPES_COMPATIBLE_P 1
#define HAVE__BUILTIN_UNREACHABLE 1
#endif

#if defined(__clang__)
#define PG_C_PRINTF_ATTRIBUTE printf
#define PG_CXX_PRINTF_ATTRIBUTE printf
#else
#define PG_C_PRINTF_ATTRIBUTE gnu_printf
#define PG_CXX_PRINTF_ATTRIBUTE gnu_printf
#endif

#define HAVE_INET_PTON 1
#define HAVE_SOCKLEN_T 1

#if !defined(_WIN32)
#define HAVE_INET_ATON 1
#define HAVE_GETOPT 1
#define HAVE_MKDTEMP 1
#define HAVE_SA_SIGINFO 1
#define HAVE_STRERROR_R 1
#define HAVE_STRINGS_H 1
#define HAVE_TERMIOS_H 1
#endif

#if defined(__linux__)
#define DLSUFFIX ".so"
#define HAVE_UCHAR_H 1
#define HAVE_DECL_FDATASYNC 1
#define HAVE_DECL_POSIX_FADVISE 1
#define HAVE_DECL_PREADV 1
#define HAVE_DECL_PWRITEV 1
#define HAVE_EXPLICIT_BZERO 1
#if !defined(__GLIBC__)
#define STRERROR_R_INT 1
#define HAVE_DECL_STRLCAT 1
#define HAVE_DECL_STRLCPY 1
#elif __GLIBC_PREREQ(2, 38)
#define HAVE_DECL_STRLCAT 1
#define HAVE_DECL_STRLCPY 1
#endif
#elif defined(__APPLE__)
#define DLSUFFIX ".dylib"
#define HAVE_XLOCALE_H 1
#define HAVE_GETPEEREID 1
#define HAVE_SYS_UCRED_H 1
#define HAVE_DECL_F_FULLFSYNC 1
#define HAVE_DECL_MEMSET_S 1
#define HAVE_DECL_STRLCAT 1
#define HAVE_DECL_STRLCPY 1
#define HAVE_DECL_STRSEP 1
#define HAVE_DECL_TIMINGSAFE_BCMP 1
#define STRERROR_R_INT 1
#elif defined(_WIN32)
#define DLSUFFIX ".dll"
#define HAVE_CRTDEFS_H 1
#endif

/* The openssl feature defines USE_OPENSSL; compat.openssl 3.5 has all of these. */
#if defined(USE_OPENSSL)
#define OPENSSL_API_COMPAT 0x10101000L
#define HAVE_SSL_CTX_SET_CERT_CB 1
#define HAVE_SSL_CTX_SET_KEYLOG_CALLBACK 1
#define HAVE_X509_GET_SIGNATURE_INFO 1
#endif

#endif
]],
            ["mcpp_generated/private/pg_config_os.h"] =
[[
/* What upstream's build copies from src/include/port/<system>.h. */
#if defined(_WIN32)
#include "port/win32.h"
#elif defined(__APPLE__)
#include "port/darwin.h"
#else
#include "port/linux.h"
#endif
]],
            ["mcpp_generated/private/pg_config_paths.h"] =
[[
/* The directories of upstream's default prefix, /usr/local/pgsql. */
#define PGBINDIR "/usr/local/pgsql/bin"
#define PGSHAREDIR "/usr/local/pgsql/share"
#define SYSCONFDIR "/usr/local/pgsql/etc"
#define INCLUDEDIR "/usr/local/pgsql/include"
#define PKGINCLUDEDIR "/usr/local/pgsql/include"
#define INCLUDEDIRSERVER "/usr/local/pgsql/include/server"
#define LIBDIR "/usr/local/pgsql/lib"
#define PKGLIBDIR "/usr/local/pgsql/lib"
#define LOCALEDIR "/usr/local/pgsql/share/locale"
#define DOCDIR "/usr/local/pgsql/share/doc/"
#define HTMLDIR "/usr/local/pgsql/share/doc/"
#define MANDIR "/usr/local/pgsql/share/man"
]],
            ["mcpp_generated/mwrap_pq_cryptohash.c"] =
[[
/* With the openssl feature upstream builds the OpenSSL file instead. */
#include "c.h"
#if defined(USE_OPENSSL)
#include "../postgresql-19.0/src/common/cryptohash_openssl.c"
#else
#include "../postgresql-19.0/src/common/cryptohash.c"
#endif
]],
            ["mcpp_generated/mwrap_pq_hmac.c"] =
[[
/* With the openssl feature upstream builds the OpenSSL file instead. */
#include "c.h"
#if defined(USE_OPENSSL)
#include "../postgresql-19.0/src/common/hmac_openssl.c"
#else
#include "../postgresql-19.0/src/common/hmac.c"
#endif
]],
            ["mcpp_generated/mwrap_pq_md5.c"] =
[[
/* Without OpenSSL libpq brings this hash itself. */
#include "c.h"
#if !defined(USE_OPENSSL)
#include "../postgresql-19.0/src/common/md5.c"
#else
typedef int mwrap_pq_no_md5;
#endif
]],
            ["mcpp_generated/mwrap_pq_sha1.c"] =
[[
/* Without OpenSSL libpq brings this hash itself. */
#include "c.h"
#if !defined(USE_OPENSSL)
#include "../postgresql-19.0/src/common/sha1.c"
#else
typedef int mwrap_pq_no_sha1;
#endif
]],
            ["mcpp_generated/mwrap_pq_sha2.c"] =
[[
/* Without OpenSSL libpq brings this hash itself. */
#include "c.h"
#if !defined(USE_OPENSSL)
#include "../postgresql-19.0/src/common/sha2.c"
#else
typedef int mwrap_pq_no_sha2;
#endif
]],
            ["mcpp_generated/mwrap_pq_jsonapi.c"] =
[[
/* jsonapi.c as libpq links it: without exit() on out of memory. */
#define JSONAPI_USE_PQEXPBUFFER 1
#include "../postgresql-19.0/src/common/jsonapi.c"
]],
            ["mcpp_generated/mwrap_pq_strlcpy.c"] =
[[
/* src/port/strlcpy.c where the C library has no strlcpy. */
#include "c.h"
#if !HAVE_DECL_STRLCPY
#include "../postgresql-19.0/src/port/strlcpy.c"
#else
typedef int mwrap_pq_no_strlcpy;
#endif
]],
            ["mcpp_generated/mwrap_pq_strlcat.c"] =
[[
/* src/port/strlcat.c where the C library has no strlcat. */
#include "c.h"
#if !HAVE_DECL_STRLCAT
#include "../postgresql-19.0/src/port/strlcat.c"
#else
typedef int mwrap_pq_no_strlcat;
#endif
]],
            ["mcpp_generated/mwrap_pq_timingsafe_bcmp.c"] =
[[
/* src/port/timingsafe_bcmp.c where the C library has no timingsafe_bcmp. */
#include "c.h"
#if !HAVE_DECL_TIMINGSAFE_BCMP
#include "../postgresql-19.0/src/port/timingsafe_bcmp.c"
#else
typedef int mwrap_pq_no_timingsafe_bcmp;
#endif
]],
            ["mcpp_generated/mwrap_pq_explicit_bzero.c"] =
[[
/* src/port/explicit_bzero.c where the C library has no explicit_bzero. */
#include "c.h"
#if !defined(HAVE_EXPLICIT_BZERO)
#include "../postgresql-19.0/src/port/explicit_bzero.c"
#else
typedef int mwrap_pq_no_explicit_bzero;
#endif
]],
            ["mcpp_generated/mwrap_pq_getpeereid.c"] =
[[
/* src/port/getpeereid.c where the C library has no getpeereid. */
#include "c.h"
#if !defined(HAVE_GETPEEREID)
#include "../postgresql-19.0/src/port/getpeereid.c"
#else
typedef int mwrap_pq_no_getpeereid;
#endif
]],
            ["mcpp_generated/mwrap_pq_win32gettimeofday.c"] =
[[
/* src/port/win32gettimeofday.c where MSVC has no gettimeofday. */
#include "c.h"
#if defined(_MSC_VER)
#include "../postgresql-19.0/src/port/win32gettimeofday.c"
#else
typedef int mwrap_pq_no_win32gettimeofday;
#endif
]],
        },
        -- The first directory is the consumer's; the others are the library's own.
        include_dirs         = { "mcpp_generated/public", "mcpp_generated/private", "*/src/include",
                                 "*/src/interfaces/libpq", "*/src/port" },
        private_include_dirs = { "mcpp_generated/private", "*/src/include", "*/src/interfaces/libpq", "*/src/port" },
        sources = {
            "*/src/interfaces/libpq/fe-auth.c",
            "*/src/interfaces/libpq/fe-auth-oauth.c",
            "*/src/interfaces/libpq/fe-auth-scram.c",
            "*/src/interfaces/libpq/fe-cancel.c",
            "*/src/interfaces/libpq/fe-connect.c",
            "*/src/interfaces/libpq/fe-exec.c",
            "*/src/interfaces/libpq/fe-lobj.c",
            "*/src/interfaces/libpq/fe-misc.c",
            "*/src/interfaces/libpq/fe-print.c",
            "*/src/interfaces/libpq/fe-protocol3.c",
            "*/src/interfaces/libpq/fe-secure.c",
            "*/src/interfaces/libpq/fe-trace.c",
            "*/src/interfaces/libpq/legacy-pqsignal.c",
            "*/src/interfaces/libpq/libpq-events.c",
            "*/src/interfaces/libpq/pqexpbuffer.c",
            "*/src/common/base64.c",
            "*/src/common/encnames.c",
            "*/src/common/ip.c",
            "*/src/common/link-canary.c",
            "*/src/common/md5_common.c",
            "*/src/common/pg_prng.c",
            "*/src/common/saslprep.c",
            "*/src/common/scram-common.c",
            "*/src/common/string.c",
            "*/src/common/unicode_norm.c",
            "*/src/common/wchar.c",
            "*/src/port/chklocale.c",
            "*/src/port/inet_net_ntop.c",
            -- Where socket() takes no SOCK_NONBLOCK (macOS, Windows) the connection is set non-blocking by a call.
            "*/src/port/noblock.c",
            "*/src/port/pg_strong_random.c",
            "*/src/port/pgstrcasecmp.c",
            "*/src/port/snprintf.c",
            "*/src/port/strerror.c",
            "mcpp_generated/mwrap_pq_cryptohash.c",
            "mcpp_generated/mwrap_pq_hmac.c",
            "mcpp_generated/mwrap_pq_md5.c",
            "mcpp_generated/mwrap_pq_sha1.c",
            "mcpp_generated/mwrap_pq_sha2.c",
            "mcpp_generated/mwrap_pq_jsonapi.c",
            "mcpp_generated/mwrap_pq_strlcpy.c",
            "mcpp_generated/mwrap_pq_strlcat.c",
            "mcpp_generated/mwrap_pq_timingsafe_bcmp.c",
            "mcpp_generated/mwrap_pq_explicit_bzero.c",
            "mcpp_generated/mwrap_pq_getpeereid.c",
        },
        -- unicode_normalize: src/common's, internal to libpq, renamed because quickjs-ng has a function of that name.
        cflags  = { "-DFRONTEND", "-DSO_MAJOR_VERSION=5", "-Dunicode_normalize=mwrap_pq_unicode_normalize" },
        features = {
            ["openssl"] = {
                sources = {
                    "*/src/interfaces/libpq/fe-secure-common.c",
                    "*/src/interfaces/libpq/fe-secure-openssl.c",
                },
                defines = { "USE_OPENSSL" },
                deps = { ["compat.openssl"] = "~3.5.9" },
            },
        },
        targets = { pq = { kind = "lib" } },
        deps    = {},
        linux = {
            -- libbsd has a getpeereid too: libpq's own copy (the C library has none) keeps its own name.
            cflags  = { "-D_GNU_SOURCE", "-pthread", "-Dgetpeereid=mwrap_pq_getpeereid" },
            ldflags = { "-pthread" },
        },
        windows = {
            include_dirs         = { "*/src/include/port/win32", "*/src/include/port/win32_msvc" },
            private_include_dirs = { "*/src/include/port/win32", "*/src/include/port/win32_msvc" },
            sources = {
                "*/src/interfaces/libpq/pthread-win32.c",
                "*/src/interfaces/libpq/win32.c",
                "*/src/port/dirmod.c",
                "*/src/port/inet_aton.c",
                "*/src/port/open.c",
                "*/src/port/pgsleep.c",
                "*/src/port/system.c",
                "*/src/port/win32common.c",
                "*/src/port/win32error.c",
                "*/src/port/win32gai_strerror.c",
                "*/src/port/win32ntdll.c",
                "*/src/port/win32setlocale.c",
                "*/src/port/win32stat.c",
                "mcpp_generated/mwrap_pq_win32gettimeofday.c",
            },
            cflags = { "-DWIN32", "-D_WINDOWS", "-D_WIN32_WINNT=0x0A00", "-D_CRT_SECURE_NO_WARNINGS",
                       "-D_CRT_NONSTDC_NO_DEPRECATE", "-D_WINSOCK_DEPRECATED_NO_WARNINGS",
                       -- libwebsockets declares and defines a gettimeofday of its own on Windows.
                       "-Dgettimeofday=mwrap_pq_gettimeofday" },
            -- By name: cl.exe's link.exe does not read `-l`.
            runtime = { libraries = { "ws2_32", "secur32", "advapi32", "shell32" } },
        },
        -- cl.exe ignores c_standard.
        target_cfg = {
            ['cfg(compiler = "msvc")'] = { cflags = { "/std:c17" } },
        },
    },
}
