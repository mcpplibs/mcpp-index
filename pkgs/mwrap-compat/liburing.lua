-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- liburing, the userspace library of Linux's io_uring: the sources of src/Makefile's liburing_srcs, built against the
-- C library (upstream's --use-libc; its default on x86 and aarch64 is a freestanding build with its own memset and
-- malloc, which a statically linked program has no use for). Not built: ffi.c (liburing-ffi, the inline functions as
-- symbols for other languages) and nolibc.c.
--
-- `./configure` writes two headers from probes of the kernel headers it sees. Both are fixed here:
--   liburing/io_uring_version.h  the version (liburing.spec)
--   liburing/compat.h            configure's answers as preprocessor conditions, so that one file serves old and new
--                                kernel headers
-- config-host.h, the third, holds nothing the library sources read in this build.
--
-- Linux only. The library needs no other library; a kernel without io_uring (before 5.1, or one that forbids it)
-- answers its calls with -ENOSYS or -EPERM.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "liburing",
    description = "liburing: the userspace library of Linux io_uring asynchronous I/O",
    licenses    = { "MIT" },
    repo        = "https://github.com/axboe/liburing",
    type        = "package",

    xpm = {
        linux = {
            ["2.15"] = {
                url = {
                    GLOBAL = "https://github.com/axboe/liburing/archive/refs/tags/liburing-2.15.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/liburing/releases/download/2.15/liburing-2.15.tar.gz",
                },
                sha256 = "8d052f2622dcb3678cbaee5ff582a87572672a6c0a56533cdda5b65cb636120a",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
    },

    mcpp = {
        language      = "c++23",
        import_std    = false,
        c_standard    = "gnu11",
        license_files = { "*/LICENSE" },
        generated_files = {
            ["mcpp_generated/public/liburing/io_uring_version.h"] =
[[
/* SPDX-License-Identifier: MIT */
#ifndef LIBURING_VERSION_H
#define LIBURING_VERSION_H

#define IO_URING_VERSION_MAJOR 2
#define IO_URING_VERSION_MINOR 15

#endif
]],
            ["mcpp_generated/public/liburing/compat.h"] =
[[
/* SPDX-License-Identifier: MIT */
/* What liburing's configure writes after probing the kernel headers, decided by the preprocessor instead. */
#ifndef LIBURING_COMPAT_H
#define LIBURING_COMPAT_H

#include <linux/fs.h> /* __kernel_rwf_t */

#if __has_include(<linux/time_types.h>)
#include <linux/time_types.h>
#else
#include <stdint.h>
struct __kernel_timespec {
	int64_t		tv_sec;
	long long	tv_nsec;
};
#endif
#define UAPI_LINUX_IO_URING_H_SKIP_LINUX_TIME_TYPES_H 1

#if __has_include(<linux/openat2.h>)
#include <linux/openat2.h>
#else
#include <inttypes.h>
struct open_how {
	uint64_t	flags;
	uint64_t	mode;
	uint64_t	resolve;
};
#endif

#include <linux/futex.h>
#ifndef FUTEX_WAITV_MAX
#include <inttypes.h>
#ifndef FUTEX_32
#define FUTEX_32	2
#endif
#define FUTEX_WAITV_MAX	128
struct futex_waitv {
	uint64_t	val;
	uint64_t	uaddr;
	uint32_t	flags;
	uint32_t	__reserved;
};
#endif

#if __has_include(<linux/blkdev.h>)
#include <linux/blkdev.h>
#endif
#ifndef BLOCK_URING_CMD_DISCARD
#include <linux/ioctl.h>
#define BLOCK_URING_CMD_DISCARD		_IO(0x12, 0)
#endif

#endif
]],
        },
        include_dirs = { "mcpp_generated/public", "*/src/include" },
        sources      = {
            "*/src/queue.c",
            "*/src/register.c",
            "*/src/setup.c",
            "*/src/syscall.c",
            "*/src/version.c",
        },
        cflags       = { "-D_GNU_SOURCE", "-D_LARGEFILE_SOURCE", "-D_FILE_OFFSET_BITS=64", "-DLIBURING_INTERNAL" },
        targets      = { uring = { kind = "lib" } },
        deps         = {},
    },
}
