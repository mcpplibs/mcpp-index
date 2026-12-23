-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- libwebsockets, HTTP/1.1, HTTP/2 and WebSocket clients and servers, built from the source list of upstream's CMake
-- configure with its default options (poll event loop, secure streams, async DNS), as the static library.
-- lws_config.h and lws_config_private.h, which that configure writes, are written here with the platform and TLS
-- switches as preprocessor conditions.
--
--   default   no TLS.
--   openssl   TLS by compat.openssl (and the crypto api, lws_gen*).
--
-- Not built: HTTP/3 (upstream needs GnuTLS or another QUIC-capable TLS for it), the libuv, libevent, libev, glib
-- and uloop event loops, plugins, permessage-deflate (LWS_WITHOUT_EXTENSIONS, upstream's default), and libcap.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "libwebsockets",
    description = "libwebsockets: HTTP/1.1, HTTP/2 and WebSocket clients and servers; TLS by the openssl feature",
    licenses    = { "MIT" },
    repo        = "https://github.com/warmcat/libwebsockets",
    type        = "package",

    xpm = {
        linux = {
            ["5.1.0"] = {
                url = {
                    GLOBAL = "https://github.com/warmcat/libwebsockets/archive/refs/tags/v5.1.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/libwebsockets/releases/download/5.1.0/libwebsockets-5.1.0.tar.gz",
                },
                sha256 = "9acbba00aaa9e6178ae09c6f920d95449b527c1417e81d2cdd4103bc6d64d13f",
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
        license_files = { "*/LICENSE" },
        generated_files = {
            ["mcpp_generated/public/lws_config.h"] =
[[
/* The lws_config.h of libwebsockets 5.1.0's CMake configure with upstream's default options (HTTP/3 off). */
#ifndef MWRAP_LWS_CONFIG_H
#define MWRAP_LWS_CONFIG_H

/* Not on Windows: there _DEBUG also selects the debug CRT's functions, and the program links the release CRT. */
#if !defined(NDEBUG) && !defined(_WIN32)
#ifndef _DEBUG
#define _DEBUG
#endif
#endif

#define LWS_INSTALL_DATADIR "/usr/local/share"
#define LWS_INSTALL_LIBDIR "/usr/local/lib"
#define LWS_PLUGIN_DIR "/usr/local/share/libwebsockets-test-server/plugins"
#define LWS_FONTS_DIR "/usr/local/share/libwebsockets/fonts"
#define LWS_LIBRARY_VERSION_MAJOR 5
#define LWS_LIBRARY_VERSION_MINOR 1
#define LWS_LIBRARY_VERSION_PATCH_ELABORATED 0-unknown
#define LWS_LIBRARY_VERSION_PATCH 0
#define LWS_LIBRARY_VERSION_NUMBER (LWS_LIBRARY_VERSION_MAJOR * 1000000) + \
					(LWS_LIBRARY_VERSION_MINOR * 1000) + \
					LWS_LIBRARY_VERSION_PATCH
#define LWS_LIBRARY_VERSION "5.1.0-unknown"
#define LWS_BUILD_HASH "unknown"
#define LWS_MAX_SMP 1
#define LWS_COMPRESSED_BACKTRACES_SNIP_PRE 2
#define LWS_COMPRESSED_BACKTRACES_SNIP_POST 1
#define LWS_LOGGING_BITFIELD_CLEAR 0
#define LWS_LOGGING_BITFIELD_SET 0
#define LWS_OTA_VARIANT "set-LWS_OTA_VARIANT"

#define LWS_CLIENT_HTTP_PROXYING
#define LWS_HAS_INTPTR_T
#define LWS_HAVE_ATOLL
#define LWS_HAVE_STDINT_H
#define LWS_HAVE_SYS_TYPES_H
#define LWS_LOG_TAG_LIFECYCLE
#define LWS_NO_DAEMONIZE
#define LWS_ROLE_H1
#define LWS_ROLE_H2
#define LWS_ROLE_RAW
#define LWS_ROLE_RAW_FILE
#define LWS_ROLE_WS
#define LWS_SUPPRESS_DEPRECATED_API_WARNINGS
#define LWS_WITH_SYS_ASYNC_DNS
#define LWS_WITH_CONMON
#define LWS_WITH_CUSTOM_HEADERS
#define LWS_WITH_DIR
#define LWS_WITH_DLO
#define LWS_WITH_FILE_OPS
#define LWS_WITH_GENCRYPTO
#define LWS_WITH_GZINFLATE
#define LWS_WITH_HTTP2
#define LWS_WITH_HTTP_BASIC_AUTH
#define LWS_WITH_HTTP_DIGEST_AUTH
#define LWS_WITH_HTTP_UNCOMMON_HEADERS
#define LWS_WITH_IPV4
#define LWS_WITH_IPV6
#define LWS_WITH_CBOR_FLOAT
#define LWS_WITH_JSONRPC
#define LWS_WITH_STUB
#define LWS_WITH_LEJP
#define LWS_WITH_LHP
#define LWS_WITH_LHP_UA_FLASH
#define LWS_WITH_HL
#define LWS_WITH_HL_LANG_C
#define LWS_WITH_HL_LANG_DIFF
#define LWS_WITH_MD
#define LWS_WITH_LWSAC
#define LWS_LOGS_TIMESTAMP
#define LWS_WITH_NETWORK
#define LWS_WITH_CACHE_NSCOOKIEJAR
/* The blob cache and the disk cache under it are built on Unix only, as upstream does. */
#if !defined(_WIN32)
#define LWS_WITH_CACHE_BLOB
#endif
#define LWS_WITH_CLIENT
#define LWS_WITHOUT_EXTENSIONS
#define LWS_WITH_SERVER
#define LWS_WITH_SPAWN
#define LWS_WITH_JPEG
#define LWS_WITH_SVG
#define LWS_WITH_GIF
#define LWS_WITH_POLL
#define LWS_WITH_SECURE_STREAMS
#define LWS_WITH_SYS_SMD
#define LWS_WITH_SYS_INFO
#define LWS_WITH_UPNG
#define LWS_WITH_SYS_STATE
#define LWS_WITHOUT_TESTAPPS
#define LWS_WITH_UDP
#define LWS_WITH_UNIX_SOCK
#define LWS_WITH_WOL

#if defined(_WIN32)
#define LWS_HAVE__STAT32I64
#define LWS_HAVE__ATOI64
#define LWS_HAVE_MALLOC_H
#else
#define LWS_PLAT_UNIX
#define LWS_HAS_GETOPT_LONG
#define LWS_HAVE_CLOCK_GETTIME
#define LWS_HAVE_LOCALTIME_R
#define LWS_HAVE_GMTIME_R
#define LWS_HAVE_CTIME_R
#define LWS_HAVE_GETGRGID_R
#define LWS_HAVE_GETGRNAM_R
#define LWS_HAVE_GETPWUID_R
#define LWS_HAVE_GETPWNAM_R
#define LWS_HAVE_GETPPID
#define LWS_HAVE_SIGACTION
#define LWS_HAVE_PTHREAD_H
#define LWS_HAVE_TIMEGM
#define LWS_HAVE_SUSECONDS_T
#define LWS_HAVE_VFORK
#define LWS_HAVE_NET_ETHERNET_H
#endif

#if defined(__linux__)
#define LWS_HAVE_EXECVPE
#define LWS_HAVE_MALLOC_H
#define LWS_HAVE_MALLOC_TRIM
#define LWS_HAVE_MALLOC_USABLE_SIZE
#define LWS_HAVE_PIPE2
#define LWS_HAVE_ACCEPT4
#define LWS_HAVE_EVENTFD
#define LWS_HAVE_RTA_PREF
#define LWS_HAVE_LINUX_IPV6_H
#define LWS_WITH_NETLINK
#define LWS_WITH_ROUTING
#define LWS_WITH_BINDTODEVICE
#endif

/* The openssl feature of compat.libwebsockets. */
#if defined(MWRAP_LWS_OPENSSL)
#define LWS_OPENSSL_CLIENT_CERTS "../share"
#define LWS_OPENSSL_SUPPORT
#define LWS_WITH_TLS
#define LWS_WITH_TCP_TLS
#define LWS_WITH_TLS_KEYLOG
#define LWS_WITH_TLS_SESSIONS
#define LWS_SSL_CLIENT_USE_OS_CA_CERTS
#define LWS_HAVE_BN_bn2binpad
#define LWS_HAVE_EC_POINT_get_affine_coordinates
#define LWS_HAVE_EC_POINT_is_on_curve
#define LWS_HAVE_EC_KEY_new_by_curve_name
#define LWS_HAVE_ECDSA_SIG_set0
#define LWS_HAVE_EVP_MD_CTX_free
#define LWS_HAVE_EVP_aes_128_wrap
#define LWS_HAVE_EVP_aes_128_cfb8
#define LWS_HAVE_EVP_aes_128_cfb128
#define LWS_HAVE_EVP_aes_192_cfb8
#define LWS_HAVE_EVP_aes_192_cfb128
#define LWS_HAVE_EVP_aes_256_cfb8
#define LWS_HAVE_EVP_aes_256_cfb128
#define LWS_HAVE_EVP_aes_128_ofb
#define LWS_HAVE_EVP_aes_128_xts
#define LWS_HAVE_EVP_aes_128_ctr
#define LWS_HAVE_EVP_aes_128_ecb
#define LWS_HAVE_EVP_PKEY_new_raw_private_key
#define LWS_HAVE_EVP_PKEY_Q_KEYGEN
#define LWS_HAVE_EVP_PKEY_GET_BN_PARAM
#define LWS_HAVE_EVP_PKEY_CTX_set_rsa_oaep_md
#define LWS_HAVE_HMAC_CTX_new
#define LWS_HAVE_OPENSSL_ECDH_H
#define LWS_HAVE_OPENSSL_STACK
#define LWS_HAVE_RSA_SET0_KEY
#define LWS_HAVE_SSL_CTX_get0_certificate
#define LWS_HAVE_SSL_CTX_load_verify_file
#define LWS_HAVE_SSL_CTX_load_verify_dir
#define LWS_HAVE_SSL_CTX_set1_param
#define LWS_HAVE_SSL_CTX_set1_groups_list
#define LWS_HAVE_SSL_CTX_set_ciphersuites
#define LWS_HAVE_SSL_CTX_set_keylog_callback
#define LWS_HAVE_SSL_EXTRA_CHAIN_CERTS
#define LWS_HAVE_SSL_get0_alpn_selected
#define LWS_HAVE_SSL_set_alpn_protos
#define LWS_HAVE_SSL_set_tlsext_host_name
#define LWS_HAVE_SSL_SET_INFO_CALLBACK
#define LWS_HAVE_SSL_SESSION_set_time
#define LWS_HAVE_SSL_SESSION_up_ref
#define LWS_HAVE_SSL_SESSION_set1_ticket_appdata
#define LWS_HAVE_TLS_CLIENT_METHOD
#define LWS_HAVE_TLSV1_2_CLIENT_METHOD
#define LWS_HAVE_X509_get_key_usage
#define LWS_HAVE_X509_VERIFY_PARAM_set1_host
#endif

#endif
]],
            ["mcpp_generated/private/lws_config_private.h"] =
[[
/* The lws_config_private.h of the same configure. */
#ifndef MWRAP_LWS_CONFIG_PRIVATE_H
#define MWRAP_LWS_CONFIG_PRIVATE_H

/* Not on Windows: there _DEBUG also selects the debug CRT's functions, and the program links the release CRT. */
#if !defined(NDEBUG) && !defined(_WIN32)
#ifndef _DEBUG
#define _DEBUG
#endif
#endif

#define LWS_HAVE_GETENV
#define LWS_HAVE_IN6ADDR_H
#define LWS_HAVE_MALLOC
#define LWS_HAVE_MEMORY_H
#define LWS_HAVE_STDINT_H
#define LWS_HAVE_STDLIB_H
#define LWS_HAVE_STRERROR
#define LWS_HAVE_STRING_H
#define LWS_HAVE_SYS_STAT_H
#define LWS_HAVE_SYS_TYPES_H
#define LWS_HAVE_INTTYPES_H

#if !defined(_WIN32)
#define LWS_HAVE_FORK
#define LWS_HAVE_NETINET_IN_H
#define LWS_HAVE_STRINGS_H
#define LWS_HAVE_SYS_RESOURCE_H
#define LWS_HAVE_SYS_SOCKET_H
#define LWS_HAVE_UNISTD_H
#define LWS_HAVE_VFORK
#define LWS_HAVE_GETLOADAVG
#define LWS_HAVE_GETIFADDRS
#define LWS_HAVE_PTHREAD_H
#endif

#if defined(__linux__)
#define LWS_HAVE_SYS_PRCTL_H
#define LWS_HAVE_TCP_USER_TIMEOUT
#define LWS_HAVE_EXECVPE
#define LWS_HAS_PTHREAD_SETNAME_NP
#endif

#if defined(__APPLE__)
#define LWS_HAVE_SYS_SOCKIO_H
#endif

#endif
]],
            ["mcpp_generated/private/gettimeofday.h"] =
[[
/* <gettimeofday.h>, which lib/plat/windows includes: upstream's win32port helper. */
#if defined(_WIN32)
#include "../../libwebsockets-5.1.0/win32port/win32helpers/gettimeofday.h"
#endif
]],
            ["mcpp_generated/sansio/client-connect4.c"] =
[[
#define LWS_SANSIO_CHECK
#include "../../libwebsockets-5.1.0/lib/sansio/client-connect4.c"
]],
            ["mcpp_generated/sansio/close.c"] =
[[
#define LWS_SANSIO_CHECK
#include "../../libwebsockets-5.1.0/lib/sansio/close.c"
]],
            ["mcpp_generated/sansio/dummy-callback.c"] =
[[
#define LWS_SANSIO_CHECK
#include "../../libwebsockets-5.1.0/lib/sansio/dummy-callback.c"
]],
            ["mcpp_generated/sansio/h1_ops-h1.c"] =
[[
#define LWS_SANSIO_CHECK
#include "../../libwebsockets-5.1.0/lib/sansio/h1/ops-h1.c"
]],
            ["mcpp_generated/sansio/h2_hpack.c"] =
[[
#define LWS_SANSIO_CHECK
#include "../../libwebsockets-5.1.0/lib/sansio/h2/hpack.c"
]],
            ["mcpp_generated/sansio/h2_http2.c"] =
[[
#define LWS_SANSIO_CHECK
#include "../../libwebsockets-5.1.0/lib/sansio/h2/http2.c"
]],
            ["mcpp_generated/sansio/h2_ops-h2.c"] =
[[
#define LWS_SANSIO_CHECK
#include "../../libwebsockets-5.1.0/lib/sansio/h2/ops-h2.c"
]],
            ["mcpp_generated/sansio/http_client_altsvc.c"] =
[[
#define LWS_SANSIO_CHECK
#include "../../libwebsockets-5.1.0/lib/sansio/http/client/altsvc.c"
]],
            ["mcpp_generated/sansio/http_client_client-http.c"] =
[[
#define LWS_SANSIO_CHECK
#include "../../libwebsockets-5.1.0/lib/sansio/http/client/client-http.c"
]],
            ["mcpp_generated/sansio/http_cookie.c"] =
[[
#define LWS_SANSIO_CHECK
#include "../../libwebsockets-5.1.0/lib/sansio/http/cookie.c"
]],
            ["mcpp_generated/sansio/http_date.c"] =
[[
#define LWS_SANSIO_CHECK
#include "../../libwebsockets-5.1.0/lib/sansio/http/date.c"
]],
            ["mcpp_generated/sansio/http_header.c"] =
[[
#define LWS_SANSIO_CHECK
#include "../../libwebsockets-5.1.0/lib/sansio/http/header.c"
]],
            ["mcpp_generated/sansio/http_parsers.c"] =
[[
#define LWS_SANSIO_CHECK
#include "../../libwebsockets-5.1.0/lib/sansio/http/parsers.c"
]],
            ["mcpp_generated/sansio/http_server_lws-spa.c"] =
[[
#define LWS_SANSIO_CHECK
#include "../../libwebsockets-5.1.0/lib/sansio/http/server/lws-spa.c"
]],
            ["mcpp_generated/sansio/http_server_server.c"] =
[[
#define LWS_SANSIO_CHECK
#include "../../libwebsockets-5.1.0/lib/sansio/http/server/server.c"
]],
            ["mcpp_generated/sansio/output.c"] =
[[
#define LWS_SANSIO_CHECK
#include "../../libwebsockets-5.1.0/lib/sansio/output.c"
]],
            ["mcpp_generated/sansio/raw-skt_ops-raw-skt.c"] =
[[
#define LWS_SANSIO_CHECK
#include "../../libwebsockets-5.1.0/lib/sansio/raw-skt/ops-raw-skt.c"
]],
            ["mcpp_generated/sansio/state.c"] =
[[
#define LWS_SANSIO_CHECK
#include "../../libwebsockets-5.1.0/lib/sansio/state.c"
]],
            ["mcpp_generated/sansio/vhost.c"] =
[[
#define LWS_SANSIO_CHECK
#include "../../libwebsockets-5.1.0/lib/sansio/vhost.c"
]],
            ["mcpp_generated/sansio/ws_client-parser-ws.c"] =
[[
#define LWS_SANSIO_CHECK
#include "../../libwebsockets-5.1.0/lib/sansio/ws/client-parser-ws.c"
]],
            ["mcpp_generated/sansio/ws_client-ws.c"] =
[[
#define LWS_SANSIO_CHECK
#include "../../libwebsockets-5.1.0/lib/sansio/ws/client-ws.c"
]],
            ["mcpp_generated/sansio/ws_ops-ws.c"] =
[[
#define LWS_SANSIO_CHECK
#include "../../libwebsockets-5.1.0/lib/sansio/ws/ops-ws.c"
]],
            ["mcpp_generated/sansio/ws_server-ws.c"] =
[[
#define LWS_SANSIO_CHECK
#include "../../libwebsockets-5.1.0/lib/sansio/ws/server-ws.c"
]],
            ["mcpp_generated/sansio/wsi-state.c"] =
[[
#define LWS_SANSIO_CHECK
#include "../../libwebsockets-5.1.0/lib/sansio/wsi-state.c"
]],
            ["mcpp_generated/sansio/wsi.c"] =
[[
#define LWS_SANSIO_CHECK
#include "../../libwebsockets-5.1.0/lib/sansio/wsi.c"
]],
        },
        -- A consumer sees <libwebsockets.h> and <lws_config.h>; the directories under lib/ are the library's.
        include_dirs = {
            "mcpp_generated/public",
            "*/include",
            "mcpp_generated/private",
            "*/lib",
            "*/lib/core",
            "*/lib/core-net",
            "*/lib/event-libs",
            "*/lib/event-libs/poll",
            "*/lib/io",
            "*/lib/misc",
            "*/lib/plat/unix",
            "*/lib/plat/windows",
            "*/lib/sansio",
            "*/lib/sansio/h1",
            "*/lib/sansio/h2",
            "*/lib/sansio/http",
            "*/lib/sansio/http/compression",
            "*/lib/sansio/raw-skt",
            "*/lib/sansio/ws",
            "*/lib/secure-streams",
            "*/lib/system",
            "*/lib/system/async-dns",
            "*/lib/system/dnssec-crypto",
            "*/lib/system/sysinfo",
            "*/lib/system/metrics",
            "*/lib/system/smd",
            "*/lib/tls",
            "*/lib/tls/openssl",
        },
        -- lib/sansio through generated units that define LWS_SANSIO_CHECK, as upstream's CMake does per file.
        sources = {
            "*/lib/core-net/address.c",
            "*/lib/core-net/async-ipc.c",
            "*/lib/core-net/async-queue.c",
            "*/lib/core-net/client/client.c",
            "*/lib/core-net/proxy-v2.c",
            "*/lib/core-net/roles.c",
            "*/lib/core-net/sorted-usec-list.c",
            "*/lib/core-net/stub.c",
            "*/lib/core-net/txpacer.c",
            "*/lib/core-net/wol.c",
            "*/lib/core-net/wsi-timeout.c",
            "*/lib/core/adapt.c",
            "*/lib/core/alloc.c",
            "*/lib/core/buflist.c",
            "*/lib/core/context.c",
            "*/lib/core/flow.c",
            "*/lib/core/fragbuf.c",
            "*/lib/core/libwebsockets.c",
            "*/lib/core/logs.c",
            "*/lib/core/lws_dll2.c",
            "*/lib/core/lws_map.c",
            "*/lib/core/region.c",
            "*/lib/core/vfs.c",
            "*/lib/event-libs/poll/poll.c",
            "*/lib/io/adopt.c",
            "*/lib/io/client/conmon.c",
            "*/lib/io/client/connect.c",
            "*/lib/io/client/connect2.c",
            "*/lib/io/client/connect3.c",
            "*/lib/io/client/sort-dns.c",
            "*/lib/io/client/transport.c",
            "*/lib/io/lejp-conf.c",
            "*/lib/io/listen/ops-listen.c",
            "*/lib/io/network.c",
            "*/lib/io/output.c",
            "*/lib/io/peer-stack.c",
            "*/lib/io/pipe/ops-pipe.c",
            "*/lib/io/pollfd.c",
            "*/lib/io/raw-file/ops-raw-file.c",
            "*/lib/io/roles.c",
            "*/lib/io/service.c",
            "*/lib/io/sorted-usec-list.c",
            "*/lib/io/vhost.c",
            "*/lib/misc/base64-decode.c",
            "*/lib/misc/cache-ttl/file.c",
            "*/lib/misc/cache-ttl/heap.c",
            "*/lib/misc/cache-ttl/lws-cache-ttl.c",
            "*/lib/misc/dir-notify/dir-notify.c",
            "*/lib/misc/dir.c",
            "*/lib/misc/dlo/dlo-font-mcufont.c",
            "*/lib/misc/dlo/dlo-gif.c",
            "*/lib/misc/dlo/dlo-hit.c",
            "*/lib/misc/dlo/dlo-jpeg.c",
            "*/lib/misc/dlo/dlo-lhp.c",
            "*/lib/misc/dlo/dlo-png.c",
            "*/lib/misc/dlo/dlo-rect.c",
            "*/lib/misc/dlo/dlo-ss.c",
            "*/lib/misc/dlo/dlo-svg.c",
            "*/lib/misc/dlo/dlo-text.c",
            "*/lib/misc/dlo/dlo.c",
            "*/lib/misc/gif.c",
            "*/lib/misc/hl-c.c",
            "*/lib/misc/hl-diff.c",
            "*/lib/misc/hl-html.c",
            "*/lib/misc/hl.c",
            "*/lib/misc/jpeg.c",
            "*/lib/misc/jrpc/jrpc.c",
            "*/lib/misc/lejp.c",
            "*/lib/misc/lhp-ss.c",
            "*/lib/misc/lhp.c",
            "*/lib/misc/lws-crc32.c",
            "*/lib/misc/lws-ring.c",
            "*/lib/misc/lwsac/cached-file.c",
            "*/lib/misc/lwsac/lwsac.c",
            "*/lib/misc/md-html.c",
            "*/lib/misc/md.c",
            "*/lib/misc/prng.c",
            "*/lib/misc/sha-1.c",
            "*/lib/misc/svg-raster.c",
            "*/lib/misc/svg.c",
            "*/lib/misc/upng-gzip.c",
            "*/lib/misc/upng.c",
            "*/lib/secure-streams/policy-common.c",
            "*/lib/secure-streams/policy-json.c",
            "*/lib/secure-streams/protocols/ss-h1.c",
            "*/lib/secure-streams/protocols/ss-h2.c",
            "*/lib/secure-streams/protocols/ss-raw.c",
            "*/lib/secure-streams/protocols/ss-ws.c",
            "*/lib/secure-streams/secure-streams.c",
            "*/lib/secure-streams/system/captive-portal-detect/captive-portal-detect.c",
            "*/lib/secure-streams/system/fetch-policy/fetch-policy.c",
            "*/lib/system/async-dns/async-dns-direct.c",
            "*/lib/system/async-dns/async-dns-parse.c",
            "*/lib/system/async-dns/async-dns.c",
            "*/lib/system/policy.c",
            "*/lib/system/smd/smd.c",
            "*/lib/system/stdin.c",
            "*/lib/system/sysinfo/sysinfo.c",
            "*/lib/system/system.c",
            "mcpp_generated/sansio/client-connect4.c",
            "mcpp_generated/sansio/close.c",
            "mcpp_generated/sansio/dummy-callback.c",
            "mcpp_generated/sansio/h1_ops-h1.c",
            "mcpp_generated/sansio/h2_hpack.c",
            "mcpp_generated/sansio/h2_http2.c",
            "mcpp_generated/sansio/h2_ops-h2.c",
            "mcpp_generated/sansio/http_client_altsvc.c",
            "mcpp_generated/sansio/http_client_client-http.c",
            "mcpp_generated/sansio/http_cookie.c",
            "mcpp_generated/sansio/http_date.c",
            "mcpp_generated/sansio/http_header.c",
            "mcpp_generated/sansio/http_parsers.c",
            "mcpp_generated/sansio/http_server_lws-spa.c",
            "mcpp_generated/sansio/http_server_server.c",
            "mcpp_generated/sansio/output.c",
            "mcpp_generated/sansio/raw-skt_ops-raw-skt.c",
            "mcpp_generated/sansio/state.c",
            "mcpp_generated/sansio/vhost.c",
            "mcpp_generated/sansio/ws_client-parser-ws.c",
            "mcpp_generated/sansio/ws_client-ws.c",
            "mcpp_generated/sansio/ws_ops-ws.c",
            "mcpp_generated/sansio/ws_server-ws.c",
            "mcpp_generated/sansio/wsi-state.c",
            "mcpp_generated/sansio/wsi.c",
        },
        cflags = {
            "-DLWS_BUILDING_STATIC",
            "-D__dump_fds=mwrap_lws_dump_fds",
            "-D__insert_wsi_socket_into_fds=mwrap_lws_insert_wsi_socket_into_fds",
            "-D__remove_wsi_socket_from_fds=mwrap_lws_remove_wsi_socket_from_fds",
            "-Dalloc_file=mwrap_lws_alloc_file",
            "-Davailable_roles=mwrap_lws_available_roles",
            "-Dchar_to_hex=mwrap_lws_char_to_hex",
            "-Ddelete_from_fd=mwrap_lws_delete_from_fd",
            "-Ddelete_from_fdwsi=mwrap_lws_delete_from_fdwsi",
            "-Ddlo_filesystem_fops_close=mwrap_lws_dlo_filesystem_fops_close",
            "-Ddlo_filesystem_fops_read=mwrap_lws_dlo_filesystem_fops_read",
            "-Ddlo_filesystem_fops_seek_cur=mwrap_lws_dlo_filesystem_fops_seek_cur",
            "-Ddlo_filesystem_fops_write=mwrap_lws_dlo_filesystem_fops_write",
            "-Ddraw_px=mwrap_lws_draw_px",
            "-Devent_loop_ops_poll=mwrap_lws_event_loop_ops_poll",
            "-Devlib_poll=mwrap_lws_evlib_poll",
            "-Dhandshake_0405=mwrap_lws_handshake_0405",
            "-Dinsert_wsi=mwrap_lws_insert_wsi",
            "-Dlhp_uni_emit=mwrap_lws_lhp_uni_emit",
            "-Dlog_cx=mwrap_lws_log_cx",
            "-Dmcuf_file_core_evict_cb=mwrap_lws_mcuf_file_core_evict_cb",
            "-Dmcuf_file_glyphs_evict_cb=mwrap_lws_mcuf_file_glyphs_evict_cb",
            "-Dmethod_names=mwrap_lws_method_names",
            "-Dopenssl_SSL_CTX_private_data_index=mwrap_lws_openssl_SSL_CTX_private_data_index",
            "-Dopenssl_websocket_private_data_index=mwrap_lws_openssl_websocket_private_data_index",
            "-Dpol_smd=mwrap_lws_pol_smd",
            "-Dprotocol_lws_dir_notify=mwrap_lws_protocol_lws_dir_notify",
            "-Dprotocol_secstream_h1=mwrap_lws_protocol_secstream_h1",
            "-Dprotocol_secstream_h2=mwrap_lws_protocol_secstream_h2",
            "-Dprotocol_secstream_raw=mwrap_lws_protocol_secstream_raw",
            "-Dprotocol_secstream_ws=mwrap_lws_protocol_secstream_ws",
            "-Drole_ops_h1=mwrap_lws_role_ops_h1",
            "-Drole_ops_h2=mwrap_lws_role_ops_h2",
            "-Drole_ops_listen=mwrap_lws_role_ops_listen",
            "-Drole_ops_netlink=mwrap_lws_role_ops_netlink",
            "-Drole_ops_pipe=mwrap_lws_role_ops_pipe",
            "-Drole_ops_raw_file=mwrap_lws_role_ops_raw_file",
            "-Drole_ops_raw_skt=mwrap_lws_role_ops_raw_skt",
            "-Drole_ops_ws=mwrap_lws_role_ops_ws",
            "-Drops_handle_POLLOUT_h2=mwrap_lws_rops_handle_POLLOUT_h2",
            "-Drops_handle_POLLOUT_listen=mwrap_lws_rops_handle_POLLOUT_listen",
            "-Drops_handle_POLLOUT_ws=mwrap_lws_rops_handle_POLLOUT_ws",
            "-Drops_pt_init_destroy_h1=mwrap_lws_rops_pt_init_destroy_h1",
            "-Drops_pt_init_destroy_h2=mwrap_lws_rops_pt_init_destroy_h2",
            "-Drops_pt_init_destroy_netlink=mwrap_lws_rops_pt_init_destroy_netlink",
            "-Dsanity_assert_no_sockfd_traces=mwrap_lws_sanity_assert_no_sockfd_traces",
            "-Dsanity_assert_no_wsi_traces=mwrap_lws_sanity_assert_no_wsi_traces",
            "-Dsecstream_connect_munge_h2=mwrap_lws_secstream_connect_munge_h2",
            "-Dsecstream_h1=mwrap_lws_secstream_h1",
            "-Dsecstream_raw=mwrap_lws_secstream_raw",
            "-Dsha1_loop=mwrap_lws_sha1_loop",
            "-Dsha1_pad=mwrap_lws_sha1_pad",
            "-Dsha1_result=mwrap_lws_sha1_result",
            "-Dss_pcol_h1=mwrap_lws_ss_pcol_h1",
            "-Dss_pcol_h2=mwrap_lws_ss_pcol_h2",
            "-Dss_pcol_raw=mwrap_lws_ss_pcol_raw",
            "-Dss_pcol_ws=mwrap_lws_ss_pcol_ws",
            "-Dss_state_txn_validity=mwrap_lws_ss_state_txn_validity",
            "-Dsul_cb_expire=mwrap_lws_sul_cb_expire",
            "-Dsul_cb_write=mwrap_lws_sul_cb_write",
            "-Dsvg_ac_use=mwrap_lws_svg_ac_use",
            "-Dsvg_scratch=mwrap_lws_svg_scratch",
            "-Dsvg_scratch_ref=mwrap_lws_svg_scratch_ref",
            "-Dsvg_scratch_unref=mwrap_lws_svg_scratch_unref",
            "-Dtls_ops_openssl=mwrap_lws_tls_ops_openssl",
            "-Duser_callback_handle_rxflow=mwrap_lws_user_callback_handle_rxflow",
            "-Dutf8_bytes=mwrap_lws_utf8_bytes",
            "-Dwinograd=mwrap_lws_winograd",
        },
        features = {
            ["openssl"] = {
                sources = {
                    "*/lib/tls/chacha.c",
                    "*/lib/tls/lws-genchacha.c",
                    "*/lib/tls/lws-gencrypto-common.c",
                    "*/lib/tls/lws-genec-common.c",
                    "*/lib/tls/openssl/lws-genaes.c",
                    "*/lib/tls/openssl/lws-gencrypto.c",
                    "*/lib/tls/openssl/lws-genec.c",
                    "*/lib/tls/openssl/lws-genhash.c",
                    "*/lib/tls/openssl/lws-genrsa.c",
                    "*/lib/tls/openssl/openssl-client.c",
                    "*/lib/tls/openssl/openssl-server.c",
                    "*/lib/tls/openssl/openssl-session.c",
                    "*/lib/tls/openssl/openssl-ssl.c",
                    "*/lib/tls/openssl/openssl-tls.c",
                    "*/lib/tls/openssl/openssl-x509.c",
                    "*/lib/tls/poly1305.c",
                    "*/lib/tls/tls-cert-watch.c",
                    "*/lib/tls/tls-client.c",
                    "*/lib/tls/tls-network.c",
                    "*/lib/tls/tls-server.c",
                    "*/lib/tls/tls-sessions.c",
                    "*/lib/tls/tls.c",
                },
                defines = { "MWRAP_LWS_OPENSSL=1" },
                deps = { ["compat.openssl"] = "~3.5.9" },
            },
        },
        targets = { websockets = { kind = "lib" } },
        deps    = {},
        linux = {
            sources = {
                "*/lib/plat/unix/unix-caps.c",
                "*/lib/plat/unix/unix-fds.c",
                "*/lib/plat/unix/unix-file.c",
                "*/lib/plat/unix/unix-init.c",
                "*/lib/plat/unix/unix-misc.c",
                "*/lib/plat/unix/unix-pipe.c",
                "*/lib/plat/unix/unix-resolv.c",
                "*/lib/plat/unix/unix-service.c",
                "*/lib/plat/unix/unix-sockets.c",
                "*/lib/plat/unix/unix-spawn-tree.c",
                "*/lib/plat/unix/unix-spawn.c",
                "*/lib/plat/unix/unix-sysinfo.c",
                "*/lib/io/netlink/ops-netlink.c",
                "*/lib/io/route.c",
                "*/lib/misc/diskcache.c",
                "*/lib/misc/cache-ttl/blob.c",
            },
            cflags  = { "-pthread" },
            ldflags = { "-pthread", "-lm", "-ldl" },
        },
        macosx = {
            sources = {
                "*/lib/plat/unix/unix-caps.c",
                "*/lib/plat/unix/unix-fds.c",
                "*/lib/plat/unix/unix-file.c",
                "*/lib/plat/unix/unix-init.c",
                "*/lib/plat/unix/unix-misc.c",
                "*/lib/plat/unix/unix-pipe.c",
                "*/lib/plat/unix/unix-resolv.c",
                "*/lib/plat/unix/unix-service.c",
                "*/lib/plat/unix/unix-sockets.c",
                "*/lib/plat/unix/unix-spawn-tree.c",
                "*/lib/plat/unix/unix-spawn.c",
                "*/lib/plat/unix/unix-sysinfo.c",
                "*/lib/plat/unix/apple/apple-resolv.c",
                "*/lib/misc/diskcache.c",
                "*/lib/misc/cache-ttl/blob.c",
            },
            ldflags = { "-framework", "CoreFoundation", "-framework", "SystemConfiguration" },
        },
        windows = {
            sources = {
                "*/lib/plat/windows/windows-fds.c",
                "*/lib/plat/windows/windows-file.c",
                "*/lib/plat/windows/windows-init.c",
                "*/lib/plat/windows/windows-misc.c",
                "*/lib/plat/windows/windows-pipe.c",
                "*/lib/plat/windows/windows-plugins.c",
                "*/lib/plat/windows/windows-service.c",
                "*/lib/plat/windows/windows-sockets.c",
                "*/lib/plat/windows/windows-resolv.c",
                "*/lib/plat/windows/windows-sysinfo.c",
                "*/lib/plat/windows/windows-spawn.c",
                "*/win32port/win32helpers/gettimeofday.c",
            },
            cflags = { "-D_CRT_SECURE_NO_DEPRECATE", "-D_CRT_NONSTDC_NO_DEPRECATE" },
            -- By name: cl.exe's link.exe does not read `-l`.
            runtime = { libraries = { "ws2_32", "userenv", "psapi", "iphlpapi", "crypt32", "advapi32" } },
        },
        target_cfg = {
            ['cfg(compiler = "msvc")'] = { cflags = { "/std:c17", "/Zc:preprocessor" } },
        },
    },
}
