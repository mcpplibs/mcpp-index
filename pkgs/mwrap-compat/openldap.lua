-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.openldap — the client libraries of OpenLDAP 2.6.16 (the long-term support line), libldap and liblber
-- (OLDAP-2.8), in one static library. SASL binds by compat.cyrus-sasl, TLS by compat.openssl; connectionless LDAP
-- (CLDAP) off, as upstream's default. The configuration headers are what upstream's configure writes on Linux and
-- macOS; the paths are those of upstream's default prefix (ldap.conf in /usr/local/etc/openldap). No server (slapd).
-- No Windows release: upstream builds Windows with its configure under MinGW only.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "openldap",
    description = "OpenLDAP client libraries, libldap and liblber, with SASL and OpenSSL TLS (static)",
    licenses    = { "OLDAP-2.8" },
    repo        = "https://git.openldap.org/openldap/openldap",
    type        = "package",

    xpm = {
        linux = {
            ["2.6.16"] = {
                url    = {
                    GLOBAL = "https://www.openldap.org/software/download/OpenLDAP/openldap-release/openldap-2.6.16.tgz",
                    CN     = "https://gitcode.com/mcpp-res/openldap/releases/download/2.6.16/openldap-2.6.16.tgz",
                },
                sha256 = "8d8452bc3f56aa7a392c62dd377733f83d1314eed6c52fe44028439a3bb4df18",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx = { ref = "linux" },
    },

    mcpp = {
        language        = "c++23",
        import_std      = false,
        c_standard      = "gnu11",
        license_files   = { "*/LICENSE", "*/COPYRIGHT" },
        -- A consumer sees <ldap.h>, <lber.h>, <ldif.h>, <ldap_schema.h>; portable.h and ldap_config.h are the
        -- library's own.
        include_dirs    = { "*/include", "mcpp_generated/public", "mcpp_generated/private", "*/libraries/libldap",
                            "*/libraries/liblber" },
        private_include_dirs = { "mcpp_generated/private", "*/libraries/libldap", "*/libraries/liblber" },
        generated_files = {
            ["mcpp_generated/private/portable.h"] = [==[
/* <portable.h>, which upstream's configure writes: what it finds on Linux, with what differs on macOS decided by the
 * preprocessor. Cyrus SASL and TLS by OpenSSL are on; connectionless LDAP (CLDAP) is off, as upstream's default. */
#ifndef _LDAP_PORTABLE_H
#define _LDAP_PORTABLE_H

#define REENTRANT 1
#define _REENTRANT 1
#define THREADSAFE 1
#define _THREADSAFE 1
#define THREAD_SAFE 1
#define _THREAD_SAFE 1
#define CTIME_R_NARGS 2
#define GWINSZ_IN_SYS_IOCTL 1
#define HAVE_ARPA_INET_H 1
#define HAVE_ARPA_NAMESER_H 1
#define HAVE_ASSERT_H 1
#define HAVE_BCOPY 1
#define HAVE_CHROOT 1
#define HAVE_CLOCK_GETTIME 1
#define HAVE_CTIME_R 1
#define HAVE_DIRENT_H 1
#define HAVE_DLFCN_H 1
#define HAVE_ENDGRENT 1
#define HAVE_ENDPWENT 1
#define HAVE_ERRNO_H 1
#define HAVE_FCNTL 1
#define HAVE_FCNTL_H 1
#define HAVE_FLOCK 1
#define HAVE_FMEMOPEN 1
#define HAVE_FSTAT 1
#define HAVE_GAI_STRERROR 1
#define HAVE_GETADDRINFO 1
#define HAVE_GETDTABLESIZE 1
#define HAVE_GETEUID 1
#define HAVE_GETGRGID 1
#define HAVE_GETHOSTNAME 1
#define HAVE_GETNAMEINFO 1
#define HAVE_GETOPT 1
#define HAVE_GETOPT_H 1
#define HAVE_GETPWNAM 1
#define HAVE_GETPWUID 1
#define HAVE_GETTIMEOFDAY 1
#define HAVE_GMTIME_R 1
#define HAVE_GRP_H 1
#define HAVE_HSTRERROR 1
#define HAVE_INET_ATON 1
#define HAVE_INET_NTOP 1
#define HAVE_INITGROUPS 1
#define HAVE_INTTYPES_H 1
#define HAVE_IOCTL 1
#define HAVE_LIMITS_H 1
#define HAVE_LOCALE_H 1
#define HAVE_LOCALTIME_R 1
#define HAVE_LOCKF 1
#define HAVE_LONG_LONG 1
#define HAVE_MEMCPY 1
#define HAVE_MEMMOVE 1
#define HAVE_MEMORY_H 1
#define HAVE_MKSTEMP 1
#define HAVE_MKTEMP 1
#define HAVE_NETINET_TCP_H 1
#define HAVE_OPENSSL 1
#define HAVE_OPENSSL_SSL_H 1
#define HAVE_PIPE 1
#define HAVE_POLL 1
#define HAVE_POLL_H 1
#define HAVE_PTHREADS 10
#define HAVE_PTHREAD_DETACH 1
#define HAVE_PTHREAD_H 1
#define HAVE_PTHREAD_KILL 1
#define HAVE_PTHREAD_RWLOCK_DESTROY 1
#define HAVE_PTRDIFF_T 1
#define HAVE_PWD_H 1
#define HAVE_READ 1
#define HAVE_RECV 1
#define HAVE_RECVFROM 1
#define HAVE_REGEX_H 1
#define HAVE_RESOLV_H 1
#define HAVE_RES_QUERY 1
#define HAVE_SCHED_H 1
#define HAVE_SCHED_YIELD 1
#define HAVE_SEND 1
#define HAVE_SENDMSG 1
#define HAVE_SENDTO 1
#define HAVE_SETEGID 1
#define HAVE_SETEUID 1
#define HAVE_SETGID 1
#define HAVE_SETSID 1
#define HAVE_SETUID 1
#define HAVE_SGTTY_H 1
#define HAVE_SIGACTION 1
#define HAVE_SIGNAL 1
#define HAVE_SIGSET 1
#define HAVE_SNPRINTF 1
#define HAVE_STDDEF_H 1
#define HAVE_STDINT_H 1
#define HAVE_STDIO_H 1
#define HAVE_STDLIB_H 1
#define HAVE_STRDUP 1
#define HAVE_STRERROR 1
#define HAVE_STRERROR_R 1
#define HAVE_STRFTIME 1
#define HAVE_STRINGS_H 1
#define HAVE_STRING_H 1
#define HAVE_STRPBRK 1
#define HAVE_STRRCHR 1
#define HAVE_STRSEP 1
#define HAVE_STRSPN 1
#define HAVE_STRSTR 1
#define HAVE_STRTOL 1
#define HAVE_STRTOLL 1
#define HAVE_STRTOQ 1
#define HAVE_STRTOUL 1
#define HAVE_STRTOULL 1
#define HAVE_STRTOUQ 1
#define HAVE_STRUCT_MSGHDR_MSG_CONTROL 1
#define HAVE_STRUCT_PASSWD_PW_GECOS 1
#define HAVE_STRUCT_PASSWD_PW_PASSWD 1
#define HAVE_STRUCT_STAT_ST_BLKSIZE 1
#define HAVE_SYSCONF 1
#define HAVE_SYSEXITS_H 1
#define HAVE_SYSLOG_H 1
#define HAVE_SYS_ERRNO_H 1
#define HAVE_SYS_FILE_H 1
#define HAVE_SYS_IOCTL_H 1
#define HAVE_SYS_PARAM_H 1
#define HAVE_SYS_POLL_H 1
#define HAVE_SYS_RESOURCE_H 1
#define HAVE_SYS_SELECT_H 1
#define HAVE_SYS_SOCKET_H 1
#define HAVE_SYS_STAT_H 1
#define HAVE_SYS_SYSLOG_H 1
#define HAVE_SYS_TIME_H 1
#define HAVE_SYS_TYPES_H 1
#define HAVE_SYS_UIO_H 1
#define HAVE_SYS_UN_H 1
#define HAVE_SYS_WAIT_H 1
#define HAVE_TERMIOS_H 1
#define HAVE_TLS 1
#define HAVE_UNISTD_H 1
#define HAVE_UTIME_H 1
#define HAVE_VPRINTF 1
#define HAVE_VSNPRINTF 1
#define HAVE_WAITPID 1
#define HAVE_WRITE 1
#define HAVE_YIELDING_SELECT 1
#define LBER_INT_T int
#define LBER_LEN_T long
#define LBER_SOCKET_T int
#define LBER_TAG_T long
#define LDAP_API_FEATURE_X_OPENLDAP_REENTRANT 1
#define LDAP_API_FEATURE_X_OPENLDAP_THREAD_SAFE 1
#define LDAP_DEBUG 1
#define LDAP_PF_INET6 1
#define LDAP_PF_LOCAL 1
#define LDAP_SYSLOG 1
#define LDAP_VENDOR_VERSION 20616
#define LDAP_VENDOR_VERSION_MAJOR 2
#define LDAP_VENDOR_VERSION_MINOR 6
#define LDAP_VENDOR_VERSION_PATCH 16
#define OPENLDAP_PACKAGE "OpenLDAP"
#define OPENLDAP_VERSION "2.6.16"
#define PACKAGE_BUGREPORT ""
#define PACKAGE_NAME ""
#define PACKAGE_STRING ""
#define PACKAGE_TARNAME ""
#define PACKAGE_URL ""
#define PACKAGE_VERSION ""
#define SELECT_TYPE_ARG1 int
#define SELECT_TYPE_ARG234 (fd_set *)
#define SELECT_TYPE_ARG5 (struct timeval *)
#define SIZEOF_INT 4
#define SIZEOF_LONG 8
#define SIZEOF_LONG_LONG 8
#define SIZEOF_SHORT 2
#define SIZEOF_WCHAR_T 4
#define STDC_HEADERS 1
#define URANDOM_DEVICE "/dev/urandom"
#define USE_MP_LONG_LONG 1
#define ber_socklen_t socklen_t
#define HAVE_CYRUS_SASL 1
#define HAVE_SASL_SASL_H 1
#define HAVE_SASL_VERSION 1
#define RETSIGTYPE void
#define LDAP_NEEDS_PROTOTYPES 1
#ifdef __linux__
#define GETHOSTBYADDR_R_NARGS 8
#define GETHOSTBYNAME_R_NARGS 6
#define HAVE_BITS_TYPES_H 1
#define HAVE_CRYPT_H 1
#define HAVE_EPOLL 1
#define HAVE_GETHOSTBYADDR_R 1
#define HAVE_GETHOSTBYNAME_R 1
#define HAVE_GETSPNAM 1
#define HAVE_MALLOC_H 1
#define HAVE_MEMRCHR 1
#define HAVE_PTHREAD_GETCONCURRENCY 1
#define HAVE_PTHREAD_SETCONCURRENCY 1
#define HAVE_SHADOW_H 1
#define HAVE_SYS_EPOLL_H 1
#define HAVE_WAIT4 1
#else
#define HAVE_SYS_FILIO_H 1
#define HAVE_GETPEEREID 1
#endif

#ifdef HAVE_STDDEF_H
#include <stddef.h>
#endif

#include "ac/fdset.h"

#include "ldap_cdefs.h"
#include "ldap_features.h"

#include "ac/assert.h"
#include "ac/localize.h"

#endif /* _LDAP_PORTABLE_H */
]==],
            ["mcpp_generated/private/ldap_config.h"] = [==[
/* Generated from ../../../src/openldap/openldap-2.6.16/include/ldap_config.hin on Wed Dec 23 08:29:57 PM JST 2026 */
/* $OpenLDAP$ */
/* This work is part of OpenLDAP Software <http://www.openldap.org/>.
 *
 * Copyright 1998-2026 The OpenLDAP Foundation.
 * All rights reserved.
 *
 * Redistribution and use in source and binary forms, with or without
 * modification, are permitted only as authorized by the OpenLDAP
 * Public License.
 *
 * A copy of this license is available in file LICENSE in the
 * top-level directory of the distribution or, alternatively, at
 * <http://www.OpenLDAP.org/license.html>.
 */

/*
 * This file works in conjunction with OpenLDAP configure system.
 * If you do no like the values below, adjust your configure options.
 */

#ifndef _LDAP_CONFIG_H
#define _LDAP_CONFIG_H

/* directory separator */
#ifndef LDAP_DIRSEP
#ifndef _WIN32
#define LDAP_DIRSEP "/"
#else
#define LDAP_DIRSEP "\\"
#endif
#endif

/* directory for temporary files */
#if defined(_WIN32)
# define LDAP_TMPDIR "C:\\."	/* we don't have much of a choice */
#elif defined( _P_tmpdir )
# define LDAP_TMPDIR _P_tmpdir
#elif defined( P_tmpdir )
# define LDAP_TMPDIR P_tmpdir
#elif defined( _PATH_TMPDIR )
# define LDAP_TMPDIR _PATH_TMPDIR
#else
# define LDAP_TMPDIR LDAP_DIRSEP "tmp"
#endif

/* directories */
#ifndef LDAP_BINDIR
#define LDAP_BINDIR			"/usr/local/bin"
#endif
#ifndef LDAP_SBINDIR
#define LDAP_SBINDIR		"/usr/local/sbin"
#endif
#ifndef LDAP_DATADIR
#define LDAP_DATADIR		"/usr/local/share/openldap"
#endif
#ifndef LDAP_SYSCONFDIR
#define LDAP_SYSCONFDIR		"/usr/local/etc/openldap"
#endif
#ifndef LDAP_LIBEXECDIR
#define LDAP_LIBEXECDIR		"/usr/local/libexec"
#endif
#ifndef LDAP_MODULEDIR
#define LDAP_MODULEDIR		"/usr/local/libexec/openldap"
#endif
#ifndef LDAP_RUNDIR
#define LDAP_RUNDIR			"/usr/local/var"
#endif
#ifndef LDAP_LOCALEDIR
#define LDAP_LOCALEDIR		""
#endif


#endif /* _LDAP_CONFIG_H */
]==],
            ["mcpp_generated/public/ldap_features.h"] = [==[
/* include/ldap_features.h.  Generated from ldap_features.hin by configure.  */
/* $OpenLDAP$ */
/* This work is part of OpenLDAP Software <http://www.openldap.org/>.
 *
 * Copyright 1998-2026 The OpenLDAP Foundation.
 * All rights reserved.
 *
 * Redistribution and use in source and binary forms, with or without
 * modification, are permitted only as authorized by the OpenLDAP
 * Public License.
 *
 * A copy of this license is available in file LICENSE in the
 * top-level directory of the distribution or, alternatively, at
 * <http://www.OpenLDAP.org/license.html>.
 */

/* 
 * LDAP Features
 */

#ifndef _LDAP_FEATURES_H
#define _LDAP_FEATURES_H 1

/* OpenLDAP API version macros */
#define LDAP_VENDOR_VERSION 20616
#define LDAP_VENDOR_VERSION_MAJOR 2
#define LDAP_VENDOR_VERSION_MINOR 6
#define LDAP_VENDOR_VERSION_PATCH 16

/*
** WORK IN PROGRESS!
**
** OpenLDAP reentrancy/thread-safeness should be dynamically
** checked using ldap_get_option().
**
** If built with thread support, the -lldap implementation is:
**		LDAP_API_FEATURE_THREAD_SAFE (basic thread safety)
**		LDAP_API_FEATURE_SESSION_THREAD_SAFE
**		LDAP_API_FEATURE_OPERATION_THREAD_SAFE
**
** The preprocessor flag LDAP_API_FEATURE_X_OPENLDAP_THREAD_SAFE
** can be used to determine if -lldap is thread safe at compile
** time.
**
*/

/* is -lldap reentrant or not */
#define LDAP_API_FEATURE_X_OPENLDAP_REENTRANT 1

/* is -lldap thread safe or not */
#define LDAP_API_FEATURE_X_OPENLDAP_THREAD_SAFE 1

/* LDAP v2 Referrals */
/* #undef LDAP_API_FEATURE_X_OPENLDAP_V2_REFERRALS */

#endif /* LDAP_FEATURES */
]==],
            ["mcpp_generated/public/lber_types.h"] = [==[
/* include/lber_types.h.  Generated from lber_types.hin by configure.  */
/* $OpenLDAP$ */
/* This work is part of OpenLDAP Software <http://www.openldap.org/>.
 *
 * Copyright 1998-2026 The OpenLDAP Foundation.
 * All rights reserved.
 *
 * Redistribution and use in source and binary forms, with or without
 * modification, are permitted only as authorized by the OpenLDAP
 * Public License.
 *
 * A copy of this license is available in file LICENSE in the
 * top-level directory of the distribution or, alternatively, at
 * <http://www.OpenLDAP.org/license.html>.
 */

/*
 * LBER types
 */

#ifndef _LBER_TYPES_H
#define _LBER_TYPES_H

#include <ldap_cdefs.h>

LDAP_BEGIN_DECL

/* LBER boolean, enum, integers (32 bits or larger) */
#define LBER_INT_T int

/* LBER tags (32 bits or larger) */
#define LBER_TAG_T long

/* LBER socket descriptor */
#define LBER_SOCKET_T int

/* LBER lengths (32 bits or larger) */
#define LBER_LEN_T long

/* ------------------------------------------------------------ */

/* booleans, enumerations, and integers */
typedef LBER_INT_T ber_int_t;

/* signed and unsigned versions */
typedef signed LBER_INT_T ber_sint_t;
typedef unsigned LBER_INT_T ber_uint_t;

/* tags */
typedef unsigned LBER_TAG_T ber_tag_t;

/* "socket" descriptors */
typedef LBER_SOCKET_T ber_socket_t;

/* lengths */
typedef unsigned LBER_LEN_T ber_len_t;

/* signed lengths */
typedef signed LBER_LEN_T ber_slen_t;

LDAP_END_DECL

#endif /* _LBER_TYPES_H */
]==],
        },
        sources         = {
            "*/libraries/liblber/assert.c",
            "*/libraries/liblber/decode.c",
            "*/libraries/liblber/encode.c",
            "*/libraries/liblber/io.c",
            "*/libraries/liblber/bprint.c",
            "*/libraries/liblber/debug.c",
            "*/libraries/liblber/memory.c",
            "*/libraries/liblber/options.c",
            "*/libraries/liblber/sockbuf.c",
            "*/libraries/liblber/stdio.c",
            "*/libraries/libldap/bind.c",
            "*/libraries/libldap/open.c",
            "*/libraries/libldap/result.c",
            "*/libraries/libldap/error.c",
            "*/libraries/libldap/compare.c",
            "*/libraries/libldap/search.c",
            "*/libraries/libldap/controls.c",
            "*/libraries/libldap/messages.c",
            "*/libraries/libldap/references.c",
            "*/libraries/libldap/extended.c",
            "*/libraries/libldap/cyrus.c",
            "*/libraries/libldap/modify.c",
            "*/libraries/libldap/add.c",
            "*/libraries/libldap/modrdn.c",
            "*/libraries/libldap/delete.c",
            "*/libraries/libldap/abandon.c",
            "*/libraries/libldap/sasl.c",
            "*/libraries/libldap/sbind.c",
            "*/libraries/libldap/unbind.c",
            "*/libraries/libldap/cancel.c",
            "*/libraries/libldap/filter.c",
            "*/libraries/libldap/free.c",
            "*/libraries/libldap/sort.c",
            "*/libraries/libldap/passwd.c",
            "*/libraries/libldap/whoami.c",
            "*/libraries/libldap/vc.c",
            "*/libraries/libldap/getdn.c",
            "*/libraries/libldap/getentry.c",
            "*/libraries/libldap/getattr.c",
            "*/libraries/libldap/getvalues.c",
            "*/libraries/libldap/addentry.c",
            "*/libraries/libldap/request.c",
            "*/libraries/libldap/os-ip.c",
            "*/libraries/libldap/url.c",
            "*/libraries/libldap/pagectrl.c",
            "*/libraries/libldap/sortctrl.c",
            "*/libraries/libldap/vlvctrl.c",
            "*/libraries/libldap/init.c",
            "*/libraries/libldap/options.c",
            "*/libraries/libldap/print.c",
            "*/libraries/libldap/string.c",
            "*/libraries/libldap/util-int.c",
            "*/libraries/libldap/schema.c",
            "*/libraries/libldap/charray.c",
            "*/libraries/libldap/os-local.c",
            "*/libraries/libldap/dnssrv.c",
            "*/libraries/libldap/utf-8.c",
            "*/libraries/libldap/utf-8-conv.c",
            "*/libraries/libldap/tls2.c",
            "*/libraries/libldap/tls_o.c",
            "*/libraries/libldap/tls_g.c",
            "*/libraries/libldap/turn.c",
            "*/libraries/libldap/ppolicy.c",
            "*/libraries/libldap/dds.c",
            "*/libraries/libldap/txn.c",
            "*/libraries/libldap/ldap_sync.c",
            "*/libraries/libldap/stctrl.c",
            "*/libraries/libldap/assertion.c",
            "*/libraries/libldap/deref.c",
            "*/libraries/libldap/ldifutil.c",
            "*/libraries/libldap/ldif.c",
            "*/libraries/libldap/fetch.c",
            "*/libraries/libldap/lbase64.c",
            "*/libraries/libldap/msctrl.c",
            "*/libraries/libldap/psearchctrl.c",
            "*/libraries/libldap/threads.c",
            "*/libraries/libldap/rdwr.c",
            "*/libraries/libldap/tpool.c",
            "*/libraries/libldap/rq.c",
            "*/libraries/libldap/thr_posix.c",
            "*/libraries/libldap/thr_thr.c",
            "*/libraries/libldap/thr_nt.c",
            "*/libraries/libldap/thr_pth.c",
            "*/libraries/libldap/thr_debug.c",
            "*/libraries/libldap/account_usability.c",
            "*/libraries/libldap/avl.c",
            "*/libraries/libldap/tavl.c",
            "*/libraries/liblutil/entropy.c",
            "*/libraries/liblutil/utils.c",
            "*/libraries/liblutil/uuid.c",
        },
        deps            = { ["compat.cyrus-sasl"] = "^2.1.28", ["compat.openssl"] = "~3.5.9" },
        targets         = { ldap = { kind = "lib" } },
        linux           = {
            cflags  = { "-D_GNU_SOURCE" },
            ldflags = { "-lpthread", "-lresolv" },
        },
        macosx          = {
            cflags  = { "-D_DARWIN_C_SOURCE" },
            ldflags = { "-lresolv" },
        },
    },
}
