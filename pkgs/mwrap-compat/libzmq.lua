-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- libzmq (ZeroMQ) 4.3.5, built from the source list of upstream's CMakeLists.txt as the static library, with that
-- file's defaults: the stable API (no draft API, so no WebSocket transport), no CURVE, no PGM, NORM, VMCI or TIPC.
-- platform.hpp, which CMake writes, is written here for Linux, macOS and Windows. Windows polls with the bundled
-- wepoll as upstream does; its epoll_* symbols are renamed, because other packages bundle wepoll too.
--
--   default     NULL and PLAIN security.
--   libsodium   CURVE security (curve://) by compat.libsodium.
--
-- Consumers see <zmq.h> and <zmq_utils.h>.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "libzmq",
    description = "libzmq (ZeroMQ): messaging sockets (static); CURVE by the libsodium feature",
    licenses    = { "MPL-2.0" },
    repo        = "https://github.com/zeromq/libzmq",
    type        = "package",

    xpm = {
        linux = {
            ["4.3.5"] = {
                url = {
                    GLOBAL = "https://github.com/zeromq/libzmq/releases/download/v4.3.5/zeromq-4.3.5.tar.gz",
                    CN = "https://gitcode.com/mcpp-res-1/libzmq/releases/download/4.3.5/libzmq-4.3.5.tar.gz",
                },
                sha256 = "6653ef5910f17954861fe72332e68b03ca6e4d9c7160eb3a8de5a5a913bfab43",
                -- 1: added CN mirror (gitcode mcpp-res-1); payload byte-identical, sha256 unchanged.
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
        license_files = { "*/LICENSE", "*/external/wepoll/license.txt" },
        generated_files = {
            ["mcpp_generated/private/platform.hpp"] =
[[
/* platform.hpp of libzmq 4.3.5, written from builds/cmake/platform.hpp.in with what upstream's CMakeLists.txt finds on
   each platform. The CURVE settings are the libsodium feature's definitions. */
#ifndef MWRAP_ZMQ_PLATFORM_HPP
#define MWRAP_ZMQ_PLATFORM_HPP

#include <stddef.h>
#ifdef __cplusplus
/* src/polling_util.hpp takes std::nothrow from a header that libc++ in C++23 does not include for it. */
#include <new>
#endif

#define ZMQ_USE_CV_IMPL_STL11 1
#define ZMQ_CACHELINE_SIZE 64
#define ZMQ_HAVE_NOEXCEPT 1
#define HAVE_STRNLEN 1
#define ZMQ_HAVE_IPC 1
#define ZMQ_HAVE_STRUCT_SOCKADDR_UN 1
#define HAVE_IF_NAMETOINDEX 1

#if defined(_WIN32)

#define ZMQ_HAVE_WINDOWS 1
#define ZMQ_IOTHREAD_POLLER_USE_EPOLL 1
#define ZMQ_POLL_BASED_ON_POLL 1

#else

#define ZMQ_POLL_BASED_ON_POLL 1
#define ZMQ_HAVE_PPOLL 1
#define HAVE_FORK 1
#define HAVE_CLOCK_GETTIME 1
#define HAVE_MKDTEMP 1
#define HAVE_POSIX_MEMALIGN 1
#define ZMQ_HAVE_UIO 1
#define ZMQ_HAVE_IFADDRS 1
#define ZMQ_HAVE_O_CLOEXEC 1
#define ZMQ_HAVE_SO_KEEPALIVE 1
#define ZMQ_HAVE_TCP_KEEPCNT 1
#define ZMQ_HAVE_TCP_KEEPINTVL 1

#if defined(__linux__)
#include <features.h>
#define ZMQ_IOTHREAD_POLLER_USE_EPOLL 1
#define ZMQ_IOTHREAD_POLLER_USE_EPOLL_CLOEXEC 1
#define ZMQ_HAVE_EVENTFD 1
#define ZMQ_HAVE_EVENTFD_CLOEXEC 1
#define ZMQ_HAVE_SO_BINDTODEVICE 1
#define ZMQ_HAVE_SO_PEERCRED 1
#define ZMQ_HAVE_BUSY_POLL 1
#define ZMQ_HAVE_SOCK_CLOEXEC 1
#define ZMQ_HAVE_SO_PRIORITY 1
#define ZMQ_HAVE_TCP_KEEPIDLE 1
#define ZMQ_HAVE_PTHREAD_SETNAME_2 1
#define ZMQ_HAVE_PTHREAD_SET_AFFINITY 1
#define HAVE_ACCEPT4 1
/* glibc has strlcpy from 2.38 (musl always): without this libzmq defines its own, which would clash. */
#if !defined(__GLIBC__) || __GLIBC_PREREQ(2, 38)
#define ZMQ_HAVE_STRLCPY 1
#endif
#elif defined(__APPLE__)
/* src/stream_engine_base.cpp names LOCAL_PEERCRED without the header that has it. */
#include <sys/un.h>
#define ZMQ_IOTHREAD_POLLER_USE_KQUEUE 1
#define ZMQ_HAVE_LOCAL_PEERCRED 1
#define ZMQ_HAVE_TCP_KEEPALIVE 1
#define ZMQ_HAVE_PTHREAD_SETNAME_1 1
#define ZMQ_HAVE_STRLCPY 1
#endif

#endif

#if defined(__linux__)
#define ZMQ_HAVE_LINUX
#endif
#if defined(__APPLE__)
#define ZMQ_HAVE_OSX
#endif
#if defined(__FreeBSD__)
#define ZMQ_HAVE_FREEBSD
#endif
#if defined(__MINGW32__)
#define ZMQ_HAVE_MINGW32
#endif
#if defined(__ANDROID__)
#define ZMQ_HAVE_ANDROID
#endif

#endif
]],
        },
        -- include/ holds the two public headers alone.
        include_dirs = { "*/include", "*/src", "mcpp_generated/private", "*/external/wepoll" },
        private_include_dirs = { "*/src", "mcpp_generated/private", "*/external/wepoll" },
        sources = {
            "*/src/precompiled.cpp",
            "*/src/address.cpp",
            "*/src/channel.cpp",
            "*/src/client.cpp",
            "*/src/clock.cpp",
            "*/src/ctx.cpp",
            "*/src/curve_mechanism_base.cpp",
            "*/src/curve_client.cpp",
            "*/src/curve_server.cpp",
            "*/src/dealer.cpp",
            "*/src/devpoll.cpp",
            "*/src/dgram.cpp",
            "*/src/dist.cpp",
            "*/src/endpoint.cpp",
            "*/src/epoll.cpp",
            "*/src/err.cpp",
            "*/src/fq.cpp",
            "*/src/io_object.cpp",
            "*/src/io_thread.cpp",
            "*/src/ip.cpp",
            "*/src/ipc_address.cpp",
            "*/src/ipc_connecter.cpp",
            "*/src/ipc_listener.cpp",
            "*/src/kqueue.cpp",
            "*/src/lb.cpp",
            "*/src/mailbox.cpp",
            "*/src/mailbox_safe.cpp",
            "*/src/mechanism.cpp",
            "*/src/mechanism_base.cpp",
            "*/src/metadata.cpp",
            "*/src/msg.cpp",
            "*/src/mtrie.cpp",
            "*/src/norm_engine.cpp",
            "*/src/object.cpp",
            "*/src/options.cpp",
            "*/src/own.cpp",
            "*/src/null_mechanism.cpp",
            "*/src/pair.cpp",
            "*/src/peer.cpp",
            "*/src/pgm_receiver.cpp",
            "*/src/pgm_sender.cpp",
            "*/src/pgm_socket.cpp",
            "*/src/pipe.cpp",
            "*/src/plain_client.cpp",
            "*/src/plain_server.cpp",
            "*/src/poll.cpp",
            "*/src/poller_base.cpp",
            "*/src/polling_util.cpp",
            "*/src/pollset.cpp",
            "*/src/proxy.cpp",
            "*/src/pub.cpp",
            "*/src/pull.cpp",
            "*/src/push.cpp",
            "*/src/random.cpp",
            "*/src/raw_encoder.cpp",
            "*/src/raw_decoder.cpp",
            "*/src/raw_engine.cpp",
            "*/src/reaper.cpp",
            "*/src/rep.cpp",
            "*/src/req.cpp",
            "*/src/router.cpp",
            "*/src/select.cpp",
            "*/src/server.cpp",
            "*/src/session_base.cpp",
            "*/src/signaler.cpp",
            "*/src/socket_base.cpp",
            "*/src/socks.cpp",
            "*/src/socks_connecter.cpp",
            "*/src/stream.cpp",
            "*/src/stream_engine_base.cpp",
            "*/src/sub.cpp",
            "*/src/tcp.cpp",
            "*/src/tcp_address.cpp",
            "*/src/tcp_connecter.cpp",
            "*/src/tcp_listener.cpp",
            "*/src/thread.cpp",
            "*/src/trie.cpp",
            "*/src/radix_tree.cpp",
            "*/src/v1_decoder.cpp",
            "*/src/v1_encoder.cpp",
            "*/src/v2_decoder.cpp",
            "*/src/v2_encoder.cpp",
            "*/src/v3_1_encoder.cpp",
            "*/src/xpub.cpp",
            "*/src/xsub.cpp",
            "*/src/zmq.cpp",
            "*/src/zmq_utils.cpp",
            "*/src/decoder_allocators.cpp",
            "*/src/socket_poller.cpp",
            "*/src/timers.cpp",
            "*/src/radio.cpp",
            "*/src/dish.cpp",
            "*/src/udp_engine.cpp",
            "*/src/udp_address.cpp",
            "*/src/scatter.cpp",
            "*/src/gather.cpp",
            "*/src/ip_resolver.cpp",
            "*/src/zap_client.cpp",
            "*/src/zmtp_engine.cpp",
            "*/src/stream_connecter_base.cpp",
            "*/src/stream_listener_base.cpp",
        },
        cxxflags = { "-DZMQ_CUSTOM_PLATFORM_HPP", "-DZMQ_STATIC", "-D_REENTRANT", "-D_THREAD_SAFE" },
        features = {
            ["default"]   = { implies = { "staticlib" } },
            ["staticlib"] = { defines = { "ZMQ_STATIC" } },
            ["libsodium"] = {
                defines = { "ZMQ_USE_LIBSODIUM", "ZMQ_HAVE_CURVE", "ZMQ_LIBSODIUM_RANDOMBYTES_CLOSE" },
                deps = { ["compat.libsodium"] = "1.0.22" },
            },
        },
        targets = { zmq = { kind = "lib" } },
        deps    = {},
        linux = {
            cxxflags = { "-D_GNU_SOURCE", "-pthread" },
            ldflags  = { "-pthread" },
        },
        macosx = {
            cxxflags = { "-D_DARWIN_C_SOURCE" },
        },
        windows = {
            sources = { "*/external/wepoll/wepoll.c" },
            cflags = {
                "-D_WIN32_WINNT=0x0A00", "-D_CRT_SECURE_NO_WARNINGS",
                "-Depoll_create=zmq_wepoll_create", "-Depoll_create1=zmq_wepoll_create1", "-Depoll_ctl=zmq_wepoll_ctl",
                "-Depoll_wait=zmq_wepoll_wait", "-Depoll_close=zmq_wepoll_close",
            },
            cxxflags = {
                "-D_WIN32_WINNT=0x0A00", "-DFD_SETSIZE=16384", "-D_CRT_SECURE_NO_WARNINGS",
                "-D_WINSOCK_DEPRECATED_NO_WARNINGS",
                "-Depoll_create=zmq_wepoll_create", "-Depoll_create1=zmq_wepoll_create1", "-Depoll_ctl=zmq_wepoll_ctl",
                "-Depoll_wait=zmq_wepoll_wait", "-Depoll_close=zmq_wepoll_close",
            },
            runtime = { libraries = { "ws2_32", "rpcrt4", "iphlpapi", "advapi32" } },
        },
    },
}
