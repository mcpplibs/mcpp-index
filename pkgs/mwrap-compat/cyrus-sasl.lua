-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- Cyrus SASL, the SASL library of CMU: libsasl2 with its mechanisms linked in (no plugin is loaded from the disk), built
-- from the source list of upstream's configure. <config.h> and <sasl/md5global.h>, which that configure and makemd5
-- write, are written here. Linux and macOS (upstream's Windows build is a separate NMake tree, not taken).
--
--   default   ANONYMOUS, CRAM-MD5, DIGEST-MD5 (RC4), EXTERNAL, LOGIN, PLAIN; passwords checked by saslauthd or the
--             application's callbacks.
--   openssl   also SCRAM-SHA-1..512 and OTP, and DIGEST-MD5's DES ciphers, by compat.openssl.
--   sasldb    also the sasldb user database (auxprop) over compat.lmdb.
--
-- Not built: GSSAPI and GS2 (Kerberos), NTLM, SRP, PASSDSS, the sql and ldapdb auxprops, the utilities and daemons.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "cyrus-sasl",
    description = "Cyrus SASL: the SASL library, its mechanisms built in; SCRAM by the openssl feature",
    licenses    = { "BSD-Attribution-HPND-disclaimer" },
    repo        = "https://github.com/cyrusimap/cyrus-sasl",
    type        = "package",

    xpm = {
        linux = {
            ["2.1.28"] = {
                url = {
                    GLOBAL = "https://github.com/cyrusimap/cyrus-sasl/releases/download/cyrus-sasl-2.1.28/cyrus-sasl-2.1.28.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/cyrus-sasl/releases/download/2.1.28/cyrus-sasl-2.1.28.tar.gz",
                },
                sha256 = "7ccfc6abd01ed67c1a0924b353e526f1b766b21f42d4562ee635a8ebfc5bb38c",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx = { ref = "linux" },
    },

    mcpp = {
        language      = "c++23",
        import_std    = false,
        c_standard    = "gnu99",
        license_files = { "*/COPYING" },
        generated_files = {
            ["mcpp_generated/public/sasl/md5global.h"] =
[[
/* GLOBAL.H - RSAREF types and constants */
#ifndef MD5GLOBAL_H
#define MD5GLOBAL_H

#ifndef PROTOTYPES
#define PROTOTYPES 0
#endif

typedef unsigned char *POINTER;

typedef signed char INT1;
typedef short INT2;
typedef int INT4;
typedef long INT8;
typedef unsigned char UINT1;
typedef unsigned short UINT2;
typedef unsigned int UINT4;
typedef unsigned long UINT8;

#if PROTOTYPES
#define PROTO_LIST(list) list
#else
#define PROTO_LIST(list) ()
#endif

#endif /* MD5GLOBAL_H */
]],
            ["mcpp_generated/private/config.h"] =
[[
/* <config.h>, which upstream's configure writes: what it finds on Linux and macOS. It is the library's own: a
 * consumer that has a <config.h> of its own gets that one. */
#if !defined(MWRAP_SASL_BUILD)
#if defined(__has_include_next)
#if __has_include_next(<config.h>)
#include_next <config.h>
#endif
#endif
#else
#ifndef CONFIG_H
#define CONFIG_H

#define PACKAGE "cyrus-sasl"
#define VERSION "2.1.28"
#define STDC_HEADERS 1
#define TIME_WITH_SYS_TIME 1

#define DO_SASL_CHECKAPOP
#define GETXXNAM_R_5ARG 1
#define HAVE_ASPRINTF 1
#define HAVE_AUTHDAEMON
#define PATH_AUTHDAEMON_SOCKET "/dev/null"
#define HAVE_SASLAUTHD
#define PATH_SASLAUTHD_RUNDIR "/var/run/saslauthd"
#define HAVE_DIRENT_H 1
#define HAVE_DLFCN_H 1
#define HAVE_FCNTL_H 1
#define HAVE_GETADDRINFO
#define HAVE_GETDOMAINNAME 1
#define HAVE_GETHOSTNAME 1
#define HAVE_GETNAMEINFO
#define HAVE_GETPWNAM 1
#define HAVE_GETSUBOPT
#define HAVE_GETTIMEOFDAY 1
#define HAVE_INET_ATON 1
#define HAVE_INTTYPES_H 1
#define HAVE_JRAND48 1
#define HAVE_LIMITS_H 1
#define HAVE_MEMCPY 1
#define HAVE_MEMMEM 1
#define HAVE_MKDIR 1
#define HAVE_PATHS_H 1
#define HAVE_SELECT 1
#define HAVE_SNPRINTF
#define HAVE_SOCKET 1
#define HAVE_SOCKLEN_T
#define HAVE_SS_FAMILY
#define HAVE_STDARG_H 1
#define HAVE_STDINT_H 1
#define HAVE_STDLIB_H 1
#define HAVE_STRCHR 1
#define HAVE_STRDUP 1
#define HAVE_STRERROR 1
#define HAVE_STRINGS_H 1
#define HAVE_STRING_H 1
#define HAVE_STRLCAT 1
#define HAVE_STRLCPY 1
#define HAVE_STRSPN 1
#define HAVE_STRSTR 1
#define HAVE_STRTOL 1
#define HAVE_STRUCT_SOCKADDR_STORAGE
#define HAVE_SYSEXITS_H 1
#define HAVE_SYSLOG 1
#define HAVE_SYSLOG_H 1
#define HAVE_SYS_FILE_H 1
#define HAVE_SYS_PARAM_H 1
#define HAVE_SYS_SOCKET_H 1
#define HAVE_SYS_STAT_H 1
#define HAVE_SYS_TIME_H 1
#define HAVE_SYS_TYPES_H 1
#define HAVE_SYS_UIO_H 1
#define HAVE_SYS_WAIT_H 1
#define HAVE_UNISTD_H 1
#define HAVE_VSNPRINTF
#define SIZEOF_LONG 8
#if defined(__linux__)
#define HAVE_CRYPT_H 1
#define HAVE_GETSPNAM 1
#endif

#define SASL_DB_PATH "/etc/sasldb2"
#define SASL_DEV_RANDOM "/dev/urandom"
#define CONFIGDIR "/etc/sasl2:/usr/lib/sasl2"
#define PLUGINDIR "/usr/lib/sasl2"

/* The mechanisms, linked in. DIGEST-MD5 has RC4 of its own; with OpenSSL also the DES ciphers. */
#define STATIC_ANONYMOUS
#define STATIC_CRAMMD5
#define STATIC_DIGESTMD5
#define STATIC_LOGIN
#define STATIC_PLAIN
#define WITH_RC4
#if defined(MWRAP_SASL_OPENSSL)
#define HAVE_OPENSSL
#define HAVE_SHA512
#define WITH_DES
#define WITH_SSL_DES
#define STATIC_OTP
#define STATIC_SCRAM
#endif
#if defined(MWRAP_SASL_SASLDB)
#define STATIC_SASLDB
#define SASL_LMDB
#endif

#define RETSIGTYPE void
#define DEV_RANDOM SASL_DEV_RANDOM
#if defined(__linux__) && !defined(_GNU_SOURCE)
#define _GNU_SOURCE 1
#endif
#define SASL_PATH_ENV_VAR "SASL_PATH"
#define SASL_CONF_PATH_ENV_VAR "SASL_CONF_PATH"

#include <stdlib.h>
#include <sys/types.h>
#include <sys/socket.h>
#include <netdb.h>
#include <netinet/in.h>
#include <sys/param.h>
#include <sys/uio.h>
#include <string.h>
#include <sysexits.h>
#include <sys/time.h>
#include <time.h>

#ifndef AI_NUMERICHOST
#define AI_NUMERICHOST 4
#define NI_NUMERICHOST 2
#define NI_NAMEREQD 4
#define NI_NUMERICSERV 8
#endif
#ifndef HIER_DELIMITER
#define HIER_DELIMITER '/'
#endif

#if defined __GNUC__ && __GNUC__ > 6
#define GCC_FALLTHROUGH __attribute__((fallthrough));
#else
#define GCC_FALLTHROUGH /* fall through */
#endif

#endif /* CONFIG_H */
#endif
]],
            ["mcpp_generated/private/plugin_common.h"] =
[[
#include "../../cyrus-sasl-2.1.28/common/plugin_common.h"
]],
            ["mcpp_generated/private/sasldb.h"] =
[[
#include "../../cyrus-sasl-2.1.28/sasldb/sasldb.h"
]],
            ["mcpp_generated/public/sasl/hmac-md5.h"] =
[[
#include "../../../cyrus-sasl-2.1.28/include/hmac-md5.h"
]],
            ["mcpp_generated/public/sasl/md5.h"] =
[[
#include "../../../cyrus-sasl-2.1.28/include/md5.h"
]],
            ["mcpp_generated/public/sasl/prop.h"] =
[[
#include "../../../cyrus-sasl-2.1.28/include/prop.h"
]],
            ["mcpp_generated/public/prop.h"] =
[[
#include "sasl/prop.h"
]],
            ["mcpp_generated/public/sasl.h"] =
[[
#include "sasl/sasl.h"
]],
            ["mcpp_generated/public/saslplug.h"] =
[[
#include "sasl/saslplug.h"
]],
            ["mcpp_generated/public/saslutil.h"] =
[[
#include "sasl/saslutil.h"
]],
            ["mcpp_generated/public/sasl/sasl.h"] =
[[
#include "../../../cyrus-sasl-2.1.28/include/sasl.h"
]],
            ["mcpp_generated/public/sasl/saslplug.h"] =
[[
#include "../../../cyrus-sasl-2.1.28/include/saslplug.h"
]],
            ["mcpp_generated/public/sasl/saslutil.h"] =
[[
#include "../../../cyrus-sasl-2.1.28/include/saslutil.h"
]],
            ["mcpp_generated/feature/otp.c"] =
[[
#if defined(MWRAP_SASL_OPENSSL)
#include "../../cyrus-sasl-2.1.28/plugins/otp.c"
#else
typedef int mwrap_sasl_otp_off;
#endif
]],
            ["mcpp_generated/feature/scram.c"] =
[[
#if defined(MWRAP_SASL_OPENSSL)
#include "../../cyrus-sasl-2.1.28/plugins/scram.c"
#else
typedef int mwrap_sasl_scram_off;
#endif
]],
            ["mcpp_generated/feature/sasldb.c"] =
[[
#if defined(MWRAP_SASL_SASLDB)
#include "../../cyrus-sasl-2.1.28/plugins/sasldb.c"
#else
typedef int mwrap_sasl_sasldb_off;
#endif
]],
            ["mcpp_generated/feature/allockey.c"] =
[[
#if defined(MWRAP_SASL_SASLDB)
#include "../../cyrus-sasl-2.1.28/sasldb/allockey.c"
#else
typedef int mwrap_sasl_allockey_off;
#endif
]],
            ["mcpp_generated/feature/db_lmdb.c"] =
[[
#if defined(MWRAP_SASL_SASLDB)
#include "../../cyrus-sasl-2.1.28/sasldb/db_lmdb.c"
#else
typedef int mwrap_sasl_db_lmdb_off;
#endif
]],
        },
        -- A consumer sees <sasl/sasl.h> and <sasl.h> (likewise saslutil, saslplug, prop: the forwarders in
        -- mcpp_generated/public). The sources include
        -- their headers bare, so the other two directories are on their path only: public/sasl/md5.h would
        -- otherwise be the <md5.h> of every consumer (libmd's, beside libbsd).
        include_dirs = { "mcpp_generated/public", "mcpp_generated/public/sasl", "mcpp_generated/private" },
        private_include_dirs = { "mcpp_generated/public/sasl", "mcpp_generated/private" },
        sources = {
            "*/lib/auxprop.c",
            "*/lib/canonusr.c",
            "*/lib/checkpw.c",
            "*/lib/client.c",
            "*/lib/common.c",
            "*/lib/config.c",
            "*/lib/dlopen.c",
            "*/lib/external.c",
            "*/lib/md5.c",
            "*/lib/saslutil.c",
            "*/lib/server.c",
            "*/lib/seterror.c",
            "*/common/plugin_common.c",
            "*/plugins/anonymous.c",
            "*/plugins/cram.c",
            "*/plugins/digestmd5.c",
            "*/plugins/login.c",
            "*/plugins/plain.c",
            "mcpp_generated/feature/otp.c",
            "mcpp_generated/feature/scram.c",
            "mcpp_generated/feature/sasldb.c",
            "mcpp_generated/feature/allockey.c",
            "mcpp_generated/feature/db_lmdb.c",
        },
        cflags = {
            "-DMWRAP_SASL_BUILD",
            "-DHAVE_CONFIG_H",
            "-DLIBSASL_EXPORTS=1",
            "-DDigestCalcResponse=mwrap_sasl_DigestCalcResponse",
            "-DSEALING_CLIENT_SERVER=mwrap_sasl_SEALING_CLIENT_SERVER",
            "-DSEALING_SERVER_CLIENT=mwrap_sasl_SEALING_SERVER_CLIENT",
            "-DSIGNING_CLIENT_SERVER=mwrap_sasl_SIGNING_CLIENT_SERVER",
            "-DSIGNING_SERVER_CLIENT=mwrap_sasl_SIGNING_SERVER_CLIENT",
            "-D__sasldb_internal_list=mwrap_sasl_sasldb_internal_list",
            "-D_buf_alloc=mwrap_sasl_buf_alloc",
            "-D_iovec_to_buf=mwrap_sasl_iovec_to_buf",
            "-D_is_sasl_server_active=mwrap_sasl_is_sasl_server_active",
            "-D_plug_buf_alloc=mwrap_sasl_plug_buf_alloc",
            "-D_plug_challenge_prompt=mwrap_sasl_plug_challenge_prompt",
            "-D_plug_decode=mwrap_sasl_plug_decode",
            "-D_plug_decode_free=mwrap_sasl_plug_decode_free",
            "-D_plug_decode_init=mwrap_sasl_plug_decode_init",
            "-D_plug_find_prompt=mwrap_sasl_plug_find_prompt",
            "-D_plug_free_secret=mwrap_sasl_plug_free_secret",
            "-D_plug_free_string=mwrap_sasl_plug_free_string",
            "-D_plug_get_error_message=mwrap_sasl_plug_get_error_message",
            "-D_plug_get_password=mwrap_sasl_plug_get_password",
            "-D_plug_get_realm=mwrap_sasl_plug_get_realm",
            "-D_plug_get_simple=mwrap_sasl_plug_get_simple",
            "-D_plug_iovec_to_buf=mwrap_sasl_plug_iovec_to_buf",
            "-D_plug_ipfromstring=mwrap_sasl_plug_ipfromstring",
            "-D_plug_make_fulluser=mwrap_sasl_plug_make_fulluser",
            "-D_plug_make_prompts=mwrap_sasl_plug_make_prompts",
            "-D_plug_parseuser=mwrap_sasl_plug_parseuser",
            "-D_plug_snprintf_os_info=mwrap_sasl_plug_snprintf_os_info",
            "-D_plug_strdup=mwrap_sasl_plug_strdup",
            "-D_sasldb_alloc_key=mwrap_sasl_sasldb_alloc_key",
            "-D_sasldb_getdata=mwrap_sasl_sasldb_getdata",
            "-D_sasldb_getkeyhandle=mwrap_sasl_sasldb_getkeyhandle",
            "-D_sasldb_getnextkey=mwrap_sasl_sasldb_getnextkey",
            "-D_sasldb_getsecret=mwrap_sasl_sasldb_getsecret",
            "-D_sasldb_listusers=mwrap_sasl_sasldb_listusers",
            "-D_sasldb_parse_key=mwrap_sasl_sasldb_parse_key",
            "-D_sasldb_putdata=mwrap_sasl_sasldb_putdata",
            "-D_sasldb_putsecret=mwrap_sasl_sasldb_putsecret",
            "-D_sasldb_releasekeyhandle=mwrap_sasl_sasldb_releasekeyhandle",
            "-Danonymous_client_plug_init=mwrap_sasl_anonymous_client_plug_init",
            "-Danonymous_server_plug_init=mwrap_sasl_anonymous_server_plug_init",
            "-Davailable_ciphers=mwrap_sasl_available_ciphers",
            "-Dbin2hex=mwrap_sasl_bin2hex",
            "-Dcrammd5_client_plug_init=mwrap_sasl_crammd5_client_plug_init",
            "-Dcrammd5_server_plug_init=mwrap_sasl_crammd5_server_plug_init",
            "-Ddecode_table=mwrap_sasl_decode_table",
            "-Ddigestmd5_client_plug_init=mwrap_sasl_digestmd5_client_plug_init",
            "-Ddigestmd5_server_plug_init=mwrap_sasl_digestmd5_server_plug_init",
            "-Dencode_table=mwrap_sasl_encode_table",
            "-Dexternal_client_plug_init=mwrap_sasl_external_client_plug_init",
            "-Dexternal_server_plug_init=mwrap_sasl_external_server_plug_init",
            "-Dfree_mutex=mwrap_sasl_free_mutex",
            "-Dget_fqhostname=mwrap_sasl_get_fqhostname",
            "-Dgetranddata=mwrap_sasl_getranddata",
            "-Dhex2bin=mwrap_sasl_hex2bin",
            "-Dinternal_canonuser_init=mwrap_sasl_internal_canonuser_init",
            "-Dlogin_client_plug_init=mwrap_sasl_login_client_plug_init",
            "-Dlogin_server_plug_init=mwrap_sasl_login_server_plug_init",
            "-Dotp_client_plug_init=mwrap_sasl_otp_client_plug_init",
            "-Dotp_server_plug_init=mwrap_sasl_otp_server_plug_init",
            "-Dplain_client_plug_init=mwrap_sasl_plain_client_plug_init",
            "-Dplain_server_plug_init=mwrap_sasl_plain_server_plug_init",
            "-Dsasldb_auxprop_plug_init=mwrap_sasl_sasldb_auxprop_plug_init",
            "-Dscram_client_plug_init=mwrap_sasl_scram_client_plug_init",
            "-Dscram_server_plug_init=mwrap_sasl_scram_server_plug_init",
            "-Dsecflag_map=mwrap_sasl_secflag_map",
        },
        features = {
            ["openssl"] = {
                defines = { "MWRAP_SASL_OPENSSL=1" },
                deps = { ["compat.openssl"] = "~3.5.9" },
            },
            ["sasldb"] = {
                defines = { "MWRAP_SASL_SASLDB=1" },
                deps = { ["compat.lmdb"] = "^1.0.2" },
            },
        },
        targets = { sasl2 = { kind = "lib" } },
        linux = {
            cflags  = { "-D_GNU_SOURCE" },
        },
        macosx = {
            cflags  = { "-D_DARWIN_C_SOURCE" },
        },
    },
}
