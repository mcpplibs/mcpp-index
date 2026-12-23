-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.libmodbus — libmodbus 3.2.0, the Modbus protocol over TCP and serial lines (LGPL-2.1-or-later).
--
-- config.h carries what configure finds on each system. Upstream defines its own strlcpy where the C library has
-- none: it is renamed modbus_strlcpy here, a static library must not define that name globally. DLLBUILD is
-- upstream's switch for a build that is not an import from a DLL; it has to reach a consumer's units too (without
-- it <modbus.h> declares every function __declspec(dllimport) for an MSVC target), so it is the feature
-- `staticlib`. No header other than in an MSVC build reads it.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "libmodbus",
    description = "Modbus protocol library for TCP and RTU serial lines (static)",
    licenses    = { "LGPL-2.1-or-later" },
    repo        = "https://github.com/stephane/libmodbus",
    type        = "package",

    xpm = {
        linux = {
            ["3.2.0"] = {
                url    = {
                    GLOBAL = "https://github.com/stephane/libmodbus/releases/download/v3.2.0/libmodbus-3.2.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/libmodbus/releases/download/3.2.0/libmodbus-3.2.0.tar.gz",
                },
                sha256 = "72239f319b9b8483e3d393c5a60865d734fcff18a8abbb2486e389834a2f6ef1",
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
        c_standard      = "c99",
        license_files   = { "*/COPYING.LESSER" },
        include_dirs    = { "*/src", "mcpp_generated/config" },
        private_include_dirs = { "mcpp_generated/config" },
        generated_files = {
            ["mcpp_generated/config/config.h"] = [==[
#ifndef MCPP_LIBMODBUS_CONFIG_H
#define MCPP_LIBMODBUS_CONFIG_H
#include <string.h>

#if !defined(_WIN32)
#define HAVE_NETINET_IN_H 1
#define HAVE_NETINET_IP_H 1
#endif

#if defined(_WIN32)
#define HAVE_DECL_TIOCSRS485 0
#define HAVE_DECL_TIOCM_RTS 0
#elif defined(__APPLE__)
#define HAVE_DECL_TIOCSRS485 0
#define HAVE_DECL_TIOCM_RTS 1
#define HAVE_GAI_STRERROR 1
#define HAVE_STRLCPY 1
#else
#define HAVE_DECL_TIOCSRS485 1
#define HAVE_DECL_TIOCM_RTS 1
#define HAVE_GAI_STRERROR 1
#define HAVE_ACCEPT4 1
/* PowerPC has no struct termios2. */
#if !defined(__powerpc__) && !defined(__powerpc64__)
#define HAVE_STRUCT_TERMIOS2 1
#endif
#if defined(__GLIBC__) && (__GLIBC__ > 2 || __GLIBC_MINOR__ >= 38)
#define HAVE_STRLCPY 1
#endif
#endif

#ifndef HAVE_STRLCPY
#define strlcpy modbus_strlcpy
#endif

#if defined(_WIN32)
/* libmodbus 3.2.0 rejects a socket whose value is not below FD_SETSIZE. That is right for the bit sets of POSIX;
 * a Windows socket is a handle, not a small index, and Winsock's fd_set is a list, so every TCP connection fails.
 * Each set here holds one socket: only the comparison changes. */
#include <winsock2.h>
#undef FD_SETSIZE
#define FD_SETSIZE 0x7fffffff
#endif
#endif
]==],
        },
        sources         = {
            "*/src/modbus.c",
            "*/src/modbus-data.c",
            "*/src/modbus-rtu.c",
            "*/src/modbus-tcp.c",
        },
        -- Upstream's Makefile includes config.h before each source: its switches for system headers are read
        -- before a source's own #include <config.h>. cl.exe needs none of them.
        linux           = { cflags = { "-D_GNU_SOURCE", "-include", "config.h" } },
        macosx          = { cflags = { "-include", "config.h" } },
        windows         = {
            cflags  = { "-D_WIN32_WINNT=0x0600", "-DWINVER=0x0600", "-D_CRT_SECURE_NO_WARNINGS",
                        "-D_WINSOCK_DEPRECATED_NO_WARNINGS" },
            runtime = { libraries = { "ws2_32" } },
        },
        features        = {
            ["default"]   = { implies = { "staticlib" } },
            ["staticlib"] = { defines = { "DLLBUILD" } },
        },
        targets         = { modbus = { kind = "lib" } },
        deps            = {},
    },
}
