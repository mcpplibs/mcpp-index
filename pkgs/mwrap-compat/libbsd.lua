-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- compat.libbsd -- libbsd 0.12.2, the functions of the BSD C libraries that glibc and musl lack (or lacked): strlcpy,
-- arc4random, getprogname, setproctitle, fgetln, vis, humanize_number, the queue and tree macros, ... Linux only.
--
-- Sources are those src/Makefile.am builds on Linux with the ABI configure.ac selects there (gnu and musl select the
-- same), with its flags: -isystem include/bsd and -DLIBBSD_OVERLAY, -D__REENTRANT, -DLIBBSD_DISABLE_DEPRECATED and the
-- configuration header first. Differences:
--   * md5.c is not built: it is the deprecated MD5 wrappers over libmd, which compat.libmd (a dependency) provides.
--   * The library is static, without the version script of the shared one, so the symbol versions local-link.h gives are
--     replaced (the configuration header takes its guard): the default version is an alias of the plain name (strnvis,
--     strnunvis, setproctitle) and the old versions are not emitted.
--   * The ten functions glibc has itself from 2.25 to 2.38 on (strlcpy, strlcat, wcslcpy, wcslcat, arc4random,
--     arc4random_buf, arc4random_uniform, reallocarray, closefrom, explicit_bzero) are left to glibc where it has them:
--     in a static library they would replace glibc's in the whole program.
-- The public headers are <bsd/...> (include/), as on a system with libbsd; <bsd/md5.h> includes libmd's <md5.h>.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "libbsd",
    description = "libbsd: BSD functions for GNU/Linux (strlcpy, arc4random, getprogname, vis, humanize_number, ...)",
    licenses    = { "BSD-3-Clause", "BSD-2-Clause", "ISC", "MIT", "LicenseRef-public-domain" },
    repo        = "https://gitlab.freedesktop.org/libbsd/libbsd",
    type        = "package",

    xpm = {
        linux = {
            ["0.12.2"] = {
                url    = {
                    GLOBAL = "https://libbsd.freedesktop.org/releases/libbsd-0.12.2.tar.xz",
                    CN = "https://gitcode.com/mcpp-res-1/libbsd/releases/download/0.12.2/libbsd-0.12.2.tar.xz",
                },
                sha256 = "b88cc9163d0c652aaf39a99991d974ddba1c3a9711db8f1b5838af2a14731014",
                -- 1: added CN mirror (gitcode mcpp-res-1); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
    },

    mcpp = {
        language      = "c++23",
        import_std    = false,
        c_standard    = "gnu11",
        license_files = { "*/COPYING" },
        generated_files = {
            ["mcpp_generated/private/config.h"] =
[==[
/* compat.libbsd: what configure answers on glibc and musl. */
#ifndef MCPP_LIBBSD_CONFIG_H
#define MCPP_LIBBSD_CONFIG_H

#define _GNU_SOURCE 1
#define _DEFAULT_SOURCE 1
#include <features.h>

#define HAVE_ASPRINTF 1
#define HAVE_CLEARENV 1
#define HAVE_DECL_ENVIRON 1
#define HAVE_DIRENT_H 1
#define HAVE_DIRFD 1
#define HAVE_FLOCK 1
#define HAVE_FOPENCOOKIE 1
#define HAVE_GETAUXVAL 1
#define HAVE_GETENTROPY 1
#define HAVE_GETLINE 1
#define HAVE_GRP_H 1
#define HAVE_OPEN_MEMSTREAM 1
#define HAVE_PROGRAM_INVOCATION_SHORT_NAME 1
#define HAVE_PWD_H 1
#define HAVE_STDIO_EXT_H 1
#define HAVE_SYSCONF 1
#define HAVE_TYPEOF 1
#define HAVE_UNISTD_H 1
#define HAVE_VASPRINTF 1
#define HAVE___FPURGE 1
#define HAVE___PROGNAME 1
#ifdef __GLIBC__
#define HAVE___REGISTER_ATFORK 1
#endif

/* timeconv.c: time_t has 64 bits on the 64-bit targets, and the functions under their plain names are the 64-bit ones. */
#ifdef __LP64__
#define LIBBSD_SYS_TIME_BITS 64
#define LIBBSD_SYS_HAS_TIME64 1
#else
#define LIBBSD_SYS_TIME_BITS 32
#define LIBBSD_SYS_HAS_TIME64 0
#endif

/* The library is static and has no version script: local-link.h's symbol versions, replaced. */
#define LIBBSD_LOCAL_LINK_H
#define libbsd_link_warning(symbol, msg) \
	static const char libbsd_emit_link_warning_##symbol[] \
		__attribute__((__used__, __section__(".gnu.warning." #symbol))) = msg
#define libbsd_strong_alias(symbol, alias) \
	extern __typeof__(symbol) alias __attribute__((__alias__(#symbol)))
#define libbsd_symver_default(symbol, alias, version) libbsd_strong_alias(symbol, alias)
#define libbsd_symver_variant(symbol, alias, version) extern __typeof__(symbol) symbol

#endif
]==],
            ["mcpp_generated/public/bsd/nlist.h"] = [==[
/* <bsd/nlist.h>: upstream's, with libbsd's own symbol for nlist, which elfutils' libelf has too. */
#pragma redefine_extname nlist libbsd_nlist
#include "../../../libbsd-0.12.2/include/bsd/nlist.h"
]==],
            ["mcpp_generated/private/glibc_functions.h"] = [==[
#ifndef MCPP_LIBBSD_GLIBC_FUNCTIONS_H
#define MCPP_LIBBSD_GLIBC_FUNCTIONS_H
/* elfutils' libelf has an nlist too, over another struct nlist: libbsd's keeps its own symbol (<bsd/nlist.h>). */
#pragma redefine_extname nlist libbsd_nlist
/* The functions a newer glibc has itself are left to glibc: a second definition in the program would take its place,
   for the C library and every shared library too. libbsd's copies are built under other names, which nothing calls.
   (<bsd/...> does not declare them where glibc does.) */
#ifdef __GLIBC_PREREQ
#if __GLIBC_PREREQ(2, 25)
#define explicit_bzero libbsd_unused_explicit_bzero
#endif
#if __GLIBC_PREREQ(2, 26)
#define reallocarray libbsd_unused_reallocarray
#endif
#if __GLIBC_PREREQ(2, 34)
#define closefrom libbsd_unused_closefrom
#endif
#if __GLIBC_PREREQ(2, 36)
#define arc4random libbsd_unused_arc4random
#define arc4random_buf libbsd_unused_arc4random_buf
#define arc4random_uniform libbsd_unused_arc4random_uniform
#endif
#if __GLIBC_PREREQ(2, 38)
#define strlcpy libbsd_unused_strlcpy
#define strlcat libbsd_unused_strlcat
#define wcslcpy libbsd_unused_wcslcpy
#define wcslcat libbsd_unused_wcslcat
#endif
#endif

#endif
]==],
        },
        include_dirs         = { "mcpp_generated/public", "*/include", "*/include/bsd", "mcpp_generated/private" },
        private_include_dirs = { "*/include/bsd", "mcpp_generated/private" },
        cflags = {
            "-include", "config.h", "-include", "glibc_functions.h",
            "-DLIBBSD_OVERLAY", "-DLIBBSD_DISABLE_DEPRECATED", "-D__REENTRANT",
        },
        sources = {
            "*/src/arc4random.c",
            "*/src/arc4random_uniform.c",
            "*/src/bsd_getopt.c",
            "*/src/closefrom.c",
            "*/src/dehumanize_number.c",
            "*/src/errc.c",
            "*/src/expand_number.c",
            "*/src/explicit_bzero.c",
            "*/src/fgetln.c",
            "*/src/fgetwln.c",
            "*/src/flopen.c",
            "*/src/fmtcheck.c",
            "*/src/fparseln.c",
            "*/src/fpurge.c",
            "*/src/freezero.c",
            "*/src/funopen.c",
            "*/src/getbsize.c",
            "*/src/getpeereid.c",
            "*/src/heapsort.c",
            "*/src/humanize_number.c",
            "*/src/merge.c",
            "*/src/nlist.c",
            "*/src/pidfile.c",
            "*/src/progname.c",
            "*/src/pwcache.c",
            "*/src/radixsort.c",
            "*/src/readpassphrase.c",
            "*/src/reallocarray.c",
            "*/src/reallocf.c",
            "*/src/recallocarray.c",
            "*/src/setmode.c",
            "*/src/setproctitle.c",
            "*/src/stringlist.c",
            "*/src/strlcat.c",
            "*/src/strlcpy.c",
            "*/src/strmode.c",
            "*/src/strnstr.c",
            "*/src/strtoi.c",
            "*/src/strtonum.c",
            "*/src/strtou.c",
            "*/src/timeconv.c",
            "*/src/unvis.c",
            "*/src/vis.c",
            "*/src/wcslcat.c",
            "*/src/wcslcpy.c",
        },
        -- inet_net_pton is the one of upstream's sources left out: glibc's libresolv has it too, and two
        -- definitions of a name in one program are an error of mcpp --strict. A caller gets libresolv's.
        ldflags = { "-lresolv" },
        targets = { bsd = { kind = "lib" } },
        deps    = { ["compat.libmd"] = "^1.3.0" },
    },
}
