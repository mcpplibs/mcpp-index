-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- compat.libcoap — libcoap 4.3.5b (BSD-2-Clause; numbered 4.3.5.2 here, because mcpp --strict refuses a version
-- with a letter), CoAP (RFC 7252) client and server, configured as upstream's
-- CMake defaults: client, server, proxy, OSCORE, WebSockets, observe persistence, Q-Block and TCP, without DTLS.
-- The feature `mbedtls` adds DTLS, TLS and the cryptography of OSCORE on compat.mbedtls. The two configuration headers are generated here; the
-- platform is decided by the preprocessor inside them. On Windows, as upstream's Visual Studio configuration has it,
-- the library is not thread safe (libcoap's mutexes are pthread's) and has no Unix sockets.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "libcoap",
    description = "libcoap, the CoAP (RFC 7252) client and server library (static)",
    licenses    = { "BSD-2-Clause" },
    repo        = "https://github.com/obgm/libcoap",
    type        = "package",

    xpm = {
        linux = {
            ["4.3.5.2"] = {
                url    = {
                    GLOBAL = "https://github.com/obgm/libcoap/archive/refs/tags/v4.3.5b.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/libcoap/releases/download/4.3.5.2/libcoap-4.3.5.2.tar.gz",
                },
                sha256 = "383a17d8466cee7c1cb1d4dfbffad2651004850b29eb590e9591c7bedd46741d",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language        = "c++23",
        import_std      = false,
        c_standard      = "c11",
        license_files   = { "*/LICENSE", "*/COPYING" },
        include_dirs    = { "*/include", "mcpp_generated/config" },
        private_include_dirs = { "mcpp_generated/config" },
        generated_files = {
            ["mcpp_generated/config/coap3/coap_defines.h"] = [==[
#ifndef COAP_DEFINES_H_
#define COAP_DEFINES_H_
#define COAP_ASYNC_SUPPORT 1
#define COAP_CLIENT_SUPPORT 1
#define COAP_DISABLE_TCP 0
#define COAP_IPV4_SUPPORT 1
#define COAP_IPV6_SUPPORT 1
#define COAP_MAX_LOGGING_LEVEL 8
#define COAP_OSCORE_SUPPORT 1
#define COAP_PROXY_SUPPORT 1
#define COAP_Q_BLOCK_SUPPORT 1
#define COAP_SERVER_SUPPORT 1
#define COAP_WITH_OBSERVE_PERSIST 1
#define COAP_WS_SUPPORT 1
#if !defined(_WIN32)
#define COAP_AF_UNIX_SUPPORT 1
#define COAP_THREAD_SAFE 1
#endif
#if defined(__linux__)
#define COAP_EPOLL_SUPPORT 1
#endif
#endif
]==],
            ["mcpp_generated/config/coap_config.h"] = [==[
#ifndef COAP_CONFIG_H_
#define COAP_CONFIG_H_

#if !defined(_WIN32) && !defined(_GNU_SOURCE)
#define _GNU_SOURCE
#endif

#include <coap3/coap_defines.h>

#define HAVE_ASSERT_H 1
#define HAVE_ERRNO_H 1
#define HAVE_INTTYPES_H 1
#define HAVE_LIMITS_H 1
#define HAVE_MALLOC 1
#define HAVE_STDIO_H 1
#define HAVE_STRNLEN 1
#define HAVE_SNPRINTF 1
#define HAVE_TIME_H 1
#define HAVE_SYS_TYPES_H 1

#if defined(_WIN32)
#define HAVE_WINSOCK2_H 1
#define HAVE_WS2TCPIP_H 1
#define HAVE_STRUCT_CMSGHDR 1
#else
#define HAVE_ARPA_INET_H 1
#define HAVE_IFADDRS_H 1
#define HAVE_IF_NAMETOINDEX 1
#define HAVE_NETDB_H 1
#define HAVE_NET_IF_H 1
#define HAVE_NETINET_IN_H 1
#define HAVE_PTHREAD_H 1
#define HAVE_PTHREAD_MUTEX_LOCK 1
#define HAVE_RANDOM 1
#define HAVE_STRUCT_CMSGHDR 1
#define HAVE_SYS_IOCTL_H 1
#define HAVE_SYS_SELECT_H 1
#define HAVE_SYS_SOCKET_H 1
#define HAVE_SYS_TIME_H 1
#define HAVE_SYS_UIO_H 1
#define HAVE_SYS_UNISTD_H 1
#define HAVE_UNISTD_H 1
#endif

#if defined(__linux__)
#define HAVE_GETRANDOM 1
#endif

#define PACKAGE_BUGREPORT "libcoap-developers@lists.sourceforge.net"
#define PACKAGE_NAME "libcoap"
#define PACKAGE_STRING "libcoap 4.3.5b"
#define PACKAGE_URL "https://libcoap.net/"
#define PACKAGE_VERSION "4.3.5b"
#define LIBCOAP_PACKAGE_BUILD "4.3.5b"

#if defined(_WIN32)
/* The Microsoft runtime has no strndup, which the Mbed TLS backend calls. */
#include <stdlib.h>
#include <string.h>
static __inline char *mcpp_coap_strndup(const char *text, size_t most) {
    size_t length = strnlen(text, most);
    char *copy = (char *)malloc(length + 1);
    if (copy) {
        memcpy(copy, text, length);
        copy[length] = 0;
    }
    return copy;
}
#define strndup mcpp_coap_strndup
#endif

#endif
]==],
        },
        sources         = {
            "*/src/coap_address.c",
            "*/src/coap_asn1.c",
            "*/src/coap_async.c",
            "*/src/coap_block.c",
            "*/src/coap_cache.c",
            "*/src/coap_debug.c",
            "*/src/coap_dtls.c",
            "*/src/coap_encode.c",
            "*/src/coap_event.c",
            "*/src/coap_hashkey.c",
            "*/src/coap_io.c",
            "*/src/coap_layers.c",
            "*/src/coap_mem.c",
            "*/src/coap_net.c",
            "*/src/coap_netif.c",
            "*/src/coap_notls.c",
            "*/src/coap_option.c",
            "*/src/coap_oscore.c",
            "*/src/coap_pdu.c",
            "*/src/coap_prng.c",
            "*/src/coap_proxy.c",
            "*/src/coap_resource.c",
            "*/src/coap_session.c",
            "*/src/coap_sha1.c",
            "*/src/coap_str.c",
            "*/src/coap_subscribe.c",
            "*/src/coap_tcp.c",
            "*/src/coap_threadsafe.c",
            "*/src/coap_time.c",
            "*/src/coap_uri.c",
            "*/src/coap_ws.c",
            "*/src/oscore/oscore.c",
            "*/src/oscore/oscore_cbor.c",
            "*/src/oscore/oscore_context.c",
            "*/src/oscore/oscore_cose.c",
            "*/src/oscore/oscore_crypto.c",
            -- Empty unless the feature `mbedtls` defines COAP_WITH_LIBMBEDTLS.
            "*/src/coap_mbedtls.c",
        },
        -- Internal globals with names another library could define (the bundled SHA-1 among them) are prefixed.
        cflags          = {
            "-Dasn1_len=coap_x_asn1_len",
            "-Dasn1_tag_c=coap_x_asn1_tag_c",
            "-Dget_asn1_spki=coap_x_get_asn1_spki",
            "-Dget_asn1_tag=coap_x_get_asn1_tag",
            "-Dglobal_lock=coap_x_global_lock",
            "-DSHA1Input=coap_x_SHA1Input",
            "-DSHA1PadMessage=coap_x_SHA1PadMessage",
            "-DSHA1ProcessMessageBlock=coap_x_SHA1ProcessMessageBlock",
            "-DSHA1Reset=coap_x_SHA1Reset",
            "-DSHA1Result=coap_x_SHA1Result",
        },
        features        = {
            -- OpenSSL is not offered: libcoap 4.3.5b calls the ENGINE functions unconditionally, and compat.openssl
            -- is built without engines (OPENSSL_NO_ENGINE).
            ["mbedtls"] = {
                defines = { "COAP_WITH_LIBMBEDTLS=1" },
                deps    = { ["compat.mbedtls"] = "^3.6.8" },
            },
        },
        targets         = { ["coap-3"] = { kind = "lib" } },
        deps            = {},
        linux           = {
            cflags  = { "-D_GNU_SOURCE", "-pthread" },
            ldflags = { "-pthread" },
        },
        macosx          = {
            cflags = { "-D__APPLE_USE_RFC_3542=1" },
        },
        windows         = {
            cflags  = { "-D_CRT_SECURE_NO_WARNINGS" },
            runtime = { libraries = { "ws2_32" } },
        },
        target_cfg      = { ['cfg(compiler = "msvc")'] = { cflags = { "/std:c17" } } },
    },
}
