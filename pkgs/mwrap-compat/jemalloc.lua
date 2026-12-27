-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- compat.jemalloc -- jemalloc 5.4.0, the general-purpose allocator (BSD-2-Clause), built as a static library with
-- upstream's je_ prefix: the program's malloc and free are NOT replaced, and jemalloc is what je_malloc allocates.
-- Every global symbol is prefixed (private_namespace.h). No operator new replacement (src/jemalloc_cpp.cpp is not
-- compiled) and no macOS malloc zone (src/zone.c is not compiled).
--
-- The headers are those upstream's configure wrote on Linux x86_64 with --with-jemalloc-prefix=je_ --disable-cxx,
-- with its decisions for arm64 and Darwin written back as preprocessor lines: page size 4 KiB on x86_64, 64 KiB on
-- arm64 Linux, 16 KiB on arm64 macOS. No profiling. There is no Windows release: upstream builds Windows from a
-- configure run under MSYS2 and Visual Studio projects, whose configuration is not written here.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "jemalloc",
    description = "jemalloc: general-purpose memory allocator with the je_ prefix (static)",
    licenses    = { "BSD-2-Clause" },
    repo        = "https://github.com/jemalloc/jemalloc",
    type        = "package",

    xpm = {
        linux = {
            ["5.4.0"] = {
                url    = {
                    GLOBAL = "https://github.com/jemalloc/jemalloc/releases/download/5.4.0/jemalloc-5.4.0.tar.bz2",
                    CN     = "https://gitcode.com/mcpp-res/jemalloc/releases/download/5.4.0/jemalloc-5.4.0.tar.bz2",
                },
                sha256 = "200776fac271093e7c2f21edd6d62657ecd2be578d9328633f2a86bfa6ef4f1d",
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
        license_files   = { "*/COPYING" },
        generated_files = {
            ["mcpp_generated/public/jemalloc/jemalloc.h"] = [==[
#ifndef JEMALLOC_H_
#define JEMALLOC_H_
#if defined(__linux__)
#include <features.h>
#endif
#pragma GCC system_header

#define JEMALLOC_HAVE_ATTR

#define JEMALLOC_HAVE_ATTR_ALLOC_SIZE

#define JEMALLOC_HAVE_ATTR_FORMAT_ARG

#if !defined(__APPLE__)
#define JEMALLOC_HAVE_ATTR_FORMAT_GNU_PRINTF
#endif

#define JEMALLOC_HAVE_ATTR_FORMAT_PRINTF

#define JEMALLOC_HAVE_ATTR_FALLTHROUGH

#define JEMALLOC_HAVE_ATTR_COLD

#define JEMALLOC_HAVE_ATTR_DEPRECATED

#if !defined(__APPLE__)
#define JEMALLOC_OVERRIDE_MEMALIGN
#endif
#define JEMALLOC_OVERRIDE_VALLOC
#if !defined(__APPLE__)
#define JEMALLOC_OVERRIDE_PVALLOC
#endif

#define JEMALLOC_USABLE_SIZE_CONST

#if defined(__GLIBC__)
#define JEMALLOC_USE_CXX_THROW
#endif

#define JEMALLOC_CONFIG_ENV
#define JEMALLOC_CONFIG_FILE

#ifndef JEMALLOC_INFALLIBLE_NEW
#  define JEMALLOC_INFALLIBLE_NEW 0
#endif

#ifdef _MSC_VER
#  ifdef _WIN64
#    define LG_SIZEOF_PTR_WIN 3
#  else
#    define LG_SIZEOF_PTR_WIN 2
#  endif
#endif

#define LG_SIZEOF_PTR 3

#ifndef JEMALLOC_NO_RENAME
#  define je_aligned_alloc je_aligned_alloc
#  define je_calloc je_calloc
#  define je_dallocx je_dallocx
#  define je_free je_free
#  define je_free_sized je_free_sized
#  define je_free_aligned_sized je_free_aligned_sized
#  define je_mallctl je_mallctl
#  define je_mallctlbymib je_mallctlbymib
#  define je_mallctlnametomib je_mallctlnametomib
#  define je_malloc je_malloc
#  define je_malloc_conf je_malloc_conf
#  define je_malloc_conf_2_conf_harder je_malloc_conf_2_conf_harder
#  define je_malloc_message je_malloc_message
#  define je_malloc_stats_print je_malloc_stats_print
#  define je_malloc_usable_size je_malloc_usable_size
#  define je_mallocx je_mallocx
#  define je_smallocx_7a34f18502e7b222724097cdcd499b437d189acc je_smallocx_7a34f18502e7b222724097cdcd499b437d189acc
#  define je_nallocx je_nallocx
#  define je_posix_memalign je_posix_memalign
#  define je_rallocx je_rallocx
#  define je_realloc je_realloc
#  define je_sallocx je_sallocx
#  define je_sdallocx je_sdallocx
#  define je_xallocx je_xallocx
#  define je_memalign je_memalign
#  define je_valloc je_valloc
#  define je_pvalloc je_pvalloc
#endif

#include <stdlib.h>
#include <stdbool.h>
#include <stdint.h>
#include <limits.h>
#include <strings.h>

#define JEMALLOC_VERSION "5.4.0-0-g7a34f18502e7b222724097cdcd499b437d189acc"
#define JEMALLOC_VERSION_MAJOR 5
#define JEMALLOC_VERSION_MINOR 4
#define JEMALLOC_VERSION_BUGFIX 0
#define JEMALLOC_VERSION_NREV 0
#define JEMALLOC_VERSION_GID "7a34f18502e7b222724097cdcd499b437d189acc"
#define JEMALLOC_VERSION_GID_IDENT 7a34f18502e7b222724097cdcd499b437d189acc

#define MALLOCX_LG_ALIGN(la)	((int)(la))
#if LG_SIZEOF_PTR == 2
#  define MALLOCX_ALIGN(a)	((int)(ffs((int)(a))-1))
#else
#  define MALLOCX_ALIGN(a)						\
     ((int)(((size_t)(a) < (size_t)INT_MAX) ? ffs((int)(a))-1 :	\
     ffs((int)(((size_t)(a))>>32))+31))
#endif
#define MALLOCX_ZERO	((int)0x40)

#define MALLOCX_TCACHE(tc)	((int)(((tc)+2) << 8))
#define MALLOCX_TCACHE_NONE	MALLOCX_TCACHE(-1)

#define MALLOCX_ARENA(a)	((((int)(a))+1) << 20)

#define MALLCTL_ARENAS_ALL	4096

#define MALLCTL_ARENAS_DESTROYED	4097

#if defined(__cplusplus) && defined(JEMALLOC_USE_CXX_THROW)
#  define JEMALLOC_CXX_THROW noexcept (true)
#else
#  define JEMALLOC_CXX_THROW
#endif

#if defined(_MSC_VER)
#  define JEMALLOC_ATTR(s)
#  define JEMALLOC_ALIGNED(s) __declspec(align(s))
#  define JEMALLOC_ALLOC_SIZE(s)
#  define JEMALLOC_ALLOC_SIZE2(s1, s2)
#  ifndef JEMALLOC_EXPORT
#    ifdef DLLEXPORT
#      define JEMALLOC_EXPORT __declspec(dllexport)
#    else
#      define JEMALLOC_EXPORT __declspec(dllimport)
#    endif
#  endif
#  define JEMALLOC_FORMAT_ARG(i)
#  define JEMALLOC_FORMAT_PRINTF(s, i)
#  define JEMALLOC_FALLTHROUGH
#  define JEMALLOC_NOINLINE __declspec(noinline)
#  ifdef __cplusplus
#    define JEMALLOC_NOTHROW __declspec(nothrow)
#  else
#    define JEMALLOC_NOTHROW
#  endif
#  define JEMALLOC_SECTION(s) __declspec(allocate(s))
#  define JEMALLOC_RESTRICT_RETURN __declspec(restrict)
#  if _MSC_VER >= 1900 && !defined(__EDG__)
#    define JEMALLOC_ALLOCATOR __declspec(allocator)
#  else
#    define JEMALLOC_ALLOCATOR
#  endif
#  define JEMALLOC_COLD
#  define JEMALLOC_WARN_ON_USAGE(warning_message)
#elif defined(JEMALLOC_HAVE_ATTR)
#  define JEMALLOC_ATTR(s) __attribute__((s))
#  define JEMALLOC_ALIGNED(s) JEMALLOC_ATTR(aligned(s))
#  ifdef JEMALLOC_HAVE_ATTR_ALLOC_SIZE
#    define JEMALLOC_ALLOC_SIZE(s) JEMALLOC_ATTR(alloc_size(s))
#    define JEMALLOC_ALLOC_SIZE2(s1, s2) JEMALLOC_ATTR(alloc_size(s1, s2))
#  else
#    define JEMALLOC_ALLOC_SIZE(s)
#    define JEMALLOC_ALLOC_SIZE2(s1, s2)
#  endif
#  ifndef JEMALLOC_EXPORT
#    define JEMALLOC_EXPORT JEMALLOC_ATTR(visibility("default"))
#  endif
#  ifdef JEMALLOC_HAVE_ATTR_FORMAT_ARG
#    define JEMALLOC_FORMAT_ARG(i) JEMALLOC_ATTR(__format_arg__(3))
#  else
#    define JEMALLOC_FORMAT_ARG(i)
#  endif
#  ifdef JEMALLOC_HAVE_ATTR_FORMAT_GNU_PRINTF
#    define JEMALLOC_FORMAT_PRINTF(s, i) JEMALLOC_ATTR(format(gnu_printf, s, i))
#  elif defined(JEMALLOC_HAVE_ATTR_FORMAT_PRINTF)
#    define JEMALLOC_FORMAT_PRINTF(s, i) JEMALLOC_ATTR(format(printf, s, i))
#  else
#    define JEMALLOC_FORMAT_PRINTF(s, i)
#  endif
#  ifdef JEMALLOC_HAVE_ATTR_FALLTHROUGH
#    define JEMALLOC_FALLTHROUGH JEMALLOC_ATTR(fallthrough)
#  else
#    define JEMALLOC_FALLTHROUGH
#  endif
#  define JEMALLOC_NOINLINE JEMALLOC_ATTR(noinline)
#  define JEMALLOC_NOTHROW JEMALLOC_ATTR(nothrow)
#  define JEMALLOC_SECTION(s) JEMALLOC_ATTR(section(s))
#  define JEMALLOC_RESTRICT_RETURN
#  define JEMALLOC_ALLOCATOR
#  ifdef JEMALLOC_HAVE_ATTR_COLD
#    define JEMALLOC_COLD JEMALLOC_ATTR(__cold__)
#  else
#    define JEMALLOC_COLD
#  endif
#  ifdef JEMALLOC_HAVE_ATTR_DEPRECATED
#    define JEMALLOC_WARN_ON_USAGE(warning_message) JEMALLOC_ATTR(deprecated(warning_message))
#  else
#    define JEMALLOC_WARN_ON_USAGE(warning_message)
#  endif
#else
#  define JEMALLOC_ATTR(s)
#  define JEMALLOC_ALIGNED(s)
#  define JEMALLOC_ALLOC_SIZE(s)
#  define JEMALLOC_ALLOC_SIZE2(s1, s2)
#  define JEMALLOC_EXPORT
#  define JEMALLOC_FORMAT_PRINTF(s, i)
#  define JEMALLOC_FALLTHROUGH
#  define JEMALLOC_NOINLINE
#  define JEMALLOC_NOTHROW
#  define JEMALLOC_SECTION(s)
#  define JEMALLOC_RESTRICT_RETURN
#  define JEMALLOC_ALLOCATOR
#  define JEMALLOC_COLD
#  define JEMALLOC_WARN_ON_USAGE(warning_message)
#endif

#if (defined(__APPLE__) || defined(__FreeBSD__) || defined(__OpenBSD__) || (defined(__linux__) && !defined(__GLIBC__))) && !defined(JEMALLOC_NO_RENAME)
#  define JEMALLOC_SYS_NOTHROW
#else
#  define JEMALLOC_SYS_NOTHROW JEMALLOC_NOTHROW
#endif

#ifdef __cplusplus
extern "C" {
#endif

extern JEMALLOC_EXPORT const char	*je_malloc_conf;
extern JEMALLOC_EXPORT const char	*je_malloc_conf_2_conf_harder;
extern JEMALLOC_EXPORT void		(*je_malloc_message)(void *cbopaque,
    const char *s);

JEMALLOC_EXPORT JEMALLOC_ALLOCATOR JEMALLOC_RESTRICT_RETURN
    void JEMALLOC_SYS_NOTHROW	*je_malloc(size_t size)
    JEMALLOC_CXX_THROW JEMALLOC_ATTR(malloc) JEMALLOC_ALLOC_SIZE(1);
JEMALLOC_EXPORT JEMALLOC_ALLOCATOR JEMALLOC_RESTRICT_RETURN
    void JEMALLOC_SYS_NOTHROW	*je_calloc(size_t num, size_t size)
    JEMALLOC_CXX_THROW JEMALLOC_ATTR(malloc) JEMALLOC_ALLOC_SIZE2(1, 2);
JEMALLOC_EXPORT int JEMALLOC_SYS_NOTHROW je_posix_memalign(
    void **memptr, size_t alignment, size_t size) JEMALLOC_CXX_THROW
    JEMALLOC_ATTR(nonnull(1));
JEMALLOC_EXPORT JEMALLOC_ALLOCATOR JEMALLOC_RESTRICT_RETURN
    void JEMALLOC_SYS_NOTHROW	*je_aligned_alloc(size_t alignment,
    size_t size) JEMALLOC_CXX_THROW JEMALLOC_ATTR(malloc)
    JEMALLOC_ALLOC_SIZE(2);
JEMALLOC_EXPORT JEMALLOC_ALLOCATOR JEMALLOC_RESTRICT_RETURN
    void JEMALLOC_SYS_NOTHROW	*je_realloc(void *ptr, size_t size)
    JEMALLOC_CXX_THROW JEMALLOC_ALLOC_SIZE(2);
JEMALLOC_EXPORT void JEMALLOC_SYS_NOTHROW	je_free(void *ptr)
    JEMALLOC_CXX_THROW;
JEMALLOC_EXPORT void JEMALLOC_NOTHROW	je_free_sized(void *ptr, size_t size);
JEMALLOC_EXPORT void JEMALLOC_NOTHROW	je_free_aligned_sized(
    void *ptr, size_t alignment, size_t size);

JEMALLOC_EXPORT JEMALLOC_ALLOCATOR JEMALLOC_RESTRICT_RETURN
    void JEMALLOC_NOTHROW	*je_mallocx(size_t size, int flags)
    JEMALLOC_ATTR(malloc) JEMALLOC_ALLOC_SIZE(1);
JEMALLOC_EXPORT JEMALLOC_ALLOCATOR JEMALLOC_RESTRICT_RETURN
    void JEMALLOC_NOTHROW	*je_rallocx(void *ptr, size_t size,
    int flags) JEMALLOC_ALLOC_SIZE(2);
JEMALLOC_EXPORT size_t JEMALLOC_NOTHROW	je_xallocx(void *ptr, size_t size,
    size_t extra, int flags);
JEMALLOC_EXPORT size_t JEMALLOC_NOTHROW	je_sallocx(const void *ptr,
    int flags) JEMALLOC_ATTR(pure);
JEMALLOC_EXPORT void JEMALLOC_NOTHROW	je_dallocx(void *ptr, int flags);
JEMALLOC_EXPORT void JEMALLOC_NOTHROW	je_sdallocx(void *ptr, size_t size,
    int flags);
JEMALLOC_EXPORT size_t JEMALLOC_NOTHROW	je_nallocx(size_t size, int flags)
    JEMALLOC_ATTR(pure);

JEMALLOC_EXPORT int JEMALLOC_NOTHROW	je_mallctl(const char *name,
    void *oldp, size_t *oldlenp, void *newp, size_t newlen);
JEMALLOC_EXPORT int JEMALLOC_NOTHROW	je_mallctlnametomib(const char *name,
    size_t *mibp, size_t *miblenp);
JEMALLOC_EXPORT int JEMALLOC_NOTHROW	je_mallctlbymib(const size_t *mib,
    size_t miblen, void *oldp, size_t *oldlenp, void *newp, size_t newlen);
JEMALLOC_EXPORT void JEMALLOC_NOTHROW	je_malloc_stats_print(
    void (*write_cb)(void *, const char *), void *je_cbopaque,
    const char *opts);
JEMALLOC_EXPORT size_t JEMALLOC_NOTHROW	je_malloc_usable_size(
    JEMALLOC_USABLE_SIZE_CONST void *ptr) JEMALLOC_CXX_THROW;
#ifdef JEMALLOC_HAVE_MALLOC_SIZE
JEMALLOC_EXPORT size_t JEMALLOC_NOTHROW	je_malloc_size(
    const void *ptr);
#endif

#ifdef JEMALLOC_OVERRIDE_MEMALIGN
JEMALLOC_EXPORT JEMALLOC_ALLOCATOR JEMALLOC_RESTRICT_RETURN
    void JEMALLOC_SYS_NOTHROW	*je_memalign(size_t alignment, size_t size)
    JEMALLOC_CXX_THROW JEMALLOC_ATTR(malloc);
#endif

#ifdef JEMALLOC_OVERRIDE_VALLOC
JEMALLOC_EXPORT JEMALLOC_ALLOCATOR JEMALLOC_RESTRICT_RETURN
    void JEMALLOC_SYS_NOTHROW	*je_valloc(size_t size) JEMALLOC_CXX_THROW
    JEMALLOC_ATTR(malloc);
#endif

#ifdef JEMALLOC_OVERRIDE_PVALLOC
JEMALLOC_EXPORT JEMALLOC_ALLOCATOR JEMALLOC_RESTRICT_RETURN
    void JEMALLOC_SYS_NOTHROW	*je_pvalloc(size_t size) JEMALLOC_CXX_THROW
    JEMALLOC_ATTR(malloc);
#endif

#ifdef __cplusplus
}
#endif

#ifdef __cplusplus
extern "C" {
#endif

typedef struct extent_hooks_s extent_hooks_t;

#define EXTENT_ALLOC_FLAG_PINNED    0x1U
#define EXTENT_ALLOC_FLAG_MASK      0xFFU

typedef void *(extent_alloc_t)(extent_hooks_t *, void *, size_t, size_t, bool *,
    bool *, unsigned);

typedef bool (extent_dalloc_t)(extent_hooks_t *, void *, size_t, bool,
    unsigned);

typedef void (extent_destroy_t)(extent_hooks_t *, void *, size_t, bool,
    unsigned);

typedef bool (extent_commit_t)(extent_hooks_t *, void *, size_t, size_t, size_t,
    unsigned);

typedef bool (extent_decommit_t)(extent_hooks_t *, void *, size_t, size_t,
    size_t, unsigned);

typedef bool (extent_purge_t)(extent_hooks_t *, void *, size_t, size_t, size_t,
    unsigned);

typedef bool (extent_split_t)(extent_hooks_t *, void *, size_t, size_t, size_t,
    bool, unsigned);

typedef bool (extent_merge_t)(extent_hooks_t *, void *, size_t, void *, size_t,
    bool, unsigned);

struct extent_hooks_s {
	extent_alloc_t		*alloc;
	extent_dalloc_t		*dalloc;
	extent_destroy_t	*destroy;
	extent_commit_t		*commit;
	extent_decommit_t	*decommit;
	extent_purge_t		*purge_lazy;
	extent_purge_t		*purge_forced;
	extent_split_t		*split;
	extent_merge_t		*merge;
};

#ifdef __cplusplus
}
#endif

#ifdef JEMALLOC_MANGLE
#  ifndef JEMALLOC_NO_DEMANGLE
#    define JEMALLOC_NO_DEMANGLE
#  endif
#  define aligned_alloc je_aligned_alloc
#  define calloc je_calloc
#  define dallocx je_dallocx
#  define free je_free
#  define free_sized je_free_sized
#  define free_aligned_sized je_free_aligned_sized
#  define mallctl je_mallctl
#  define mallctlbymib je_mallctlbymib
#  define mallctlnametomib je_mallctlnametomib
#  define malloc je_malloc
#  define malloc_conf je_malloc_conf
#  define malloc_conf_2_conf_harder je_malloc_conf_2_conf_harder
#  define malloc_message je_malloc_message
#  define malloc_stats_print je_malloc_stats_print
#  define malloc_usable_size je_malloc_usable_size
#  define mallocx je_mallocx
#  define smallocx_7a34f18502e7b222724097cdcd499b437d189acc je_smallocx_7a34f18502e7b222724097cdcd499b437d189acc
#  define nallocx je_nallocx
#  define posix_memalign je_posix_memalign
#  define rallocx je_rallocx
#  define realloc je_realloc
#  define sallocx je_sallocx
#  define sdallocx je_sdallocx
#  define xallocx je_xallocx
#  define memalign je_memalign
#  define valloc je_valloc
#  define pvalloc je_pvalloc
#endif

#ifndef JEMALLOC_NO_DEMANGLE
#  undef je_aligned_alloc
#  undef je_calloc
#  undef je_dallocx
#  undef je_free
#  undef je_free_sized
#  undef je_free_aligned_sized
#  undef je_mallctl
#  undef je_mallctlbymib
#  undef je_mallctlnametomib
#  undef je_malloc
#  undef je_malloc_conf
#  undef je_malloc_conf_2_conf_harder
#  undef je_malloc_message
#  undef je_malloc_stats_print
#  undef je_malloc_usable_size
#  undef je_mallocx
#  undef je_smallocx_7a34f18502e7b222724097cdcd499b437d189acc
#  undef je_nallocx
#  undef je_posix_memalign
#  undef je_rallocx
#  undef je_realloc
#  undef je_sallocx
#  undef je_sdallocx
#  undef je_xallocx
#  undef je_memalign
#  undef je_valloc
#  undef je_pvalloc
#endif

#endif
]==],
            ["mcpp_generated/private/jemalloc/jemalloc.h"] = [==[
#include "../../public/jemalloc/jemalloc.h"
]==],
            ["mcpp_generated/private/jemalloc/internal/jemalloc_internal_defs.h"] = [==[
#ifndef JEMALLOC_INTERNAL_DEFS_H_
#define JEMALLOC_INTERNAL_DEFS_H_

#if defined(__linux__)
#include <features.h>
#endif
#if defined(__APPLE__)
#define JEMALLOC_OS_UNFAIR_LOCK
#define JEMALLOC_HAVE_ISSETUGID
#define JEMALLOC_HAVE_VM_MAKE_TAG
#endif

#define JEMALLOC_PREFIX "je_"
#define JEMALLOC_CPREFIX "JE_"

#define JEMALLOC_PRIVATE_NAMESPACE je_

#if defined(__x86_64__)
#define CPU_SPINWAIT __asm__ volatile("pause")
#else
#define CPU_SPINWAIT __asm__ volatile("isb")
#endif

#define HAVE_CPU_SPINWAIT 1

#define LG_VADDR 48

#define JEMALLOC_C11_ATOMICS

#define JEMALLOC_GCC_ATOMIC_ATOMICS

#define JEMALLOC_GCC_U8_ATOMIC_ATOMICS

#define JEMALLOC_GCC_SYNC_ATOMICS

#define JEMALLOC_GCC_U8_SYNC_ATOMICS

#define JEMALLOC_HAVE_BUILTIN_CLZ

#if defined(__linux__)
#define JEMALLOC_USE_SYSCALL
#endif

#if defined(__GLIBC__)
#define JEMALLOC_HAVE_SECURE_GETENV
#endif

#define JEMALLOC_HAVE_PTHREAD_ATFORK

#if defined(__linux__)
#define JEMALLOC_HAVE_PTHREAD_SETNAME_NP
#endif

#define JEMALLOC_HAVE_PTHREAD_GETNAME_NP

#if defined(__linux__)
#define JEMALLOC_HAVE_PTHREAD_COND_TIMEDWAIT_MONOTONIC
#endif

#if defined(__linux__)
#define JEMALLOC_HAVE_CLOCK_MONOTONIC_COARSE
#endif

#define JEMALLOC_HAVE_CLOCK_MONOTONIC

#define JEMALLOC_HAVE_CLOCK_REALTIME

#define JEMALLOC_THREADED_INIT

#if !defined(__APPLE__)
#define JEMALLOC_TLS_MODEL __attribute__((tls_model("initial-exec")))
#endif

#define JEMALLOC_STATS

#if defined(__linux__)
#define JEMALLOC_HAVE_PRCTL
#endif

#if defined(__linux__)
#define JEMALLOC_DSS
#endif

#define JEMALLOC_FILL

#if defined(__aarch64__) && defined(__APPLE__)
#define LG_PAGE 14
#elif defined(__aarch64__)
#define LG_PAGE 16
#else
#define LG_PAGE 12
#endif

#define LG_HUGEPAGE 21

#define JEMALLOC_MAPS_COALESCE

#define JEMALLOC_RETAIN

#if !defined(__APPLE__)
#define JEMALLOC_TLS
#endif

#define JEMALLOC_INTERNAL_UNREACHABLE __builtin_unreachable

#define JEMALLOC_INTERNAL_FFSLL __builtin_ffsll
#define JEMALLOC_INTERNAL_FFSL __builtin_ffsl
#define JEMALLOC_INTERNAL_FFS __builtin_ffs

#define JEMALLOC_INTERNAL_POPCOUNTL __builtin_popcountl
#define JEMALLOC_INTERNAL_POPCOUNT __builtin_popcount

#define JEMALLOC_CACHE_OBLIVIOUS

#define JEMALLOC_HAVE_MADVISE

#if defined(__linux__)
#define JEMALLOC_HAVE_MADVISE_HUGE
#endif

#if defined(__linux__)
#define JEMALLOC_HAVE_MADVISE_COLLAPSE
#endif

#define JEMALLOC_PURGE_MADVISE_FREE
#define JEMALLOC_PURGE_MADVISE_DONTNEED
#if defined(__linux__)
#define JEMALLOC_PURGE_MADVISE_DONTNEED_ZEROS
#endif

#if defined(__linux__)
#define JEMALLOC_MADVISE_DONTDUMP
#endif

#if defined(__linux__)
#define JEMALLOC_HAVE_PROCESS_MADVISE
#endif

#define JEMALLOC_HAVE_MPROTECT

#if defined(__linux__)
#define JEMALLOC_HAS_ALLOCA_H
#endif

#define JEMALLOC_HAS_RESTRICT

#define LG_SIZEOF_INT 2

#define LG_SIZEOF_LONG 3

#define LG_SIZEOF_LONG_LONG 3

#define LG_SIZEOF_INTMAX_T 3

#define JEMALLOC_HAVE_PTHREAD

#define JEMALLOC_HAVE_DLSYM

#if defined(__GLIBC__)
#define JEMALLOC_HAVE_PTHREAD_MUTEX_ADAPTIVE_NP
#endif

#if defined(__linux__)
#define JEMALLOC_HAVE_GETTID
#endif

#if defined(__linux__)
#define JEMALLOC_HAVE_SCHED_GETCPU
#endif

#if defined(__linux__)
#define JEMALLOC_HAVE_SCHED_SETAFFINITY
#endif

#if defined(__linux__)
#define JEMALLOC_HAVE_PTHREAD_SETAFFINITY_NP
#endif

#if defined(__linux__)
#define JEMALLOC_BACKGROUND_THREAD
#endif

#define JEMALLOC_CONFIG_MALLOC_CONF ""

#if defined(__GLIBC__)
#define JEMALLOC_STRERROR_R_RETURNS_CHAR_WITH_GNU_SOURCE
#endif

#if defined(__linux__)
#define JEMALLOC_ZERO_REALLOC_DEFAULT_FREE
#endif

#define JEMALLOC_HAVE_ASM_VOLATILE

#if defined(__x86_64__)
#define JEMALLOC_HAVE_RDTSCP
#endif

#define JEMALLOC_HAVE_INT128

#include "jemalloc/internal/jemalloc_internal_overrides.h"

#endif
]==],
            ["mcpp_generated/private/jemalloc/internal/jemalloc_preamble.h"] = [==[
#ifndef JEMALLOC_PREAMBLE_H
#define JEMALLOC_PREAMBLE_H

#include "jemalloc/internal/jemalloc_internal_defs.h"
#include "jemalloc/internal/jemalloc_internal_decls.h"

#if defined(JEMALLOC_UTRACE) || defined(JEMALLOC_UTRACE_LABEL)
#include <sys/ktrace.h>
#  if defined(JEMALLOC_UTRACE)
#    define UTRACE_CALL(p, l) utrace(p, l)
#  else
#    define UTRACE_CALL(p, l) utrace("jemalloc_process", p, l)
#    define JEMALLOC_UTRACE
#  endif
#endif

#define JEMALLOC_NO_DEMANGLE
#ifdef JEMALLOC_JET
#  undef JEMALLOC_IS_MALLOC
#  define JEMALLOC_N(n) jet_##n
#  include "jemalloc/internal/public_namespace.h"
#  define JEMALLOC_NO_RENAME
#  include "../jemalloc.h"
#  undef JEMALLOC_NO_RENAME
#else
#  define JEMALLOC_N(n) je_##n
#  include "../jemalloc.h"
#endif

#if defined(JEMALLOC_OSATOMIC)
#include <libkern/OSAtomic.h>
#endif

#ifdef JEMALLOC_ZONE
#include <mach/mach_error.h>
#include <mach/mach_init.h>
#include <mach/vm_map.h>
#endif

#include "jemalloc/internal/jemalloc_internal_macros.h"

#ifndef JEMALLOC_NO_PRIVATE_NAMESPACE
#  ifndef JEMALLOC_JET
#    include "jemalloc/internal/private_namespace.h"
#  else
#    include "jemalloc/internal/private_namespace_jet.h"
#  endif
#endif
#include "jemalloc/internal/test_hooks.h"

#ifdef JEMALLOC_DEFINE_MADVISE_FREE
#  define JEMALLOC_MADV_FREE 8
#endif

#ifdef JEMALLOC_DEFINE_MADVISE_COLLAPSE
#  define JEMALLOC_MADV_COLLAPSE 25
#endif

static const bool config_debug =
#ifdef JEMALLOC_DEBUG
    true
#else
    false
#endif
    ;
static const bool have_dss =
#ifdef JEMALLOC_DSS
    true
#else
    false
#endif
    ;
static const bool have_madvise_huge =
#ifdef JEMALLOC_HAVE_MADVISE_HUGE
    true
#else
    false
#endif
    ;
static const bool have_process_madvise =
#ifdef JEMALLOC_HAVE_PROCESS_MADVISE
    true
#else
    false
#endif
    ;
static const bool config_fill =
#ifdef JEMALLOC_FILL
    true
#else
    false
#endif
    ;
static const bool config_lazy_lock =
#ifdef JEMALLOC_LAZY_LOCK
    true
#else
    false
#endif
    ;
static const char * const config_malloc_conf = JEMALLOC_CONFIG_MALLOC_CONF;
static const bool config_prof =
#ifdef JEMALLOC_PROF
    true
#else
    false
#endif
    ;
static const bool config_prof_libgcc =
#ifdef JEMALLOC_PROF_LIBGCC
    true
#else
    false
#endif
    ;
static const bool config_prof_libunwind =
#ifdef JEMALLOC_PROF_LIBUNWIND
    true
#else
    false
#endif
    ;
static const bool maps_coalesce =
#ifdef JEMALLOC_MAPS_COALESCE
    true
#else
    false
#endif
    ;
static const bool config_stats =
#ifdef JEMALLOC_STATS
    true
#else
    false
#endif
    ;
static const bool config_tls =
#ifdef JEMALLOC_TLS
    true
#else
    false
#endif
    ;
static const bool config_utrace =
#ifdef JEMALLOC_UTRACE
    true
#else
    false
#endif
    ;
static const bool config_xmalloc =
#ifdef JEMALLOC_XMALLOC
    true
#else
    false
#endif
    ;
static const bool config_cache_oblivious =
#ifdef JEMALLOC_CACHE_OBLIVIOUS
    true
#else
    false
#endif
    ;

static const bool config_log =
#ifdef JEMALLOC_LOG
    true
#else
    false
#endif
    ;

static const bool config_opt_safety_checks =
#ifdef JEMALLOC_OPT_SAFETY_CHECKS
    true
#elif defined(JEMALLOC_DEBUG)

    true
#else
    false
#endif
    ;

static const bool config_opt_size_checks =
#if defined(JEMALLOC_OPT_SIZE_CHECKS) || defined(JEMALLOC_DEBUG)
    true
#else
    false
#endif
    ;

static const bool config_uaf_detection =
#if defined(JEMALLOC_UAF_DETECTION) || defined(JEMALLOC_DEBUG)
    true
#else
    false
#endif
    ;

static const bool config_enable_cxx =
#ifdef JEMALLOC_ENABLE_CXX
    true
#else
    false
#endif
;

static const bool config_infallible_new = JEMALLOC_INFALLIBLE_NEW;

#if defined(_WIN32) || defined(__APPLE__) || defined(JEMALLOC_HAVE_SCHED_GETCPU)

#define JEMALLOC_PERCPU_ARENA
#endif
static const bool have_percpu_arena =
#ifdef JEMALLOC_PERCPU_ARENA
    true
#else
    false
#endif
    ;

static const bool force_ivsalloc =
#ifdef JEMALLOC_FORCE_IVSALLOC
    true
#else
    false
#endif
    ;
static const bool have_background_thread =
#ifdef JEMALLOC_BACKGROUND_THREAD
    true
#else
    false
#endif
    ;
static const bool config_high_res_timer =
#ifdef JEMALLOC_HAVE_CLOCK_REALTIME
    true
#else
    false
#endif
    ;

static const bool have_memcntl =
#ifdef JEMALLOC_HAVE_MEMCNTL
    true
#else
    false
#endif
    ;

#endif
]==],
            ["mcpp_generated/private/jemalloc/internal/private_namespace.h"] = [==[
#define bootstrap_calloc JEMALLOC_N(bootstrap_calloc)
#define bootstrap_free JEMALLOC_N(bootstrap_free)
#define bootstrap_malloc JEMALLOC_N(bootstrap_malloc)
#define free_default JEMALLOC_N(free_default)
#define invalid_conf_abort JEMALLOC_N(invalid_conf_abort)
#define junk_alloc_callback JEMALLOC_N(junk_alloc_callback)
#define junk_free_callback JEMALLOC_N(junk_free_callback)
#define malloc_default JEMALLOC_N(malloc_default)
#define malloc_slow JEMALLOC_N(malloc_slow)
#define ncpus JEMALLOC_N(ncpus)
#define opt_abort JEMALLOC_N(opt_abort)
#define opt_abort_conf JEMALLOC_N(opt_abort_conf)
#define opt_cache_oblivious JEMALLOC_N(opt_cache_oblivious)
#define opt_calloc_madvise_threshold JEMALLOC_N(opt_calloc_madvise_threshold)
#define opt_confirm_conf JEMALLOC_N(opt_confirm_conf)
#define opt_debug_double_free_max_scan JEMALLOC_N(opt_debug_double_free_max_scan)
#define opt_disable_large_size_classes JEMALLOC_N(opt_disable_large_size_classes)
#define opt_hpa JEMALLOC_N(opt_hpa)
#define opt_hpa_opts JEMALLOC_N(opt_hpa_opts)
#define opt_hpa_sec_opts JEMALLOC_N(opt_hpa_sec_opts)
#define opt_junk JEMALLOC_N(opt_junk)
#define opt_junk_alloc JEMALLOC_N(opt_junk_alloc)
#define opt_junk_free JEMALLOC_N(opt_junk_free)
#define opt_malloc_conf_env_var JEMALLOC_N(opt_malloc_conf_env_var)
#define opt_malloc_conf_symlink JEMALLOC_N(opt_malloc_conf_symlink)
#define opt_narenas JEMALLOC_N(opt_narenas)
#define opt_narenas_ratio JEMALLOC_N(opt_narenas_ratio)
#define opt_pac_sec_opts JEMALLOC_N(opt_pac_sec_opts)
#define opt_trust_madvise JEMALLOC_N(opt_trust_madvise)
#define opt_utrace JEMALLOC_N(opt_utrace)
#define opt_xmalloc JEMALLOC_N(opt_xmalloc)
#define opt_zero JEMALLOC_N(opt_zero)
#define opt_zero_realloc_action JEMALLOC_N(opt_zero_realloc_action)
#define sdallocx_default JEMALLOC_N(sdallocx_default)
#define zero_realloc_count JEMALLOC_N(zero_realloc_count)
#define zero_realloc_mode_names JEMALLOC_N(zero_realloc_mode_names)
#define jemalloc_postfork_child JEMALLOC_N(jemalloc_postfork_child)
#define jemalloc_postfork_parent JEMALLOC_N(jemalloc_postfork_parent)
#define jemalloc_prefork JEMALLOC_N(jemalloc_prefork)
#define malloc_init_hard JEMALLOC_N(malloc_init_hard)
#define malloc_init_hard_a0 JEMALLOC_N(malloc_init_hard_a0)
#define malloc_init_state JEMALLOC_N(malloc_init_state)
#define malloc_is_initializer JEMALLOC_N(malloc_is_initializer)
#define arena_basic_stats_merge JEMALLOC_N(arena_basic_stats_merge)
#define arena_bin_offsets JEMALLOC_N(arena_bin_offsets)
#define arena_binind_div_info JEMALLOC_N(arena_binind_div_info)
#define arena_boot JEMALLOC_N(arena_boot)
#define arena_cache_bin_array_register JEMALLOC_N(arena_cache_bin_array_register)
#define arena_cache_bin_array_unregister JEMALLOC_N(arena_cache_bin_array_unregister)
#define arena_cache_bins_stats_merge JEMALLOC_N(arena_cache_bins_stats_merge)
#define arena_choose_huge JEMALLOC_N(arena_choose_huge)
#define arena_config_default JEMALLOC_N(arena_config_default)
#define arena_dalloc_small JEMALLOC_N(arena_dalloc_small)
#define arena_destroy JEMALLOC_N(arena_destroy)
#define arena_dirty_decay_ms_default_get JEMALLOC_N(arena_dirty_decay_ms_default_get)
#define arena_dirty_decay_ms_default_set JEMALLOC_N(arena_dirty_decay_ms_default_set)
#define arena_dss_prec_get JEMALLOC_N(arena_dss_prec_get)
#define arena_dss_prec_set JEMALLOC_N(arena_dss_prec_set)
#define arena_emap_global JEMALLOC_N(arena_emap_global)
#define arena_extent_alloc_large JEMALLOC_N(arena_extent_alloc_large)
#define arena_extent_dalloc_large_prep JEMALLOC_N(arena_extent_dalloc_large_prep)
#define arena_extent_ralloc_large_expand JEMALLOC_N(arena_extent_ralloc_large_expand)
#define arena_extent_ralloc_large_shrink JEMALLOC_N(arena_extent_ralloc_large_shrink)
#define arena_get_ehooks JEMALLOC_N(arena_get_ehooks)
#define arena_ind_is_huge JEMALLOC_N(arena_ind_is_huge)
#define arena_init_huge JEMALLOC_N(arena_init_huge)
#define arena_locality_hint JEMALLOC_N(arena_locality_hint)
#define arena_malloc_hard JEMALLOC_N(arena_malloc_hard)
#define arena_muzzy_decay_ms_default_get JEMALLOC_N(arena_muzzy_decay_ms_default_get)
#define arena_muzzy_decay_ms_default_set JEMALLOC_N(arena_muzzy_decay_ms_default_set)
#define arena_name_get JEMALLOC_N(arena_name_get)
#define arena_name_set JEMALLOC_N(arena_name_set)
#define arena_new JEMALLOC_N(arena_new)
#define arena_nthreads_dec JEMALLOC_N(arena_nthreads_dec)
#define arena_nthreads_get JEMALLOC_N(arena_nthreads_get)
#define arena_nthreads_inc JEMALLOC_N(arena_nthreads_inc)
#define arena_postfork_child JEMALLOC_N(arena_postfork_child)
#define arena_postfork_parent JEMALLOC_N(arena_postfork_parent)
#define arena_prefork0 JEMALLOC_N(arena_prefork0)
#define arena_prefork1 JEMALLOC_N(arena_prefork1)
#define arena_prefork2 JEMALLOC_N(arena_prefork2)
#define arena_prefork3 JEMALLOC_N(arena_prefork3)
#define arena_prefork4 JEMALLOC_N(arena_prefork4)
#define arena_prefork5 JEMALLOC_N(arena_prefork5)
#define arena_prefork6 JEMALLOC_N(arena_prefork6)
#define arena_prefork7 JEMALLOC_N(arena_prefork7)
#define arena_prefork8 JEMALLOC_N(arena_prefork8)
#define arena_prof_demote JEMALLOC_N(arena_prof_demote)
#define arena_prof_promote JEMALLOC_N(arena_prof_promote)
#define arena_ptr_array_fill_small JEMALLOC_N(arena_ptr_array_fill_small)
#define arena_ptr_array_flush JEMALLOC_N(arena_ptr_array_flush)
#define arena_ralloc_no_move JEMALLOC_N(arena_ralloc_no_move)
#define arena_reset JEMALLOC_N(arena_reset)
#define arena_retain_grow_limit_get_set JEMALLOC_N(arena_retain_grow_limit_get_set)
#define arena_set_extent_hooks JEMALLOC_N(arena_set_extent_hooks)
#define arena_stats_merge JEMALLOC_N(arena_stats_merge)
#define huge_arena_pac_thp JEMALLOC_N(huge_arena_pac_thp)
#define opt_dirty_decay_ms JEMALLOC_N(opt_dirty_decay_ms)
#define opt_huge_arena_pac_thp JEMALLOC_N(opt_huge_arena_pac_thp)
#define opt_muzzy_decay_ms JEMALLOC_N(opt_muzzy_decay_ms)
#define opt_oversize_threshold JEMALLOC_N(opt_oversize_threshold)
#define opt_percpu_arena JEMALLOC_N(opt_percpu_arena)
#define oversize_threshold JEMALLOC_N(oversize_threshold)
#define percpu_arena_mode_names JEMALLOC_N(percpu_arena_mode_names)
#define a0dalloc JEMALLOC_N(a0dalloc)
#define a0ialloc JEMALLOC_N(a0ialloc)
#define a0idalloc JEMALLOC_N(a0idalloc)
#define a0malloc JEMALLOC_N(a0malloc)
#define arena_choose_hard JEMALLOC_N(arena_choose_hard)
#define arena_cleanup JEMALLOC_N(arena_cleanup)
#define arena_init JEMALLOC_N(arena_init)
#define arena_migrate JEMALLOC_N(arena_migrate)
#define arena_set JEMALLOC_N(arena_set)
#define arenas JEMALLOC_N(arenas)
#define arenas_management_boot JEMALLOC_N(arenas_management_boot)
#define arenas_management_postfork_child JEMALLOC_N(arenas_management_postfork_child)
#define arenas_management_postfork_parent JEMALLOC_N(arenas_management_postfork_parent)
#define arenas_management_prefork JEMALLOC_N(arenas_management_prefork)
#define iarena_cleanup JEMALLOC_N(iarena_cleanup)
#define manual_arena_base JEMALLOC_N(manual_arena_base)
#define manual_arena_base_set JEMALLOC_N(manual_arena_base_set)
#define narenas_auto JEMALLOC_N(narenas_auto)
#define narenas_auto_set JEMALLOC_N(narenas_auto_set)
#define narenas_total_get JEMALLOC_N(narenas_total_get)
#define narenas_total_inc JEMALLOC_N(narenas_total_inc)
#define narenas_total_set JEMALLOC_N(narenas_total_set)
#define background_thread_arena_reset_begin JEMALLOC_N(background_thread_arena_reset_begin)
#define background_thread_arena_reset_finish JEMALLOC_N(background_thread_arena_reset_finish)
#define background_thread_boot0 JEMALLOC_N(background_thread_boot0)
#define background_thread_boot1 JEMALLOC_N(background_thread_boot1)
#define background_thread_create JEMALLOC_N(background_thread_create)
#define background_thread_ctl_init JEMALLOC_N(background_thread_ctl_init)
#define background_thread_enabled_state JEMALLOC_N(background_thread_enabled_state)
#define background_thread_info JEMALLOC_N(background_thread_info)
#define background_thread_is_started JEMALLOC_N(background_thread_is_started)
#define background_thread_lock JEMALLOC_N(background_thread_lock)
#define background_thread_postfork_child JEMALLOC_N(background_thread_postfork_child)
#define background_thread_postfork_parent JEMALLOC_N(background_thread_postfork_parent)
#define background_thread_prefork0 JEMALLOC_N(background_thread_prefork0)
#define background_thread_prefork1 JEMALLOC_N(background_thread_prefork1)
#define background_thread_serialize_lock JEMALLOC_N(background_thread_serialize_lock)
#define background_thread_serialize_unlock JEMALLOC_N(background_thread_serialize_unlock)
#define background_thread_stats_read JEMALLOC_N(background_thread_stats_read)
#define background_thread_wakeup_early JEMALLOC_N(background_thread_wakeup_early)
#define background_threads_disable JEMALLOC_N(background_threads_disable)
#define background_threads_enable JEMALLOC_N(background_threads_enable)
#define max_background_threads JEMALLOC_N(max_background_threads)
#define n_background_threads JEMALLOC_N(n_background_threads)
#define opt_background_thread JEMALLOC_N(opt_background_thread)
#define opt_max_background_threads JEMALLOC_N(opt_max_background_threads)
#define pthread_create_wrapper JEMALLOC_N(pthread_create_wrapper)
#define b0_alloc_tcache_stack JEMALLOC_N(b0_alloc_tcache_stack)
#define b0_dalloc_tcache_stack JEMALLOC_N(b0_dalloc_tcache_stack)
#define b0get JEMALLOC_N(b0get)
#define base_alloc JEMALLOC_N(base_alloc)
#define base_alloc_edata JEMALLOC_N(base_alloc_edata)
#define base_alloc_rtree JEMALLOC_N(base_alloc_rtree)
#define base_boot JEMALLOC_N(base_boot)
#define base_delete JEMALLOC_N(base_delete)
#define base_ehooks_get JEMALLOC_N(base_ehooks_get)
#define base_extent_hooks_set JEMALLOC_N(base_extent_hooks_set)
#define base_new JEMALLOC_N(base_new)
#define base_postfork_child JEMALLOC_N(base_postfork_child)
#define base_postfork_parent JEMALLOC_N(base_postfork_parent)
#define base_prefork JEMALLOC_N(base_prefork)
#define base_stats_get JEMALLOC_N(base_stats_get)
#define metadata_thp_mode_names JEMALLOC_N(metadata_thp_mode_names)
#define opt_metadata_thp JEMALLOC_N(opt_metadata_thp)
#define bin_choose JEMALLOC_N(bin_choose)
#define bin_current_slab_addr JEMALLOC_N(bin_current_slab_addr)
#define bin_dalloc_locked_handle_newly_empty JEMALLOC_N(bin_dalloc_locked_handle_newly_empty)
#define bin_dalloc_locked_handle_newly_nonempty JEMALLOC_N(bin_dalloc_locked_handle_newly_nonempty)
#define bin_init JEMALLOC_N(bin_init)
#define bin_malloc_no_fresh_slab JEMALLOC_N(bin_malloc_no_fresh_slab)
#define bin_malloc_with_fresh_slab JEMALLOC_N(bin_malloc_with_fresh_slab)
#define bin_postfork_child JEMALLOC_N(bin_postfork_child)
#define bin_postfork_parent JEMALLOC_N(bin_postfork_parent)
#define bin_prefork JEMALLOC_N(bin_prefork)
#define bin_refill_slabcur_no_fresh_slab JEMALLOC_N(bin_refill_slabcur_no_fresh_slab)
#define bin_refill_slabcur_with_fresh_slab JEMALLOC_N(bin_refill_slabcur_with_fresh_slab)
#define bin_shard_sizes_boot JEMALLOC_N(bin_shard_sizes_boot)
#define bin_slab_reg_alloc_batch JEMALLOC_N(bin_slab_reg_alloc_batch)
#define bin_slabs_full_remove JEMALLOC_N(bin_slabs_full_remove)
#define bin_update_shard_size JEMALLOC_N(bin_update_shard_size)
#define bin_info_boot JEMALLOC_N(bin_info_boot)
#define bin_infos JEMALLOC_N(bin_infos)
#define bitmap_init JEMALLOC_N(bitmap_init)
#define buf_writer_cb JEMALLOC_N(buf_writer_cb)
#define buf_writer_init JEMALLOC_N(buf_writer_init)
#define buf_writer_pipe JEMALLOC_N(buf_writer_pipe)
#define buf_writer_terminate JEMALLOC_N(buf_writer_terminate)
#define cache_bin_info_compute_alloc JEMALLOC_N(cache_bin_info_compute_alloc)
#define cache_bin_info_init JEMALLOC_N(cache_bin_info_init)
#define cache_bin_init JEMALLOC_N(cache_bin_init)
#define cache_bin_init_disabled JEMALLOC_N(cache_bin_init_disabled)
#define cache_bin_postincrement JEMALLOC_N(cache_bin_postincrement)
#define cache_bin_preincrement JEMALLOC_N(cache_bin_preincrement)
#define cache_bin_stack_use_thp JEMALLOC_N(cache_bin_stack_use_thp)
#define disabled_bin JEMALLOC_N(disabled_bin)
#define ckh_count JEMALLOC_N(ckh_count)
#define ckh_delete JEMALLOC_N(ckh_delete)
#define ckh_insert JEMALLOC_N(ckh_insert)
#define ckh_iter JEMALLOC_N(ckh_iter)
#define ckh_new JEMALLOC_N(ckh_new)
#define ckh_remove JEMALLOC_N(ckh_remove)
#define ckh_search JEMALLOC_N(ckh_search)
#define counter_accum_init JEMALLOC_N(counter_accum_init)
#define counter_postfork_child JEMALLOC_N(counter_postfork_child)
#define counter_postfork_parent JEMALLOC_N(counter_postfork_parent)
#define counter_prefork JEMALLOC_N(counter_prefork)
#define ctl_boot JEMALLOC_N(ctl_boot)
#define ctl_bymib JEMALLOC_N(ctl_bymib)
#define ctl_bymibname JEMALLOC_N(ctl_bymibname)
#define ctl_byname JEMALLOC_N(ctl_byname)
#define ctl_mibnametomib JEMALLOC_N(ctl_mibnametomib)
#define ctl_mtx_assert_held JEMALLOC_N(ctl_mtx_assert_held)
#define ctl_nametomib JEMALLOC_N(ctl_nametomib)
#define ctl_postfork_child JEMALLOC_N(ctl_postfork_child)
#define ctl_postfork_parent JEMALLOC_N(ctl_postfork_parent)
#define ctl_prefork JEMALLOC_N(ctl_prefork)
#define decay_init JEMALLOC_N(decay_init)
#define decay_maybe_advance_epoch JEMALLOC_N(decay_maybe_advance_epoch)
#define decay_ms_valid JEMALLOC_N(decay_ms_valid)
#define decay_npages_purge_in JEMALLOC_N(decay_npages_purge_in)
#define decay_ns_until_purge JEMALLOC_N(decay_ns_until_purge)
#define decay_reinit JEMALLOC_N(decay_reinit)
#define div_init JEMALLOC_N(div_init)
#define ecache_init JEMALLOC_N(ecache_init)
#define ecache_postfork_child JEMALLOC_N(ecache_postfork_child)
#define ecache_postfork_parent JEMALLOC_N(ecache_postfork_parent)
#define ecache_prefork JEMALLOC_N(ecache_prefork)
#define edata_avail_any JEMALLOC_N(edata_avail_any)
#define edata_avail_empty JEMALLOC_N(edata_avail_empty)
#define edata_avail_enumerate_next JEMALLOC_N(edata_avail_enumerate_next)
#define edata_avail_enumerate_prepare JEMALLOC_N(edata_avail_enumerate_prepare)
#define edata_avail_first JEMALLOC_N(edata_avail_first)
#define edata_avail_insert JEMALLOC_N(edata_avail_insert)
#define edata_avail_new JEMALLOC_N(edata_avail_new)
#define edata_avail_remove JEMALLOC_N(edata_avail_remove)
#define edata_avail_remove_any JEMALLOC_N(edata_avail_remove_any)
#define edata_avail_remove_first JEMALLOC_N(edata_avail_remove_first)
#define edata_heap_any JEMALLOC_N(edata_heap_any)
#define edata_heap_empty JEMALLOC_N(edata_heap_empty)
#define edata_heap_enumerate_next JEMALLOC_N(edata_heap_enumerate_next)
#define edata_heap_enumerate_prepare JEMALLOC_N(edata_heap_enumerate_prepare)
#define edata_heap_first JEMALLOC_N(edata_heap_first)
#define edata_heap_insert JEMALLOC_N(edata_heap_insert)
#define edata_heap_new JEMALLOC_N(edata_heap_new)
#define edata_heap_remove JEMALLOC_N(edata_heap_remove)
#define edata_heap_remove_any JEMALLOC_N(edata_heap_remove_any)
#define edata_heap_remove_first JEMALLOC_N(edata_heap_remove_first)
#define edata_cache_fast_disable JEMALLOC_N(edata_cache_fast_disable)
#define edata_cache_fast_get JEMALLOC_N(edata_cache_fast_get)
#define edata_cache_fast_init JEMALLOC_N(edata_cache_fast_init)
#define edata_cache_fast_put JEMALLOC_N(edata_cache_fast_put)
#define edata_cache_get JEMALLOC_N(edata_cache_get)
#define edata_cache_init JEMALLOC_N(edata_cache_init)
#define edata_cache_postfork_child JEMALLOC_N(edata_cache_postfork_child)
#define edata_cache_postfork_parent JEMALLOC_N(edata_cache_postfork_parent)
#define edata_cache_prefork JEMALLOC_N(edata_cache_prefork)
#define edata_cache_put JEMALLOC_N(edata_cache_put)
#define ehooks_default_alloc_impl JEMALLOC_N(ehooks_default_alloc_impl)
#define ehooks_default_commit_impl JEMALLOC_N(ehooks_default_commit_impl)
#define ehooks_default_dalloc_impl JEMALLOC_N(ehooks_default_dalloc_impl)
#define ehooks_default_decommit_impl JEMALLOC_N(ehooks_default_decommit_impl)
#define ehooks_default_destroy_impl JEMALLOC_N(ehooks_default_destroy_impl)
#define ehooks_default_extent_hooks JEMALLOC_N(ehooks_default_extent_hooks)
#define ehooks_default_guard_impl JEMALLOC_N(ehooks_default_guard_impl)
#define ehooks_default_merge_impl JEMALLOC_N(ehooks_default_merge_impl)
#define ehooks_default_purge_forced_impl JEMALLOC_N(ehooks_default_purge_forced_impl)
#define ehooks_default_purge_lazy_impl JEMALLOC_N(ehooks_default_purge_lazy_impl)
#define ehooks_default_split_impl JEMALLOC_N(ehooks_default_split_impl)
#define ehooks_default_unguard_impl JEMALLOC_N(ehooks_default_unguard_impl)
#define ehooks_default_zero_impl JEMALLOC_N(ehooks_default_zero_impl)
#define ehooks_init JEMALLOC_N(ehooks_init)
#define emap_deregister_boundary JEMALLOC_N(emap_deregister_boundary)
#define emap_deregister_interior JEMALLOC_N(emap_deregister_interior)
#define emap_do_assert_mapped JEMALLOC_N(emap_do_assert_mapped)
#define emap_do_assert_not_mapped JEMALLOC_N(emap_do_assert_not_mapped)
#define emap_init JEMALLOC_N(emap_init)
#define emap_merge_commit JEMALLOC_N(emap_merge_commit)
#define emap_merge_prepare JEMALLOC_N(emap_merge_prepare)
#define emap_register_boundary JEMALLOC_N(emap_register_boundary)
#define emap_register_interior JEMALLOC_N(emap_register_interior)
#define emap_release_edata JEMALLOC_N(emap_release_edata)
#define emap_remap JEMALLOC_N(emap_remap)
#define emap_split_commit JEMALLOC_N(emap_split_commit)
#define emap_split_prepare JEMALLOC_N(emap_split_prepare)
#define emap_try_acquire_edata_neighbor JEMALLOC_N(emap_try_acquire_edata_neighbor)
#define emap_try_acquire_edata_neighbor_expand JEMALLOC_N(emap_try_acquire_edata_neighbor_expand)
#define emap_update_edata_state JEMALLOC_N(emap_update_edata_state)
#define eset_fit JEMALLOC_N(eset_fit)
#define eset_init JEMALLOC_N(eset_init)
#define eset_insert JEMALLOC_N(eset_insert)
#define eset_nbytes_get JEMALLOC_N(eset_nbytes_get)
#define eset_nextents_get JEMALLOC_N(eset_nextents_get)
#define eset_npages_get JEMALLOC_N(eset_npages_get)
#define eset_remove JEMALLOC_N(eset_remove)
#define exp_grow_init JEMALLOC_N(exp_grow_init)
#define ecache_alloc JEMALLOC_N(ecache_alloc)
#define ecache_alloc_grow JEMALLOC_N(ecache_alloc_grow)
#define ecache_dalloc JEMALLOC_N(ecache_dalloc)
#define ecache_evict JEMALLOC_N(ecache_evict)
#define extent_alloc_wrapper JEMALLOC_N(extent_alloc_wrapper)
#define extent_boot JEMALLOC_N(extent_boot)
#define extent_commit_zero JEMALLOC_N(extent_commit_zero)
#define extent_dalloc_gap JEMALLOC_N(extent_dalloc_gap)
#define extent_dalloc_wrapper JEMALLOC_N(extent_dalloc_wrapper)
#define extent_dalloc_wrapper_purged JEMALLOC_N(extent_dalloc_wrapper_purged)
#define extent_destroy_wrapper JEMALLOC_N(extent_destroy_wrapper)
#define extent_gdump_add JEMALLOC_N(extent_gdump_add)
#define extent_merge_wrapper JEMALLOC_N(extent_merge_wrapper)
#define extent_purge_forced_wrapper JEMALLOC_N(extent_purge_forced_wrapper)
#define extent_purge_lazy_wrapper JEMALLOC_N(extent_purge_lazy_wrapper)
#define extent_record JEMALLOC_N(extent_record)
#define extent_sn_next JEMALLOC_N(extent_sn_next)
#define extent_split_wrapper JEMALLOC_N(extent_split_wrapper)
#define opt_lg_extent_max_active_fit JEMALLOC_N(opt_lg_extent_max_active_fit)
#define opt_process_madvise_max_batch JEMALLOC_N(opt_process_madvise_max_batch)
#define dss_prec_names JEMALLOC_N(dss_prec_names)
#define extent_alloc_dss JEMALLOC_N(extent_alloc_dss)
#define extent_dss_boot JEMALLOC_N(extent_dss_boot)
#define extent_dss_mergeable JEMALLOC_N(extent_dss_mergeable)
#define extent_dss_prec_get JEMALLOC_N(extent_dss_prec_get)
#define extent_dss_prec_set JEMALLOC_N(extent_dss_prec_set)
#define extent_in_dss JEMALLOC_N(extent_in_dss)
#define opt_dss JEMALLOC_N(opt_dss)
#define extent_alloc_mmap JEMALLOC_N(extent_alloc_mmap)
#define extent_dalloc_mmap JEMALLOC_N(extent_dalloc_mmap)
#define opt_retain JEMALLOC_N(opt_retain)
#define fxp_parse JEMALLOC_N(fxp_parse)
#define fxp_print JEMALLOC_N(fxp_print)
#define opt_lg_san_uaf_align JEMALLOC_N(opt_lg_san_uaf_align)
#define opt_san_guard_large JEMALLOC_N(opt_san_guard_large)
#define opt_san_guard_small JEMALLOC_N(opt_san_guard_small)
#define san_cache_bin_nonfast_mask JEMALLOC_N(san_cache_bin_nonfast_mask)
#define san_check_stashed_ptrs JEMALLOC_N(san_check_stashed_ptrs)
#define san_guard_pages JEMALLOC_N(san_guard_pages)
#define san_init JEMALLOC_N(san_init)
#define san_unguard_pages JEMALLOC_N(san_unguard_pages)
#define san_unguard_pages_pre_destroy JEMALLOC_N(san_unguard_pages_pre_destroy)
#define tsd_san_init JEMALLOC_N(tsd_san_init)
#define san_bump_alloc JEMALLOC_N(san_bump_alloc)
#define hpa_alloc JEMALLOC_N(hpa_alloc)
#define hpa_dalloc JEMALLOC_N(hpa_dalloc)
#define hpa_hugify_style_names JEMALLOC_N(hpa_hugify_style_names)
#define hpa_shard_destroy JEMALLOC_N(hpa_shard_destroy)
#define hpa_shard_disable JEMALLOC_N(hpa_shard_disable)
#define hpa_shard_do_deferred_work JEMALLOC_N(hpa_shard_do_deferred_work)
#define hpa_shard_flush JEMALLOC_N(hpa_shard_flush)
#define hpa_shard_init JEMALLOC_N(hpa_shard_init)
#define hpa_shard_postfork_child JEMALLOC_N(hpa_shard_postfork_child)
#define hpa_shard_postfork_parent JEMALLOC_N(hpa_shard_postfork_parent)
#define hpa_shard_prefork2 JEMALLOC_N(hpa_shard_prefork2)
#define hpa_shard_prefork3 JEMALLOC_N(hpa_shard_prefork3)
#define hpa_shard_prefork4 JEMALLOC_N(hpa_shard_prefork4)
#define hpa_shard_set_deferral_allowed JEMALLOC_N(hpa_shard_set_deferral_allowed)
#define hpa_shard_stats_accum JEMALLOC_N(hpa_shard_stats_accum)
#define hpa_shard_stats_merge JEMALLOC_N(hpa_shard_stats_merge)
#define hpa_supported JEMALLOC_N(hpa_supported)
#define hpa_time_until_deferred_work JEMALLOC_N(hpa_time_until_deferred_work)
#define opt_experimental_hpa_enforce_hugify JEMALLOC_N(opt_experimental_hpa_enforce_hugify)
#define opt_experimental_hpa_start_huge_if_thp_always JEMALLOC_N(opt_experimental_hpa_start_huge_if_thp_always)
#define hpa_central_extract JEMALLOC_N(hpa_central_extract)
#define hpa_central_init JEMALLOC_N(hpa_central_init)
#define hpa_hooks_default JEMALLOC_N(hpa_hooks_default)
#define hpa_purge_batch JEMALLOC_N(hpa_purge_batch)
#define hpdata_age_heap_any JEMALLOC_N(hpdata_age_heap_any)
#define hpdata_age_heap_empty JEMALLOC_N(hpdata_age_heap_empty)
#define hpdata_age_heap_enumerate_next JEMALLOC_N(hpdata_age_heap_enumerate_next)
#define hpdata_age_heap_enumerate_prepare JEMALLOC_N(hpdata_age_heap_enumerate_prepare)
#define hpdata_age_heap_first JEMALLOC_N(hpdata_age_heap_first)
#define hpdata_age_heap_insert JEMALLOC_N(hpdata_age_heap_insert)
#define hpdata_age_heap_new JEMALLOC_N(hpdata_age_heap_new)
#define hpdata_age_heap_remove JEMALLOC_N(hpdata_age_heap_remove)
#define hpdata_age_heap_remove_any JEMALLOC_N(hpdata_age_heap_remove_any)
#define hpdata_age_heap_remove_first JEMALLOC_N(hpdata_age_heap_remove_first)
#define hpdata_dehugify JEMALLOC_N(hpdata_dehugify)
#define hpdata_find_alloc_offsets JEMALLOC_N(hpdata_find_alloc_offsets)
#define hpdata_hugify JEMALLOC_N(hpdata_hugify)
#define hpdata_init JEMALLOC_N(hpdata_init)
#define hpdata_post_reserve_alloc_offsets JEMALLOC_N(hpdata_post_reserve_alloc_offsets)
#define hpdata_purge_begin JEMALLOC_N(hpdata_purge_begin)
#define hpdata_purge_end JEMALLOC_N(hpdata_purge_end)
#define hpdata_purge_next JEMALLOC_N(hpdata_purge_next)
#define hpdata_reserve_alloc_offset JEMALLOC_N(hpdata_reserve_alloc_offset)
#define hpdata_unreserve JEMALLOC_N(hpdata_unreserve)
#define inspect_extent_util_stats_get JEMALLOC_N(inspect_extent_util_stats_get)
#define large_dalloc JEMALLOC_N(large_dalloc)
#define large_dalloc_finish JEMALLOC_N(large_dalloc_finish)
#define large_dalloc_prep_locked JEMALLOC_N(large_dalloc_prep_locked)
#define large_malloc JEMALLOC_N(large_malloc)
#define large_palloc JEMALLOC_N(large_palloc)
#define large_prof_info_get JEMALLOC_N(large_prof_info_get)
#define large_prof_info_set JEMALLOC_N(large_prof_info_set)
#define large_prof_tctx_reset JEMALLOC_N(large_prof_tctx_reset)
#define large_ralloc JEMALLOC_N(large_ralloc)
#define large_ralloc_no_move JEMALLOC_N(large_ralloc_no_move)
#define log_init_done JEMALLOC_N(log_init_done)
#define log_var_names JEMALLOC_N(log_var_names)
#define log_var_update_state JEMALLOC_N(log_var_update_state)
#define malloc_dispatch_dalloc_promoted JEMALLOC_N(malloc_dispatch_dalloc_promoted)
#define malloc_dispatch_palloc JEMALLOC_N(malloc_dispatch_palloc)
#define malloc_dispatch_ralloc JEMALLOC_N(malloc_dispatch_ralloc)
#define buferror JEMALLOC_N(buferror)
#define malloc_cprintf JEMALLOC_N(malloc_cprintf)
#define malloc_printf JEMALLOC_N(malloc_printf)
#define malloc_read_fd JEMALLOC_N(malloc_read_fd)
#define malloc_snprintf JEMALLOC_N(malloc_snprintf)
#define malloc_strtoumax JEMALLOC_N(malloc_strtoumax)
#define malloc_vcprintf JEMALLOC_N(malloc_vcprintf)
#define malloc_vsnprintf JEMALLOC_N(malloc_vsnprintf)
#define malloc_write JEMALLOC_N(malloc_write)
#define malloc_write_fd JEMALLOC_N(malloc_write_fd)
#define wrtmessage JEMALLOC_N(wrtmessage)
#define had_conf_error JEMALLOC_N(had_conf_error)
#define malloc_abort_invalid_conf JEMALLOC_N(malloc_abort_invalid_conf)
#define malloc_conf_init JEMALLOC_N(malloc_conf_init)
#define malloc_mutex_boot JEMALLOC_N(malloc_mutex_boot)
#define malloc_mutex_init JEMALLOC_N(malloc_mutex_init)
#define malloc_mutex_lock_slow JEMALLOC_N(malloc_mutex_lock_slow)
#define malloc_mutex_postfork_child JEMALLOC_N(malloc_mutex_postfork_child)
#define malloc_mutex_postfork_parent JEMALLOC_N(malloc_mutex_postfork_parent)
#define malloc_mutex_prefork JEMALLOC_N(malloc_mutex_prefork)
#define malloc_mutex_prof_data_reset JEMALLOC_N(malloc_mutex_prof_data_reset)
#define opt_mutex_max_spin JEMALLOC_N(opt_mutex_max_spin)
#define nstime_add JEMALLOC_N(nstime_add)
#define nstime_compare JEMALLOC_N(nstime_compare)
#define nstime_copy JEMALLOC_N(nstime_copy)
#define nstime_divide JEMALLOC_N(nstime_divide)
#define nstime_iadd JEMALLOC_N(nstime_iadd)
#define nstime_idivide JEMALLOC_N(nstime_idivide)
#define nstime_imultiply JEMALLOC_N(nstime_imultiply)
#define nstime_init JEMALLOC_N(nstime_init)
#define nstime_init2 JEMALLOC_N(nstime_init2)
#define nstime_init_update JEMALLOC_N(nstime_init_update)
#define nstime_monotonic JEMALLOC_N(nstime_monotonic)
#define nstime_ms_between JEMALLOC_N(nstime_ms_between)
#define nstime_ms_since JEMALLOC_N(nstime_ms_since)
#define nstime_ns JEMALLOC_N(nstime_ns)
#define nstime_ns_since JEMALLOC_N(nstime_ns_since)
#define nstime_nsec JEMALLOC_N(nstime_nsec)
#define nstime_prof_init_update JEMALLOC_N(nstime_prof_init_update)
#define nstime_prof_update JEMALLOC_N(nstime_prof_update)
#define nstime_sec JEMALLOC_N(nstime_sec)
#define nstime_subtract JEMALLOC_N(nstime_subtract)
#define nstime_update JEMALLOC_N(nstime_update)
#define opt_prof_time_res JEMALLOC_N(opt_prof_time_res)
#define prof_time_res_mode_names JEMALLOC_N(prof_time_res_mode_names)
#define pa_alloc JEMALLOC_N(pa_alloc)
#define pa_central_init JEMALLOC_N(pa_central_init)
#define pa_dalloc JEMALLOC_N(pa_dalloc)
#define pa_decay_ms_get JEMALLOC_N(pa_decay_ms_get)
#define pa_decay_ms_set JEMALLOC_N(pa_decay_ms_set)
#define pa_expand JEMALLOC_N(pa_expand)
#define pa_shard_destroy JEMALLOC_N(pa_shard_destroy)
#define pa_shard_disable_hpa JEMALLOC_N(pa_shard_disable_hpa)
#define pa_shard_do_deferred_work JEMALLOC_N(pa_shard_do_deferred_work)
#define pa_shard_enable_hpa JEMALLOC_N(pa_shard_enable_hpa)
#define pa_shard_flush JEMALLOC_N(pa_shard_flush)
#define pa_shard_handle_deferred_work JEMALLOC_N(pa_shard_handle_deferred_work)
#define pa_shard_init JEMALLOC_N(pa_shard_init)
#define pa_shard_reset JEMALLOC_N(pa_shard_reset)
#define pa_shard_set_deferral_allowed JEMALLOC_N(pa_shard_set_deferral_allowed)
#define pa_shard_time_until_deferred_work JEMALLOC_N(pa_shard_time_until_deferred_work)
#define pa_shrink JEMALLOC_N(pa_shrink)
#define pa_shard_basic_stats_merge JEMALLOC_N(pa_shard_basic_stats_merge)
#define pa_shard_mtx_stats_read JEMALLOC_N(pa_shard_mtx_stats_read)
#define pa_shard_nactive JEMALLOC_N(pa_shard_nactive)
#define pa_shard_postfork_child JEMALLOC_N(pa_shard_postfork_child)
#define pa_shard_postfork_parent JEMALLOC_N(pa_shard_postfork_parent)
#define pa_shard_prefork0 JEMALLOC_N(pa_shard_prefork0)
#define pa_shard_prefork2 JEMALLOC_N(pa_shard_prefork2)
#define pa_shard_prefork3 JEMALLOC_N(pa_shard_prefork3)
#define pa_shard_prefork4 JEMALLOC_N(pa_shard_prefork4)
#define pa_shard_prefork5 JEMALLOC_N(pa_shard_prefork5)
#define pa_shard_stats_merge JEMALLOC_N(pa_shard_stats_merge)
#define pac_alloc JEMALLOC_N(pac_alloc)
#define pac_dalloc JEMALLOC_N(pac_dalloc)
#define pac_decay_all JEMALLOC_N(pac_decay_all)
#define pac_decay_all_now JEMALLOC_N(pac_decay_all_now)
#define pac_decay_ms_get JEMALLOC_N(pac_decay_ms_get)
#define pac_decay_ms_set JEMALLOC_N(pac_decay_ms_set)
#define pac_destroy JEMALLOC_N(pac_destroy)
#define pac_do_deferred_work JEMALLOC_N(pac_do_deferred_work)
#define pac_expand JEMALLOC_N(pac_expand)
#define pac_init JEMALLOC_N(pac_init)
#define pac_maybe_decay_purge JEMALLOC_N(pac_maybe_decay_purge)
#define pac_retain_grow_limit_get_set JEMALLOC_N(pac_retain_grow_limit_get_set)
#define pac_sec_flush JEMALLOC_N(pac_sec_flush)
#define pac_shrink JEMALLOC_N(pac_shrink)
#define pac_time_until_deferred_work JEMALLOC_N(pac_time_until_deferred_work)
#define pac_wake_bg_on_deferred JEMALLOC_N(pac_wake_bg_on_deferred)
#define init_system_thp_mode JEMALLOC_N(init_system_thp_mode)
#define madvise_dont_need_zeros_is_faulty JEMALLOC_N(madvise_dont_need_zeros_is_faulty)
#define mmap_flags JEMALLOC_N(mmap_flags)
#define opt_thp JEMALLOC_N(opt_thp)
#define os_overcommits JEMALLOC_N(os_overcommits)
#define os_page JEMALLOC_N(os_page)
#define pages_boot JEMALLOC_N(pages_boot)
#define pages_collapse JEMALLOC_N(pages_collapse)
#define pages_commit JEMALLOC_N(pages_commit)
#define pages_decommit JEMALLOC_N(pages_decommit)
#define pages_dodump JEMALLOC_N(pages_dodump)
#define pages_dontdump JEMALLOC_N(pages_dontdump)
#define pages_huge JEMALLOC_N(pages_huge)
#define pages_map JEMALLOC_N(pages_map)
#define pages_mark_guards JEMALLOC_N(pages_mark_guards)
#define pages_nohuge JEMALLOC_N(pages_nohuge)
#define pages_purge_forced JEMALLOC_N(pages_purge_forced)
#define pages_purge_lazy JEMALLOC_N(pages_purge_lazy)
#define pages_purge_process_madvise JEMALLOC_N(pages_purge_process_madvise)
#define pages_set_thp_state JEMALLOC_N(pages_set_thp_state)
#define pages_unmap JEMALLOC_N(pages_unmap)
#define pages_unmark_guards JEMALLOC_N(pages_unmark_guards)
#define system_thp_mode_names JEMALLOC_N(system_thp_mode_names)
#define thp_mode_names JEMALLOC_N(thp_mode_names)
#define peak_event_max JEMALLOC_N(peak_event_max)
#define peak_event_update JEMALLOC_N(peak_event_update)
#define peak_event_zero JEMALLOC_N(peak_event_zero)
#define peak_te_handler JEMALLOC_N(peak_te_handler)
#define lg_prof_sample JEMALLOC_N(lg_prof_sample)
#define opt_lg_prof_interval JEMALLOC_N(opt_lg_prof_interval)
#define opt_lg_prof_sample JEMALLOC_N(opt_lg_prof_sample)
#define opt_prof JEMALLOC_N(opt_prof)
#define opt_prof_accum JEMALLOC_N(opt_prof_accum)
#define opt_prof_active JEMALLOC_N(opt_prof_active)
#define opt_prof_bt_max JEMALLOC_N(opt_prof_bt_max)
#define opt_prof_final JEMALLOC_N(opt_prof_final)
#define opt_prof_gdump JEMALLOC_N(opt_prof_gdump)
#define opt_prof_leak JEMALLOC_N(opt_prof_leak)
#define opt_prof_leak_error JEMALLOC_N(opt_prof_leak_error)
#define opt_prof_pid_namespace JEMALLOC_N(opt_prof_pid_namespace)
#define opt_prof_prefix JEMALLOC_N(opt_prof_prefix)
#define opt_prof_sys_thread_name JEMALLOC_N(opt_prof_sys_thread_name)
#define opt_prof_thread_active_init JEMALLOC_N(opt_prof_thread_active_init)
#define opt_prof_unbias JEMALLOC_N(opt_prof_unbias)
#define prof_active_get JEMALLOC_N(prof_active_get)
#define prof_active_set JEMALLOC_N(prof_active_set)
#define prof_active_state JEMALLOC_N(prof_active_state)
#define prof_alloc_rollback JEMALLOC_N(prof_alloc_rollback)
#define prof_backtrace_hook_get JEMALLOC_N(prof_backtrace_hook_get)
#define prof_backtrace_hook_set JEMALLOC_N(prof_backtrace_hook_set)
#define prof_boot0 JEMALLOC_N(prof_boot0)
#define prof_boot1 JEMALLOC_N(prof_boot1)
#define prof_boot2 JEMALLOC_N(prof_boot2)
#define prof_booted JEMALLOC_N(prof_booted)
#define prof_dump_hook_get JEMALLOC_N(prof_dump_hook_get)
#define prof_dump_hook_set JEMALLOC_N(prof_dump_hook_set)
#define prof_free_sampled_object JEMALLOC_N(prof_free_sampled_object)
#define prof_gdump JEMALLOC_N(prof_gdump)
#define prof_gdump_get JEMALLOC_N(prof_gdump_get)
#define prof_gdump_set JEMALLOC_N(prof_gdump_set)
#define prof_gdump_val JEMALLOC_N(prof_gdump_val)
#define prof_idump JEMALLOC_N(prof_idump)
#define prof_interval JEMALLOC_N(prof_interval)
#define prof_malloc_sample_object JEMALLOC_N(prof_malloc_sample_object)
#define prof_mdump JEMALLOC_N(prof_mdump)
#define prof_postfork_child JEMALLOC_N(prof_postfork_child)
#define prof_postfork_parent JEMALLOC_N(prof_postfork_parent)
#define prof_prefork0 JEMALLOC_N(prof_prefork0)
#define prof_prefork1 JEMALLOC_N(prof_prefork1)
#define prof_sample_free_hook_get JEMALLOC_N(prof_sample_free_hook_get)
#define prof_sample_free_hook_set JEMALLOC_N(prof_sample_free_hook_set)
#define prof_sample_hook_get JEMALLOC_N(prof_sample_hook_get)
#define prof_sample_hook_set JEMALLOC_N(prof_sample_hook_set)
#define prof_sample_te_handler JEMALLOC_N(prof_sample_te_handler)
#define prof_tctx_create JEMALLOC_N(prof_tctx_create)
#define prof_tdata_cleanup JEMALLOC_N(prof_tdata_cleanup)
#define prof_tdata_init JEMALLOC_N(prof_tdata_init)
#define prof_tdata_reinit JEMALLOC_N(prof_tdata_reinit)
#define prof_thread_active_get JEMALLOC_N(prof_thread_active_get)
#define prof_thread_active_init_get JEMALLOC_N(prof_thread_active_init_get)
#define prof_thread_active_init_set JEMALLOC_N(prof_thread_active_init_set)
#define prof_thread_active_set JEMALLOC_N(prof_thread_active_set)
#define prof_thread_name_get JEMALLOC_N(prof_thread_name_get)
#define prof_thread_name_set JEMALLOC_N(prof_thread_name_set)
#define tsd_prof_sample_event_wait_get JEMALLOC_N(tsd_prof_sample_event_wait_get)
#define bt2gctx_mtx JEMALLOC_N(bt2gctx_mtx)
#define gctx_locks JEMALLOC_N(gctx_locks)
#define prof_bt_hash JEMALLOC_N(prof_bt_hash)
#define prof_bt_keycomp JEMALLOC_N(prof_bt_keycomp)
#define prof_data_init JEMALLOC_N(prof_data_init)
#define prof_dump_impl JEMALLOC_N(prof_dump_impl)
#define prof_dump_mtx JEMALLOC_N(prof_dump_mtx)
#define prof_lookup JEMALLOC_N(prof_lookup)
#define prof_reset JEMALLOC_N(prof_reset)
#define prof_shifted_unbiased_cnt JEMALLOC_N(prof_shifted_unbiased_cnt)
#define prof_tctx_try_destroy JEMALLOC_N(prof_tctx_try_destroy)
#define prof_tdata_detach JEMALLOC_N(prof_tdata_detach)
#define prof_tdata_init_impl JEMALLOC_N(prof_tdata_init_impl)
#define prof_thread_name_set_impl JEMALLOC_N(prof_thread_name_set_impl)
#define prof_unbias_map_init JEMALLOC_N(prof_unbias_map_init)
#define prof_unbiased_sz JEMALLOC_N(prof_unbiased_sz)
#define tdata_locks JEMALLOC_N(tdata_locks)
#define tdatas_mtx JEMALLOC_N(tdatas_mtx)
#define log_mtx JEMALLOC_N(log_mtx)
#define opt_prof_log JEMALLOC_N(opt_prof_log)
#define prof_log_init JEMALLOC_N(prof_log_init)
#define prof_log_start JEMALLOC_N(prof_log_start)
#define prof_log_stop JEMALLOC_N(prof_log_stop)
#define prof_try_log JEMALLOC_N(prof_try_log)
#define edata_prof_recent_alloc_init JEMALLOC_N(edata_prof_recent_alloc_init)
#define opt_prof_recent_alloc_max JEMALLOC_N(opt_prof_recent_alloc_max)
#define prof_recent_alloc JEMALLOC_N(prof_recent_alloc)
#define prof_recent_alloc_dump JEMALLOC_N(prof_recent_alloc_dump)
#define prof_recent_alloc_list JEMALLOC_N(prof_recent_alloc_list)
#define prof_recent_alloc_max_ctl_read JEMALLOC_N(prof_recent_alloc_max_ctl_read)
#define prof_recent_alloc_max_ctl_write JEMALLOC_N(prof_recent_alloc_max_ctl_write)
#define prof_recent_alloc_mtx JEMALLOC_N(prof_recent_alloc_mtx)
#define prof_recent_alloc_prepare JEMALLOC_N(prof_recent_alloc_prepare)
#define prof_recent_alloc_reset JEMALLOC_N(prof_recent_alloc_reset)
#define prof_recent_dump_mtx JEMALLOC_N(prof_recent_dump_mtx)
#define prof_recent_init JEMALLOC_N(prof_recent_init)
#define opt_prof_stats JEMALLOC_N(opt_prof_stats)
#define prof_stats_dec JEMALLOC_N(prof_stats_dec)
#define prof_stats_get_accum JEMALLOC_N(prof_stats_get_accum)
#define prof_stats_get_live JEMALLOC_N(prof_stats_get_live)
#define prof_stats_inc JEMALLOC_N(prof_stats_inc)
#define prof_stats_mtx JEMALLOC_N(prof_stats_mtx)
#define bt_init JEMALLOC_N(bt_init)
#define prof_backtrace JEMALLOC_N(prof_backtrace)
#define prof_base JEMALLOC_N(prof_base)
#define prof_dump_filename_mtx JEMALLOC_N(prof_dump_filename_mtx)
#define prof_dump_open_file JEMALLOC_N(prof_dump_open_file)
#define prof_dump_open_maps JEMALLOC_N(prof_dump_open_maps)
#define prof_dump_write_file JEMALLOC_N(prof_dump_write_file)
#define prof_fdump_impl JEMALLOC_N(prof_fdump_impl)
#define prof_gdump_impl JEMALLOC_N(prof_gdump_impl)
#define prof_get_default_filename JEMALLOC_N(prof_get_default_filename)
#define prof_getpid JEMALLOC_N(prof_getpid)
#define prof_hooks_init JEMALLOC_N(prof_hooks_init)
#define prof_idump_impl JEMALLOC_N(prof_idump_impl)
#define prof_mdump_impl JEMALLOC_N(prof_mdump_impl)
#define prof_prefix_set JEMALLOC_N(prof_prefix_set)
#define prof_sys_thread_name_fetch JEMALLOC_N(prof_sys_thread_name_fetch)
#define prof_sys_thread_name_read JEMALLOC_N(prof_sys_thread_name_read)
#define prof_unwind_init JEMALLOC_N(prof_unwind_init)
#define psset_init JEMALLOC_N(psset_init)
#define psset_insert JEMALLOC_N(psset_insert)
#define psset_pick_alloc JEMALLOC_N(psset_pick_alloc)
#define psset_pick_hugify JEMALLOC_N(psset_pick_hugify)
#define psset_pick_purge JEMALLOC_N(psset_pick_purge)
#define psset_remove JEMALLOC_N(psset_remove)
#define psset_stats_accum JEMALLOC_N(psset_stats_accum)
#define psset_update_begin JEMALLOC_N(psset_update_begin)
#define psset_update_end JEMALLOC_N(psset_update_end)
#define rtree_ctx_data_init JEMALLOC_N(rtree_ctx_data_init)
#define rtree_leaf_elm_lookup_hard JEMALLOC_N(rtree_leaf_elm_lookup_hard)
#define rtree_new JEMALLOC_N(rtree_new)
#define safety_check_fail JEMALLOC_N(safety_check_fail)
#define safety_check_fail_sized_dealloc JEMALLOC_N(safety_check_fail_sized_dealloc)
#define sc_boot JEMALLOC_N(sc_boot)
#define sc_data_init JEMALLOC_N(sc_data_init)
#define sc_data_update_slab_size JEMALLOC_N(sc_data_update_slab_size)
#define sec_alloc JEMALLOC_N(sec_alloc)
#define sec_calc_nallocs_for_size JEMALLOC_N(sec_calc_nallocs_for_size)
#define sec_dalloc JEMALLOC_N(sec_dalloc)
#define sec_fill JEMALLOC_N(sec_fill)
#define sec_flush JEMALLOC_N(sec_flush)
#define sec_init JEMALLOC_N(sec_init)
#define sec_mutex_stats_read JEMALLOC_N(sec_mutex_stats_read)
#define sec_postfork_child JEMALLOC_N(sec_postfork_child)
#define sec_postfork_parent JEMALLOC_N(sec_postfork_parent)
#define sec_prefork2 JEMALLOC_N(sec_prefork2)
#define sec_shard_pick JEMALLOC_N(sec_shard_pick)
#define sec_stats_merge JEMALLOC_N(sec_stats_merge)
#define sec_stats_merge_pszind JEMALLOC_N(sec_stats_merge_pszind)
#define opt_stats_interval JEMALLOC_N(opt_stats_interval)
#define opt_stats_interval_opts JEMALLOC_N(opt_stats_interval_opts)
#define opt_stats_print JEMALLOC_N(opt_stats_print)
#define opt_stats_print_opts JEMALLOC_N(opt_stats_print_opts)
#define stats_boot JEMALLOC_N(stats_boot)
#define stats_interval_accum_batch JEMALLOC_N(stats_interval_accum_batch)
#define stats_interval_te_handler JEMALLOC_N(stats_interval_te_handler)
#define stats_postfork_child JEMALLOC_N(stats_postfork_child)
#define stats_postfork_parent JEMALLOC_N(stats_postfork_parent)
#define stats_prefork JEMALLOC_N(stats_prefork)
#define stats_print JEMALLOC_N(stats_print)
#define sz_boot JEMALLOC_N(sz_boot)
#define sz_index2size_tab JEMALLOC_N(sz_index2size_tab)
#define sz_large_pad JEMALLOC_N(sz_large_pad)
#define sz_pind2sz_tab JEMALLOC_N(sz_pind2sz_tab)
#define sz_psz_quantize_ceil JEMALLOC_N(sz_psz_quantize_ceil)
#define sz_psz_quantize_floor JEMALLOC_N(sz_psz_quantize_floor)
#define sz_size2index_tab JEMALLOC_N(sz_size2index_tab)
#define global_do_not_change_tcache_maxclass JEMALLOC_N(global_do_not_change_tcache_maxclass)
#define global_do_not_change_tcache_nbins JEMALLOC_N(global_do_not_change_tcache_nbins)
#define opt_tcache JEMALLOC_N(opt_tcache)
#define opt_tcache_gc_incr_bytes JEMALLOC_N(opt_tcache_gc_incr_bytes)
#define opt_tcache_max JEMALLOC_N(opt_tcache_max)
#define tcache_alloc_small_hard JEMALLOC_N(tcache_alloc_small_hard)
#define tcache_arena_associate JEMALLOC_N(tcache_arena_associate)
#define tcache_arena_reassociate JEMALLOC_N(tcache_arena_reassociate)
#define tcache_assert_initialized JEMALLOC_N(tcache_assert_initialized)
#define tcache_bin_flush_large JEMALLOC_N(tcache_bin_flush_large)
#define tcache_bin_flush_small JEMALLOC_N(tcache_bin_flush_small)
#define tcache_bin_flush_stashed JEMALLOC_N(tcache_bin_flush_stashed)
#define tcache_bin_info_default_init JEMALLOC_N(tcache_bin_info_default_init)
#define tcache_bin_ncached_max_read JEMALLOC_N(tcache_bin_ncached_max_read)
#define tcache_bins_ncached_max_write JEMALLOC_N(tcache_bins_ncached_max_write)
#define tcache_boot JEMALLOC_N(tcache_boot)
#define tcache_cleanup JEMALLOC_N(tcache_cleanup)
#define tcache_create_explicit JEMALLOC_N(tcache_create_explicit)
#define tcache_enabled_set JEMALLOC_N(tcache_enabled_set)
#define tcache_flush JEMALLOC_N(tcache_flush)
#define tcache_gc_te_handler JEMALLOC_N(tcache_gc_te_handler)
#define tcache_postfork_arena_descriptor JEMALLOC_N(tcache_postfork_arena_descriptor)
#define tcache_postfork_child JEMALLOC_N(tcache_postfork_child)
#define tcache_postfork_parent JEMALLOC_N(tcache_postfork_parent)
#define tcache_prefork JEMALLOC_N(tcache_prefork)
#define tcache_salloc JEMALLOC_N(tcache_salloc)
#define tcache_stack_alloc JEMALLOC_N(tcache_stack_alloc)
#define tcaches JEMALLOC_N(tcaches)
#define tcaches_create JEMALLOC_N(tcaches_create)
#define tcaches_destroy JEMALLOC_N(tcaches_destroy)
#define tcaches_flush JEMALLOC_N(tcaches_flush)
#define thread_tcache_max_set JEMALLOC_N(thread_tcache_max_set)
#define tsd_tcache_enabled_data_init JEMALLOC_N(tsd_tcache_enabled_data_init)
#define test_hooks_arena_new_hook JEMALLOC_N(test_hooks_arena_new_hook)
#define test_hooks_libc_hook JEMALLOC_N(test_hooks_libc_hook)
#define test_hooks_safety_check_abort JEMALLOC_N(test_hooks_safety_check_abort)
#define te_adjust_thresholds_helper JEMALLOC_N(te_adjust_thresholds_helper)
#define te_assert_invariants_debug JEMALLOC_N(te_assert_invariants_debug)
#define te_event_trigger JEMALLOC_N(te_event_trigger)
#define te_recompute_fast_threshold JEMALLOC_N(te_recompute_fast_threshold)
#define tsd_te_init JEMALLOC_N(tsd_te_init)
#define experimental_thread_events_boot JEMALLOC_N(experimental_thread_events_boot)
#define te_alloc_handlers JEMALLOC_N(te_alloc_handlers)
#define te_dalloc_handlers JEMALLOC_N(te_dalloc_handlers)
#define te_register_user_handler JEMALLOC_N(te_register_user_handler)
#define te_user_event_enabled JEMALLOC_N(te_user_event_enabled)
#define ticker_geom_table JEMALLOC_N(ticker_geom_table)
#define malloc_tsd_boot0 JEMALLOC_N(malloc_tsd_boot0)
#define malloc_tsd_boot1 JEMALLOC_N(malloc_tsd_boot1)
#define malloc_tsd_dalloc JEMALLOC_N(malloc_tsd_dalloc)
#define malloc_tsd_malloc JEMALLOC_N(malloc_tsd_malloc)
#define tsd_booted JEMALLOC_N(tsd_booted)
#define tsd_cleanup JEMALLOC_N(tsd_cleanup)
#define tsd_fetch_slow JEMALLOC_N(tsd_fetch_slow)
#define tsd_slow_update JEMALLOC_N(tsd_slow_update)
#define tsd_state_set JEMALLOC_N(tsd_state_set)
#define tsd_tls JEMALLOC_N(tsd_tls)
#define tsd_tsd JEMALLOC_N(tsd_tsd)
#define multi_setting_parse_next JEMALLOC_N(multi_setting_parse_next)
#define witness_depth_error JEMALLOC_N(witness_depth_error)
#define witness_init JEMALLOC_N(witness_init)
#define witness_lock_error JEMALLOC_N(witness_lock_error)
#define witness_not_owner_error JEMALLOC_N(witness_not_owner_error)
#define witness_owner_error JEMALLOC_N(witness_owner_error)
#define witness_postfork_child JEMALLOC_N(witness_postfork_child)
#define witness_postfork_parent JEMALLOC_N(witness_postfork_parent)
#define witness_prefork JEMALLOC_N(witness_prefork)
#define witnesses_cleanup JEMALLOC_N(witnesses_cleanup)
]==],
            ["mcpp_generated/private/jemalloc/internal/public_namespace.h"] = [==[
#define je_aligned_alloc JEMALLOC_N(aligned_alloc)
#define je_calloc JEMALLOC_N(calloc)
#define je_dallocx JEMALLOC_N(dallocx)
#define je_free JEMALLOC_N(free)
#define je_free_sized JEMALLOC_N(free_sized)
#define je_free_aligned_sized JEMALLOC_N(free_aligned_sized)
#define je_mallctl JEMALLOC_N(mallctl)
#define je_mallctlbymib JEMALLOC_N(mallctlbymib)
#define je_mallctlnametomib JEMALLOC_N(mallctlnametomib)
#define je_malloc JEMALLOC_N(malloc)
#define je_malloc_conf JEMALLOC_N(malloc_conf)
#define je_malloc_conf_2_conf_harder JEMALLOC_N(malloc_conf_2_conf_harder)
#define je_malloc_message JEMALLOC_N(malloc_message)
#define je_malloc_stats_print JEMALLOC_N(malloc_stats_print)
#define je_malloc_usable_size JEMALLOC_N(malloc_usable_size)
#define je_mallocx JEMALLOC_N(mallocx)
#define je_smallocx_7a34f18502e7b222724097cdcd499b437d189acc JEMALLOC_N(smallocx_7a34f18502e7b222724097cdcd499b437d189acc)
#define je_nallocx JEMALLOC_N(nallocx)
#define je_posix_memalign JEMALLOC_N(posix_memalign)
#define je_rallocx JEMALLOC_N(rallocx)
#define je_realloc JEMALLOC_N(realloc)
#define je_sallocx JEMALLOC_N(sallocx)
#define je_sdallocx JEMALLOC_N(sdallocx)
#define je_xallocx JEMALLOC_N(xallocx)
#define je_memalign JEMALLOC_N(memalign)
#define je_valloc JEMALLOC_N(valloc)
#define je_pvalloc JEMALLOC_N(pvalloc)
]==],
        },
        include_dirs         = { "mcpp_generated/public", "mcpp_generated/private", "*/include" },
        private_include_dirs = { "mcpp_generated/private", "*/include" },
        cflags          = { "-D_REENTRANT", "-funroll-loops" },
        sources         = {
            "*/src/jemalloc.c",
            "*/src/jemalloc_fork.c",
            "*/src/jemalloc_init.c",
            "*/src/arena.c",
            "*/src/arenas_management.c",
            "*/src/background_thread.c",
            "*/src/base.c",
            "*/src/bin.c",
            "*/src/bin_info.c",
            "*/src/bitmap.c",
            "*/src/buf_writer.c",
            "*/src/cache_bin.c",
            "*/src/ckh.c",
            "*/src/counter.c",
            "*/src/ctl.c",
            "*/src/decay.c",
            "*/src/div.c",
            "*/src/ecache.c",
            "*/src/edata.c",
            "*/src/edata_cache.c",
            "*/src/ehooks.c",
            "*/src/emap.c",
            "*/src/eset.c",
            "*/src/exp_grow.c",
            "*/src/extent.c",
            "*/src/extent_dss.c",
            "*/src/extent_mmap.c",
            "*/src/fxp.c",
            "*/src/san.c",
            "*/src/san_bump.c",
            "*/src/hpa.c",
            "*/src/hpa_central.c",
            "*/src/hpa_hooks.c",
            "*/src/hpa_utils.c",
            "*/src/hpdata.c",
            "*/src/inspect.c",
            "*/src/large.c",
            "*/src/log.c",
            "*/src/malloc_dispatch.c",
            "*/src/malloc_io.c",
            "*/src/conf.c",
            "*/src/mutex.c",
            "*/src/nstime.c",
            "*/src/pa.c",
            "*/src/pa_extra.c",
            "*/src/pac.c",
            "*/src/pages.c",
            "*/src/peak_event.c",
            "*/src/prof.c",
            "*/src/prof_data.c",
            "*/src/prof_log.c",
            "*/src/prof_recent.c",
            "*/src/prof_stats.c",
            "*/src/prof_sys.c",
            "*/src/psset.c",
            "*/src/rtree.c",
            "*/src/safety_check.c",
            "*/src/sc.c",
            "*/src/sec.c",
            "*/src/stats.c",
            "*/src/sz.c",
            "*/src/tcache.c",
            "*/src/test_hooks.c",
            "*/src/thread_event.c",
            "*/src/thread_event_registry.c",
            "*/src/ticker.c",
            "*/src/tsd.c",
            "*/src/util.c",
            "*/src/witness.c",
        },
        targets         = { jemalloc = { kind = "lib" } },
        deps            = {},
        linux           = {
            cflags  = { "-D_GNU_SOURCE", "-pthread" },
            ldflags = { "-pthread", "-ldl", "-lm" },
        },
    },
}
