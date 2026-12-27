-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- NNG, "nanomsg next generation": the scalability protocols (pair, pub/sub, request/reply, push/pull, survey, bus) over
-- inproc, IPC, TCP, UDP and WebSocket, and its HTTP client and server. Built as upstream's CMakeLists builds the static
-- library with its default options: the same source lists, and as definitions what CMake finds on each platform.
--
--   default         no TLS (upstream's NNG_ENABLE_TLS=OFF): tls_stubs.c, so the nng_tls_* functions answer NNG_ENOTSUP.
--   openssl         upstream's NNG_TLS_ENGINE=openssl over compat.openssl: tls+tcp, wss, dtls and https.
--
-- <nng/nng.h> and <nng/http.h> are first read through a wrapper that defines NNG_STATIC_LIB: without it Windows
-- declares dllimport. <nng/args.h> defines a function in the header: one unit of a program includes it.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "nng",
    description = "NNG: scalability protocols (pub/sub, req/rep, ...), HTTP and WebSocket; TLS by the openssl feature",
    licenses    = { "MIT" },
    repo        = "https://github.com/nanomsg/nng",
    type        = "package",

    xpm = {
        linux = {
            ["2.1.0"] = {
                url = {
                    GLOBAL = "https://github.com/nanomsg/nng/archive/refs/tags/v2.1.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/nng/releases/download/2.1.0/nng-2.1.0.tar.gz",
                },
                sha256 = "e2fdcdf126b530e331b4727812b710629cdb5d90d230ce8f080e2eb520299d8d",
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
        license_files = { "*/LICENSE.txt" },
        generated_files = {
            ["mcpp_generated/public/nng/nng.h"] =
[[
/* <nng/nng.h> of compat.nng: the static library's declarations. */
#ifndef NNG_STATIC_LIB
#define NNG_STATIC_LIB 1
#endif
#include "../../../nng-2.1.0/include/nng/nng.h"
]],
            ["mcpp_generated/public/nng/http.h"] =
[[
/* <nng/http.h> of compat.nng: the static library's declarations. */
#ifndef NNG_STATIC_LIB
#define NNG_STATIC_LIB 1
#endif
#include "../../../nng-2.1.0/include/nng/http.h"
]],
            ["mcpp_generated/mwrap_nng_tls_stubs.c"] =
[[
/* Without the openssl feature, the TLS functions of the public interface are upstream's stubs. */
#if !defined(NNG_SUPP_TLS)
#include "../nng-2.1.0/src/supplemental/tls/tls_stubs.c"
#else
typedef int mwrap_nng_no_tls_stubs;
#endif
]],
            ["mcpp_generated/mwrap_nng_posix_debug.c"] =
[[
/* posix_debug.c with NNG_HAVE_GNU_STRERROR_R where the C library has the GNU strerror_r, which CMake finds by
   compiling; empty on Windows. */
#if !defined(_WIN32)
#if defined(__linux__)
#include <features.h>
#if defined(__GLIBC__)
#define NNG_HAVE_GNU_STRERROR_R 1
#endif
#endif
#include "../nng-2.1.0/src/platform/posix/posix_debug.c"
#else
typedef int mwrap_nng_no_posix_debug;
#endif
]],
        },
        include_dirs         = { "mcpp_generated/public", "*/include", "*/src" },
        private_include_dirs = { "*/src" },
        sources = {
            "*/src/nng.c",
            "*/src/nng_legacy.c",
            "*/src/core/aio.c",
            "*/src/core/alloc.c",
            "*/src/core/device.c",
            "*/src/core/dialer.c",
            "*/src/core/file.c",
            "*/src/core/idhash.c",
            "*/src/core/init.c",
            "*/src/core/list.c",
            "*/src/core/listener.c",
            "*/src/core/lmq.c",
            "*/src/core/log.c",
            "*/src/core/message.c",
            "*/src/core/msgqueue.c",
            "*/src/core/options.c",
            "*/src/core/panic.c",
            "*/src/core/pipe.c",
            "*/src/core/pollable.c",
            "*/src/core/reap.c",
            "*/src/core/refcnt.c",
            "*/src/core/sockaddr.c",
            "*/src/core/sockfd.c",
            "*/src/core/socket.c",
            "*/src/core/stats.c",
            "*/src/core/stream.c",
            "*/src/core/strs.c",
            "*/src/core/taskq.c",
            "*/src/core/tcp.c",
            "*/src/core/thread.c",
            "*/src/core/url.c",
            "*/src/sp/protocol.c",
            "*/src/sp/transport.c",
            "*/src/sp/protocol/bus0/bus.c",
            "*/src/sp/protocol/pair0/pair.c",
            "*/src/sp/protocol/pair1/pair.c",
            "*/src/sp/protocol/pair1/pair1_poly.c",
            "*/src/sp/protocol/pipeline0/pull.c",
            "*/src/sp/protocol/pipeline0/push.c",
            "*/src/sp/protocol/pubsub0/pub.c",
            "*/src/sp/protocol/pubsub0/sub.c",
            "*/src/sp/protocol/pubsub0/xsub.c",
            "*/src/sp/protocol/reqrep0/rep.c",
            "*/src/sp/protocol/reqrep0/req.c",
            "*/src/sp/protocol/reqrep0/xrep.c",
            "*/src/sp/protocol/reqrep0/xreq.c",
            "*/src/sp/protocol/survey0/respond.c",
            "*/src/sp/protocol/survey0/survey.c",
            "*/src/sp/protocol/survey0/xrespond.c",
            "*/src/sp/protocol/survey0/xsurvey.c",
            "*/src/sp/transport/inproc/inproc.c",
            "*/src/sp/transport/ipc/ipc.c",
            "*/src/sp/transport/socket/sockfd.c",
            "*/src/sp/transport/tcp/tcp.c",
            "*/src/sp/transport/udp/udp.c",
            "*/src/sp/transport/ws/websocket.c",
            "*/src/supplemental/http/http_chunk.c",
            "*/src/supplemental/http/http_client.c",
            "*/src/supplemental/http/http_conn.c",
            "*/src/supplemental/http/http_msg.c",
            "*/src/supplemental/http/http_public.c",
            "*/src/supplemental/http/http_schemes.c",
            "*/src/supplemental/http/http_server.c",
            "*/src/supplemental/websocket/base64.c",
            "*/src/supplemental/websocket/sha1.c",
            "*/src/supplemental/websocket/websocket.c",
            "mcpp_generated/mwrap_nng_tls_stubs.c",
        },
        cflags = {
            "-DNNG_PRIVATE", "-DNNG_STATIC_LIB", "-DNNG_LITTLE_ENDIAN=1",
            "-DNNG_ENABLE_STATS", "-DNNG_ENABLE_IPV6",
            "-DNNG_RESOLV_CONCURRENCY=4", "-DNNG_MAX_TASKQ_THREADS=16", "-DNNG_MAX_EXPIRE_THREADS=8",
            "-DNNG_MAX_POLLER_THREADS=8", "-DNNG_RECVMAXSZ_DEFAULT=1073741824",
            "-DNNG_HAVE_BUS0", "-DNNG_HAVE_PAIR0", "-DNNG_HAVE_PAIR1", "-DNNG_HAVE_PUSH0", "-DNNG_HAVE_PULL0",
            "-DNNG_HAVE_PUB0", "-DNNG_HAVE_SUB0", "-DNNG_HAVE_REQ0", "-DNNG_HAVE_REP0", "-DNNG_HAVE_SURVEYOR0",
            "-DNNG_HAVE_RESPONDENT0",
            "-DNNG_TRANSPORT_INPROC", "-DNNG_TRANSPORT_IPC", "-DNNG_TRANSPORT_TCP", "-DNNG_TRANSPORT_WS",
            "-DNNG_TRANSPORT_FDC", "-DNNG_TRANSPORT_UDP", "-DNNG_SUPP_HTTP",
        },
        features = {
            ["openssl"] = {
                sources = {
                    "*/src/supplemental/tls/tls_common.c",
                    "*/src/supplemental/tls/tls_dialer.c",
                    "*/src/supplemental/tls/tls_listener.c",
                    "*/src/supplemental/tls/tls_stream.c",
                    "*/src/supplemental/tls/openssl/openssl.c",
                    "*/src/sp/transport/tls/tls.c",
                    "*/src/sp/transport/dtls/dtls.c",
                },
                defines = {
                    "NNG_SUPP_TLS", "NNG_SUPP_TLS_PSK", "NNG_TLS_ENGINE_OPENSSL", "NNG_TRANSPORT_TLS",
                    "NNG_TRANSPORT_WSS", "NNG_TRANSPORT_DTLS",
                },
                deps = { ["compat.openssl"] = "~3.5.9" },
            },
        },
        targets = { nng = { kind = "lib" } },
        deps    = {},
        linux = {
            sources = {
                "*/src/platform/posix/posix_alloc.c",
                "*/src/platform/posix/posix_atomic.c",
                "*/src/platform/posix/posix_clock.c",
                "mcpp_generated/mwrap_nng_posix_debug.c",
                "*/src/platform/posix/posix_file.c",
                "*/src/platform/posix/posix_ipcconn.c",
                "*/src/platform/posix/posix_ipcdial.c",
                "*/src/platform/posix/posix_ipclisten.c",
                "*/src/platform/posix/posix_peerid.c",
                "*/src/platform/posix/posix_pipe.c",
                "*/src/platform/posix/posix_pollq_epoll.c",
                "*/src/platform/posix/posix_rand_getrandom.c",
                "*/src/platform/posix/posix_resolv_gai.c",
                "*/src/platform/posix/posix_sockaddr.c",
                "*/src/platform/posix/posix_socketpair.c",
                "*/src/platform/posix/posix_sockfd.c",
                "*/src/platform/posix/posix_tcpconn.c",
                "*/src/platform/posix/posix_tcpdial.c",
                "*/src/platform/posix/posix_tcplisten.c",
                "*/src/platform/posix/posix_thread.c",
                "*/src/platform/posix/posix_udp.c",
            },
            cflags = {
                "-DNNG_PLATFORM_POSIX", "-DNNG_PLATFORM_LINUX", "-DNNG_USE_EVENTFD", "-DNNG_HAVE_ABSTRACT_SOCKETS",
                "-D_GNU_SOURCE", "-D_REENTRANT", "-D_THREAD_SAFE", "-D_POSIX_PTHREAD_SEMANTICS",
                "-DNNG_HAVE_STRNLEN", "-DNNG_HAVE_STRCASECMP", "-DNNG_HAVE_STRNCASECMP", "-DNNG_HAVE_LOCALTIME_R",
                "-DNNG_HAVE_SYSLOG", "-DNNG_HAVE_LOCKF", "-DNNG_HAVE_FLOCK", "-DNNG_HAVE_GETRANDOM",
                "-DNNG_HAVE_RECVMSG", "-DNNG_HAVE_SENDMSG", "-DNNG_HAVE_CLOCK_GETTIME",
                "-DNNG_HAVE_PTHREAD_SETNAME_NP", "-DNNG_HAVE_UNIX_SOCKETS", "-DNNG_HAVE_EPOLL",
                "-DNNG_HAVE_EPOLL_CREATE1", "-DNNG_HAVE_SOPEERCRED", "-DNNG_HAVE_STDATOMIC", "-DNNG_HAVE_SOCKETPAIR",
                "-DNNG_HAVE_INET6", "-DNNG_HAVE_TIMESPEC_GET", "-DNNG_POLLQ_EPOLL", "-pthread",
            },
            ldflags = { "-pthread" },
        },
        macosx = {
            sources = {
                "*/src/platform/posix/posix_alloc.c",
                "*/src/platform/posix/posix_atomic.c",
                "*/src/platform/posix/posix_clock.c",
                "mcpp_generated/mwrap_nng_posix_debug.c",
                "*/src/platform/posix/posix_file.c",
                "*/src/platform/posix/posix_ipcconn.c",
                "*/src/platform/posix/posix_ipcdial.c",
                "*/src/platform/posix/posix_ipclisten.c",
                "*/src/platform/posix/posix_peerid.c",
                "*/src/platform/posix/posix_pipe.c",
                "*/src/platform/posix/posix_pollq_kqueue.c",
                "*/src/platform/posix/posix_rand_arc4random.c",
                "*/src/platform/posix/posix_resolv_gai.c",
                "*/src/platform/posix/posix_sockaddr.c",
                "*/src/platform/posix/posix_socketpair.c",
                "*/src/platform/posix/posix_sockfd.c",
                "*/src/platform/posix/posix_tcpconn.c",
                "*/src/platform/posix/posix_tcpdial.c",
                "*/src/platform/posix/posix_tcplisten.c",
                "*/src/platform/posix/posix_thread.c",
                "*/src/platform/posix/posix_udp.c",
            },
            cflags = {
                "-DNNG_PLATFORM_POSIX", "-DNNG_PLATFORM_DARWIN",
                "-D_GNU_SOURCE", "-D_REENTRANT", "-D_THREAD_SAFE", "-D_POSIX_PTHREAD_SEMANTICS",
                "-DNNG_HAVE_STRNLEN", "-DNNG_HAVE_STRCASECMP", "-DNNG_HAVE_STRNCASECMP", "-DNNG_HAVE_STRLCPY",
                "-DNNG_HAVE_LOCALTIME_R", "-DNNG_HAVE_SYSLOG", "-DNNG_HAVE_LOCKF", "-DNNG_HAVE_FLOCK",
                "-DNNG_HAVE_ARC4RANDOM", "-DNNG_HAVE_RECVMSG", "-DNNG_HAVE_SENDMSG", "-DNNG_HAVE_CLOCK_GETTIME",
                "-DNNG_HAVE_PTHREAD_SETNAME_NP", "-DNNG_HAVE_UNIX_SOCKETS", "-DNNG_HAVE_KQUEUE",
                "-DNNG_HAVE_GETPEEREID", "-DNNG_HAVE_LOCALPEERCRED", "-DNNG_HAVE_LOCALPEERPID",
                "-DNNG_HAVE_STDATOMIC", "-DNNG_HAVE_SOCKETPAIR", "-DNNG_HAVE_INET6", "-DNNG_HAVE_TIMESPEC_GET",
                "-DNNG_POLLQ_KQUEUE",
            },
        },
        windows = {
            sources = {
                "*/src/platform/windows/win_clock.c",
                "*/src/platform/windows/win_debug.c",
                "*/src/platform/windows/win_file.c",
                "*/src/platform/windows/win_io.c",
                "*/src/platform/windows/win_ipcconn.c",
                "*/src/platform/windows/win_ipcdial.c",
                "*/src/platform/windows/win_ipclisten.c",
                "*/src/platform/windows/win_pipe.c",
                "*/src/platform/windows/win_rand.c",
                "*/src/platform/windows/win_resolv.c",
                "*/src/platform/windows/win_sockaddr.c",
                "*/src/platform/windows/win_socketpair.c",
                "*/src/platform/windows/win_tcp.c",
                "*/src/platform/windows/win_tcpconn.c",
                "*/src/platform/windows/win_tcpdial.c",
                "*/src/platform/windows/win_tcplisten.c",
                "*/src/platform/windows/win_thread.c",
                "*/src/platform/windows/win_udp.c",
                "*/src/platform/windows/win_unix.c",
            },
            cflags = {
                "-DNNG_PLATFORM_WINDOWS", "-D_CRT_SECURE_NO_WARNINGS", "-D_CRT_RAND_S", "-D_WIN32_WINNT=0x0600",
                "-DNNG_HAVE_UNIX_SOCKETS", "-DNNG_HAVE_STRNLEN", "-DNNG_HAVE_TIMESPEC_GET",
            },
            -- By name: cl.exe's link.exe does not read `-l`.
            runtime = { libraries = { "ws2_32", "mswsock", "advapi32" } },
        },
        -- cl.exe ignores c_standard.
        target_cfg = {
            ['cfg(compiler = "msvc")'] = { cflags = { "/std:c17" } },
        },
    },
}
