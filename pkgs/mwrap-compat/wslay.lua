-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.wslay — wslay, the WebSocket (RFC 6455) frame and event library in C, MIT.
--
-- SHAPE: upstream's release archive (`make dist`, so lib/includes/wslay/wslayver.h is generated already):
-- the four sources of lib/, no configure step. What configure would find is given as defines per
-- operating system: <arpa/inet.h> and <netinet/in.h> for ntohl on POSIX, <winsock2.h> on Windows
-- (with ws2_32); every target is little-endian, so WORDS_BIGENDIAN stays undefined.
--
-- One shim, mcpp_generated/include/wslay/wslay.h, ahead of the archive's include directory, for two
-- things upstream's header leaves to its includer:
-- * it includes <stdint.h>, <stdlib.h> and <sys/types.h> inside its extern "C" block, and a C++ unit
--   whose first include of <stdlib.h> is that one fails with GCC's libstdc++ (std:: declarations given C
--   linkage); the shim includes the three first, outside it;
-- * it names ssize_t, which the Windows C library (the MSVC ABI) does not declare (upstream builds only
--   with autotools and CMake on POSIX and MinGW); on _MSC_VER the shim declares it as ptrdiff_t (what
--   SSIZE_T is on Windows, and what compat.libarchive declares).
-- Then it includes upstream's header, unchanged. No source byte of wslay is changed.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "wslay",
    description = "wslay — WebSocket frame and event library (RFC 6455), static",
    licenses    = {"MIT"},
    repo        = "https://github.com/tatsuhiro-t/wslay",
    type        = "package",

    xpm = {
        linux = {
            ["1.1.1"] = {
                url    = {
                    GLOBAL = "https://github.com/tatsuhiro-t/wslay/releases/download/release-1.1.1/wslay-1.1.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/wslay/releases/download/1.1.1/wslay-1.1.1.tar.gz",
                },
                sha256 = "90ce68c6dfd614722d44fbb14563a3f6dacc68b548b20ae382ac4f4952c55268",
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
        c_standard    = "c99",
        license_files = { "*/COPYING" },
        include_dirs  = { "mcpp_generated/include", "*/lib/includes", "*/lib" },
        sources       = { "*/lib/wslay_event.c", "*/lib/wslay_frame.c", "*/lib/wslay_net.c", "*/lib/wslay_queue.c" },
        targets       = { ["wslay"] = { kind = "lib" } },
        deps          = { },
        linux   = { cflags = { "-DHAVE_ARPA_INET_H", "-DHAVE_NETINET_IN_H" } },
        macosx  = { cflags = { "-DHAVE_ARPA_INET_H", "-DHAVE_NETINET_IN_H" } },
        windows = { cflags = { "-DHAVE_WINSOCK2_H" }, runtime = { libraries = { "ws2_32" } } },
        generated_files = {
            ["mcpp_generated/include/wslay/wslay.h"] = [==[
/* compat.wslay: <wslay/wslay.h> for every target (see the descriptor). */
#ifndef MCPP_COMPAT_WSLAY_H
#define MCPP_COMPAT_WSLAY_H
#include <stdint.h>
#include <stdlib.h>
#include <sys/types.h>
#if defined(_MSC_VER)
#include <stddef.h>
typedef ptrdiff_t ssize_t;
#endif
#include "../../../wslay-1.1.1/lib/includes/wslay/wslay.h"
#endif
]==],
        },
    },
}
