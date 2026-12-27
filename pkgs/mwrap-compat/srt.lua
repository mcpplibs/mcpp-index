-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- SRT (Secure Reliable Transport), built from the source lists of srtcore/filelist.maf and
-- haicrypt/filelist-openssl-evp.maf with upstream's default options: encryption by compat.openssl (EVP), logging on,
-- no bonding, the API as <srt/srt.h>. On Linux and macOS it synchronises with pthreads (sync_posix.cpp), on Windows with
-- the C++ standard library (sync_cxx11.cpp), as upstream's defaults do. Consumers see the installed headers alone.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "srt",
    description = "SRT: Secure Reliable Transport, low-latency streaming over UDP (static)",
    licenses    = { "MPL-2.0" },
    repo        = "https://github.com/Haivision/srt",
    type        = "package",

    xpm = {
        linux = {
            ["1.5.7"] = {
                url = {
                    GLOBAL = "https://github.com/Haivision/srt/archive/refs/tags/v1.5.7.tar.gz",
                    CN = "https://gitcode.com/mcpp-res-1/srt/releases/download/1.5.7/srt-1.5.7.tar.gz",
                },
                sha256 = "017cd1e437ef2073a4dd10ddf7b55e86bc3d6ebac0393d13bd22f6a57055d32b",
                -- 1: added CN mirror (gitcode mcpp-res-1); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language             = "c++23",
        import_std           = false,
        c_standard           = "c11",
        license_files        = { "*/LICENSE" },
        -- mcpp_generated/public holds forwarding headers for the headers upstream installs, as <srt/...>.
        generated_files      = {
            ["srt-1.5.7/srtcore/version.h"] = [==[
#ifndef INC_SRT_VERSION_H
#define INC_SRT_VERSION_H
// srtcore/version.h.in for release 1.5.7
#define SRT_MAKE_VERSION(major, minor, patch) \
   ((patch) + ((minor)*0x100) + ((major)*0x10000))
#define SRT_MAKE_VERSION_VALUE SRT_MAKE_VERSION
#define SRT_VERSION_MAJOR 1
#define SRT_VERSION_MINOR 5
#define SRT_VERSION_PATCH 7
#define SRT_VERSION_STRING "1.5.7"
#define SRT_VERSION_VALUE \
   SRT_MAKE_VERSION_VALUE( \
      SRT_VERSION_MAJOR, SRT_VERSION_MINOR, SRT_VERSION_PATCH )
#endif
]==],
            ["mcpp_generated/public/srt/srt.h"] = [==[
#include "../../../srt-1.5.7/srtcore/srt.h"
]==],
            ["mcpp_generated/public/srt/logging_api.h"] = [==[
#include "../../../srt-1.5.7/srtcore/logging_api.h"
]==],
            ["mcpp_generated/public/srt/access_control.h"] = [==[
#include "../../../srt-1.5.7/srtcore/access_control.h"
]==],
            ["mcpp_generated/public/srt/version.h"] = [==[
#include "../../../srt-1.5.7/srtcore/version.h"
]==],
            ["mcpp_generated/public/srt/platform_sys.h"] = [==[
#include "../../../srt-1.5.7/srtcore/platform_sys.h"
]==],
            ["mcpp_generated/public/win/wintime.h"] = [==[
#include "../../../srt-1.5.7/common/win/wintime.h"
]==],
            ["mcpp_generated/public/win/syslog_defs.h"] = [==[
#include "../../../srt-1.5.7/common/win/syslog_defs.h"
]==],
        },
        include_dirs         = { "mcpp_generated/public", "*/srtcore", "*/common", "*/haicrypt" },
        private_include_dirs = { "*/srtcore", "*/common", "*/haicrypt" },
        sources              = {
            "*/srtcore/api.cpp",
            "*/srtcore/buffer_snd.cpp",
            "*/srtcore/buffer_rcv.cpp",
            "*/srtcore/buffer_tools.cpp",
            "*/srtcore/cache.cpp",
            "*/srtcore/channel.cpp",
            "*/srtcore/common.cpp",
            "*/srtcore/core.cpp",
            "*/srtcore/crypto.cpp",
            "*/srtcore/epoll.cpp",
            "*/srtcore/fec.cpp",
            "*/srtcore/handshake.cpp",
            "*/srtcore/list.cpp",
            "*/srtcore/logger_default.cpp",
            "*/srtcore/logger_defs.cpp",
            "*/srtcore/logging.cpp",
            "*/srtcore/md5.cpp",
            "*/srtcore/packet.cpp",
            "*/srtcore/packetfilter.cpp",
            "*/srtcore/queue.cpp",
            "*/srtcore/congctl.cpp",
            "*/srtcore/socketconfig.cpp",
            "*/srtcore/srt_c_api.cpp",
            "*/srtcore/strerror_defs.cpp",
            "*/srtcore/tsbpd_time.cpp",
            "*/srtcore/window.cpp",
            "*/srtcore/sync.cpp",
            "*/srtcore/srt_compat.c",
            "*/haicrypt/cryspr.c",
            "*/haicrypt/cryspr-openssl-evp.c",
            "*/haicrypt/hcrypt.c",
            "*/haicrypt/hcrypt_ctx_rx.c",
            "*/haicrypt/hcrypt_ctx_tx.c",
            "*/haicrypt/hcrypt_rx.c",
            "*/haicrypt/hcrypt_sa.c",
            "*/haicrypt/hcrypt_tx.c",
            "*/haicrypt/hcrypt_xpt_srt.c",
            "*/haicrypt/haicrypt_log.cpp",
        },
        cflags               = {
            "-DSRT_VERSION=\\\"1.5.7\\\"",
            "-DHAI_PATCH=1",
            "-DHAI_ENABLE_SRT=1",
            "-DENABLE_LOGGING=1",
            "-DSRT_ENABLE_APP_READER",
            "-DSRT_ENABLE_CLOSE_SYNCH",
            "-DSRT_ENABLE_ENCRYPTION",
            "-DUSE_OPENSSL_EVP=1",
            "-DCRYSPR2",
            "-DENABLE_SOCK_CLOEXEC=1",
            "-DSRT_LOG_SLOWDOWN_FREQ_MS=1000",
            "-DHAVE_INET_PTON=1",
            "-DHAVE_CXX_STD_PUT_TIME=1",
        },
        cxxflags             = {
            "-DSRT_VERSION=\\\"1.5.7\\\"",
            "-DHAI_PATCH=1",
            "-DHAI_ENABLE_SRT=1",
            "-DENABLE_LOGGING=1",
            "-DSRT_ENABLE_APP_READER",
            "-DSRT_ENABLE_CLOSE_SYNCH",
            "-DSRT_ENABLE_ENCRYPTION",
            "-DUSE_OPENSSL_EVP=1",
            "-DCRYSPR2",
            "-DENABLE_SOCK_CLOEXEC=1",
            "-DSRT_LOG_SLOWDOWN_FREQ_MS=1000",
            "-DHAVE_INET_PTON=1",
            "-DHAVE_CXX_STD_PUT_TIME=1",
        },
        deps = { ["compat.openssl"] = "~3.5.9" },
        linux = {
            sources  = { "*/srtcore/sync_posix.cpp" },
            cflags   = {
                "-DENABLE_MONOTONIC_CLOCK=1",
                "-DHAVE_PTHREAD_GETNAME_NP=1",
                "-DHAVE_PTHREAD_SETNAME_NP=1",
                "-DHAVE_PTHREAD_ATFORK=1",
                "-DLINUX=1",
                "-D_GNU_SOURCE",
                "-DSRT_ENABLE_BINDTODEVICE",
                "-DHAVE_PTHREAD_CONDATTR_SETCLOCK=1",
                "-pthread",
            },
            cxxflags = {
                "-DENABLE_MONOTONIC_CLOCK=1",
                "-DHAVE_PTHREAD_GETNAME_NP=1",
                "-DHAVE_PTHREAD_SETNAME_NP=1",
                "-DHAVE_PTHREAD_ATFORK=1",
                "-DLINUX=1",
                "-D_GNU_SOURCE",
                "-DSRT_ENABLE_BINDTODEVICE",
                "-DHAVE_PTHREAD_CONDATTR_SETCLOCK=1",
                "-pthread",
            },
            ldflags  = { "-pthread" },
        },
        macosx = {
            sources  = { "*/srtcore/sync_posix.cpp" },
            cflags   = {
                "-DHAVE_PTHREAD_GETNAME_NP=1",
                "-DHAVE_PTHREAD_SETNAME_NP=1",
                "-DHAVE_PTHREAD_ATFORK=1",
                "-pthread",
            },
            cxxflags = {
                "-DHAVE_PTHREAD_GETNAME_NP=1",
                "-DHAVE_PTHREAD_SETNAME_NP=1",
                "-DHAVE_PTHREAD_ATFORK=1",
                "-pthread",
            },
        },
        windows = {
            sources  = { "*/srtcore/sync_cxx11.cpp", "*/common/win_time.cpp" },
            cflags   = {
                "-DWIN32=1",
                "-DPTW32_STATIC_LIB=1",
                "-DENABLE_STDCXX_SYNC=1",
                "-D_CRT_SECURE_NO_WARNINGS",
                "-DNOMINMAX",
            },
            cxxflags = {
                "-DWIN32=1",
                "-DPTW32_STATIC_LIB=1",
                "-DENABLE_STDCXX_SYNC=1",
                "-D_CRT_SECURE_NO_WARNINGS",
                "-DNOMINMAX",
            },
            runtime  = { libraries = { "ws2_32", "crypt32" } },
        },
    },
}
