-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.libusb — libusb 1.0.30 cross-platform USB access library (LGPL-2.1-or-later, netlink on Linux).
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "libusb",
    description = "Cross-platform C library for generic access to USB devices",
    licenses    = { "LGPL-2.1-or-later" },
    repo        = "https://github.com/libusb/libusb",
    type        = "package",

    xpm = {
        linux = {
            ["1.0.30"] = {
                url = {
                    GLOBAL = "https://github.com/libusb/libusb/archive/refs/tags/v1.0.30.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/libusb/releases/download/1.0.30/libusb-1.0.30.tar.gz",
                },
                sha256 = "2ae28adb0bb9558c86135c4e1c11b320b0805461e207a64a6e520a114094bf07",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language             = "c++23",
        import_std           = false,
        c_standard           = "c11",
        license_files        = { "*/COPYING" },
        -- The private directories are in each platform block: there they reach this package's own translation units only.
        -- Consumers see the public headers alone (mcpp_generated/public); the other directories are the build's own.
        include_dirs         = { "mcpp_generated/public", "*/libusb" },
        private_include_dirs = { "*/libusb" },

        generated_files = {
            ["mcpp_generated/public/libusb.h"] = '#include "../../libusb-1.0.30/libusb/libusb.h"\n',
            ["mcpp_generated/config.h"] = [==[
#ifndef MCPP_COMPAT_LIBUSB_CONFIG_H
#define MCPP_COMPAT_LIBUSB_CONFIG_H

#define ENABLE_LOGGING 1

#if defined(_WIN32)
#define DEFAULT_VISIBILITY
#define PLATFORM_WINDOWS 1
// The UCRT declares timespec; without this libusb declares its own (threads_windows.h).
#define HAVE_STRUCT_TIMESPEC 1
#define PRINTF_FORMAT(a, b)
#else
#define DEFAULT_VISIBILITY __attribute__((visibility("default")))
#define PLATFORM_POSIX 1
#define PRINTF_FORMAT(a, b) __attribute__((__format__(__printf__, a, b)))
#define HAVE_NFDS_T 1
#define HAVE_SYS_TIME_H 1
#ifndef _GNU_SOURCE
#define _GNU_SOURCE 1
#endif
#if defined(__APPLE__)
#include <AvailabilityMacros.h>
#if MAC_OS_X_VERSION_MIN_REQUIRED >= 1060
#define HAVE_PTHREAD_THREADID_NP 1
#endif
#elif defined(__linux__)
#define HAVE_ASM_TYPES_H 1
#define HAVE_CLOCK_GETTIME 1
#define HAVE_EVENTFD 1
#define HAVE_OS_TIMER 1
#define HAVE_PIPE2 1
#define HAVE_PTHREAD_CONDATTR_SETCLOCK 1
#define HAVE_PTHREAD_SETNAME_NP 1
#define HAVE_TIMERFD 1
#endif
#endif

#endif
]==],
        },

        sources = {
            "*/libusb/core.c",
            "*/libusb/descriptor.c",
            "*/libusb/hotplug.c",
            "*/libusb/io.c",
            "*/libusb/strerror.c",
            "*/libusb/sync.c",
        },
        cflags = { "-DHAVE_CONFIG_H" },

        -- Android has no libpthread: its bionic libc carries them.
        target_cfg = { ["cfg(all(linux, not(env = \"android\")))"] = { ldflags = { "-lpthread" } } },
        linux = {
            include_dirs         = { "mcpp_generated" },
            private_include_dirs = { "mcpp_generated" },
            sources = {
                "*/libusb/os/events_posix.c",
                "*/libusb/os/threads_posix.c",
                "*/libusb/os/linux_usbfs.c",
                "*/libusb/os/linux_netlink.c",
            },
            cflags  = { "-fPIC" },
        },
        macosx = {
            include_dirs         = { "mcpp_generated" },
            private_include_dirs = { "mcpp_generated" },
            sources = {
                "*/libusb/os/events_posix.c",
                "*/libusb/os/threads_posix.c",
                "*/libusb/os/darwin_usb.c",
            },
            ldflags = { "-lpthread", "-lobjc", "-framework", "IOKit", "-framework", "CoreFoundation", "-framework", "Security" },
        },
        windows = {
            include_dirs         = { "mcpp_generated" },
            private_include_dirs = { "mcpp_generated" },
            sources = {
                "*/libusb/os/events_windows.c",
                "*/libusb/os/threads_windows.c",
                "*/libusb/os/windows_common.c",
                "*/libusb/os/windows_usbdk.c",
                "*/libusb/os/windows_winusb.c",
            },
            -- No WIN32_LEAN_AND_MEAN: libusb.h needs struct timeval, which windows.h brings through winsock.h.
            cflags = { "-D_CRT_SECURE_NO_WARNINGS" },
        },

        targets = { ["usb-1.0"] = { kind = "lib" } },
        deps    = {},
    },
}
