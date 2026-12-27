-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- libuuid, the UUID library of util-linux, built from the sources upstream's libuuid_la_SOURCES lists: libuuid/src
-- and lib/randutils.c, lib/md5.c and lib/sha1.c. config.h holds what configure finds on glibc Linux and on macOS,
-- with upstream's default of asking the uuidd daemon for time-based UUIDs on Linux (a socket in /run, no daemon
-- is started). The header is <uuid/uuid.h>, as installed. POSIX only: the package has no Windows release. On macOS
-- libSystem has some of the same functions, and a program linked with this library takes these.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "libuuid",
    description = "libuuid of util-linux: generate, parse and format UUIDs (RFC 9562)",
    licenses    = { "BSD-3-Clause" },
    repo        = "https://github.com/util-linux/util-linux",
    type        = "package",

    xpm = {
        linux = {
            ["2.42.4"] = {
                url = {
                    GLOBAL = "https://www.kernel.org/pub/linux/utils/util-linux/v2.42/util-linux-2.42.4.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/libuuid/releases/download/2.42.4/libuuid-2.42.4.tar.gz",
                },
                sha256 = "af3241e7776964dcb6bb9a811ca7b0d93000b563e2ae2a8df8f80a7cd6e04d56",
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
        license_files = { "*/libuuid/COPYING", "*/Documentation/licenses/COPYING.BSD-3-Clause" },
        generated_files = {
            ["mcpp_generated/public/uuid/uuid.h"] =
[[
/* <uuid/uuid.h>: upstream installs libuuid/src/uuid.h under this name. */
#include "../../../util-linux-2.42.4/libuuid/src/uuid.h"
]],
            ["mcpp_generated/private/config.h"] =
[[
/* config.h for libuuid: the results of util-linux's configure checks, fixed per system. */
#ifndef MWRAP_LIBUUID_CONFIG_H
#define MWRAP_LIBUUID_CONFIG_H

#define _PATH_RUNSTATEDIR "/run"
#define _PATH_LOCALSTATEDIR "/var"

#define HAVE_UNISTD_H 1
#define HAVE_STDLIB_H 1
#define HAVE_SYS_TIME_H 1
#define HAVE_SYS_FILE_H 1
#define HAVE_SYS_IOCTL_H 1
#define HAVE_SYS_SOCKET_H 1
#define HAVE_SYS_UN_H 1
#define HAVE_NET_IF_H 1
#define HAVE_NETINET_IN_H 1
#define HAVE_LIBPTHREAD 1
#define HAVE_TLS 1
#define HAVE_NANOSLEEP 1
#define HAVE_USLEEP 1
#define HAVE_SRANDOM 1
#define HAVE_JRAND48 1
#define HAVE_ERR_H 1
#define HAVE_ERR 1
#define HAVE_ERRX 1
#define HAVE_WARN 1
#define HAVE_WARNX 1
#define HAVE_DIRFD 1
#define HAVE_DECL_DIRFD 1
#define HAVE_STRNLEN 1
#define HAVE_STRNDUP 1
#define HAVE_TIMEGM 1

#if defined(__linux__)
/* uuid_generate_time asks the uuidd daemon first, when one is running. */
#define HAVE_SYS_SYSCALL_H 1
#define HAVE_SYS_AUXV_H 1
#define HAVE_GETAUXVAL 1
#define HAVE_SYS_SYSMACROS_H 1
#define HAVE_SYS_SENDFILE_H 1
#define HAVE_SENDFILE 1
#define HAVE_GETRANDOM 1
#define HAVE_EXPLICIT_BZERO 1
#define HAVE_MEMPCPY 1
#define HAVE_LOFF_T 1
#define HAVE_REALLOCARRAY 1
#define HAVE_STRUCT_STAT_ST_MTIM_TV_NSEC 1
#define HAVE_PROGRAM_INVOCATION_SHORT_NAME 1
#define HAVE_UUIDD 1
#elif defined(__APPLE__)
#define HAVE_SYS_SOCKIO_H 1
#define HAVE_NET_IF_DL_H 1
#define HAVE_SA_LEN 1
#define HAVE___PROGNAME 1
#endif

#endif
]],
        },
        -- A consumer sees <uuid/uuid.h> alone: the other three directories are the library's own.
        include_dirs         = { "mcpp_generated/public", "mcpp_generated/private", "*/include", "*/libuuid/src" },
        private_include_dirs = { "mcpp_generated/private", "*/include", "*/libuuid/src" },
        sources       = {
            "*/libuuid/src/clear.c",
            "*/libuuid/src/compare.c",
            "*/libuuid/src/copy.c",
            "*/libuuid/src/gen_uuid.c",
            "*/libuuid/src/isnull.c",
            "*/libuuid/src/pack.c",
            "*/libuuid/src/parse.c",
            "*/libuuid/src/predefined.c",
            "*/libuuid/src/unpack.c",
            "*/libuuid/src/unparse.c",
            "*/libuuid/src/uuid_time.c",
            "*/lib/md5.c",
            "*/lib/randutils.c",
            "*/lib/sha1.c",
        },
        cflags        = { "-include", "config.h" },
        linux         = { cflags = { "-D_GNU_SOURCE" }, ldflags = { "-pthread" } },
        macosx        = { cflags = { "-D_DARWIN_C_SOURCE" } },
        targets       = { uuid = { kind = "lib" } },
        deps          = {},
    },
}
