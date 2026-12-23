-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.hdf5 — HDF5 2.3.0, the hierarchical data format and its library (BSD-3-Clause), with the high-level library
-- (hdf5_hl.h). Serial and not thread-safe, as upstream's default build; the deflate filter is compat.zlib's, and there
-- is no szip. HDF5 2.x finds the properties of the native types when the library starts, so no program runs at build
-- time: what is written here is H5pubconf.h and the empty build-settings string.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "hdf5",
    description = "HDF5 data format library with its high-level interface (static)",
    licenses    = { "BSD-3-Clause" },
    repo        = "https://github.com/HDFGroup/hdf5",
    type        = "package",

    xpm = {
        linux = {
            ["2.3.0"] = {
                url    = {
                    GLOBAL = "https://github.com/HDFGroup/hdf5/releases/download/2.3.0/hdf5-2.3.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/hdf5/releases/download/2.3.0/hdf5-2.3.0.tar.gz",
                },
                sha256 = "cd462ef0578927ae75f9e010a806b0dd28f19152db2abf6919cb94f9d5b9b8b0",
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
        c_standard      = "c11",
        license_files   = { "*/LICENSE" },
        include_dirs    = { "*/src", "*/src/H5FDsubfiling", "*/hl/src", "mcpp_generated/include" },
        generated_files = {
            ["mcpp_generated/include/H5pubconf.h"] = [==[
#ifndef H5pubconf_H
#define H5pubconf_H
/* The configuration of HDF5 2.3.0 as compat.hdf5 builds it, decided by the preprocessor. It follows what upstream's
 * CMake configuration finds on Linux, macOS and Windows (64-bit): no parallel I/O, not thread-safe, the deflate
 * filter by zlib, no szip, no S3, HDFS, mirror, direct or subfiling file drivers, the high-level library included. */

#define H5_PACKAGE "hdf5"
#define H5_PACKAGE_BUGREPORT "help@hdfgroup.org"
#define H5_PACKAGE_NAME "HDF5"
#define H5_PACKAGE_STRING "HDF5 2.3.0"
#define H5_PACKAGE_TARNAME "hdf5"
#define H5_PACKAGE_URL "https://www.hdfgroup.org"
#define H5_PACKAGE_VERSION "2.3.0"
#define H5_VERSION "2.3.0"

#define H5_HAVE_FILTER_DEFLATE 1
#define H5_HAVE_LIBZ 1
#define H5_HAVE_ZLIB_H 1
#define H5_INCLUDE_HL 1
#define H5_IGNORE_DISABLED_FILE_LOCKS 1
#define H5_USE_FILE_LOCKING 1
#define H5_WANT_DATA_ACCURACY 1
#define H5_WANT_DCONV_EXCEPTION 1
#define H5_LDOUBLE_TO_LLONG_ACCURATE 1
#define H5_LLONG_TO_LDOUBLE_CORRECT 1
#define H5_LDOUBLE_TO_FLOAT16_CORRECT 1

#define H5_SIZEOF_BOOL 1
#define H5_SIZEOF_CHAR 1
#define H5_SIZEOF_SHORT 2
#define H5_SIZEOF_INT 4
#define H5_SIZEOF_UNSIGNED 4
#define H5_SIZEOF_LONG_LONG 8
#define H5_SIZEOF_FLOAT 4
#define H5_SIZEOF_DOUBLE 8
#define H5_SIZEOF_SIZE_T 8
#define H5_SIZEOF_SSIZE_T 8
#define H5_SIZEOF_PTRDIFF_T 8
#define H5_SIZEOF_TIME_T 8
#define H5_SIZEOF_INT8_T 1
#define H5_SIZEOF_INT16_T 2
#define H5_SIZEOF_INT32_T 4
#define H5_SIZEOF_INT64_T 8
#define H5_SIZEOF_UINT8_T 1
#define H5_SIZEOF_UINT16_T 2
#define H5_SIZEOF_UINT32_T 4
#define H5_SIZEOF_UINT64_T 8
#define H5_SIZEOF_INT_LEAST8_T 1
#define H5_SIZEOF_INT_LEAST16_T 2
#define H5_SIZEOF_INT_LEAST32_T 4
#define H5_SIZEOF_INT_LEAST64_T 8
#define H5_SIZEOF_UINT_LEAST8_T 1
#define H5_SIZEOF_UINT_LEAST16_T 2
#define H5_SIZEOF_UINT_LEAST32_T 4
#define H5_SIZEOF_UINT_LEAST64_T 8
#define H5_SIZEOF_INT_FAST8_T 1
#define H5_SIZEOF_INT_FAST64_T 8
#define H5_SIZEOF_UINT_FAST8_T 1
#define H5_SIZEOF_UINT_FAST64_T 8

#ifdef _WIN32
#define H5_HAVE_WIN32_API 1
#ifdef _MSC_VER
#define H5_HAVE_VISUAL_STUDIO 1
#endif
#define H5_DEFAULT_PLUGINDIR "%ALLUSERSPROFILE%\\hdf5\\lib\\plugin"
#define H5_HAVE_LIBM 1
#define H5_HAVE_LIBWS2_32 1
#define H5_HAVE_STRDUP 1
#define H5_HAVE_GETHOSTNAME 1
#define H5_HAVE_GETCONSOLESCREENBUFFERINFO 1
#define H5_HAVE_TIMEZONE 1
#define H5_HAVE_GETTIMEOFDAY 1
#define H5_HAVE_SYS_STAT_H 1
#define H5_SIZEOF_LONG 4
#define H5_SIZEOF_OFF_T 4
#define H5_SIZEOF_LONG_DOUBLE 8
#define H5_SIZEOF_INT_FAST16_T 4
#define H5_SIZEOF_INT_FAST32_T 4
#define H5_SIZEOF_UINT_FAST16_T 4
#define H5_SIZEOF_UINT_FAST32_T 4
#define H5_SIZEOF__FLOAT16 0
/* The UCRT's <complex.h> takes its own structure types (_Fcomplex), under clang too: HDF5 uses those there,
 * and C99's only where the C library is not Microsoft's. */
#define H5_HAVE_COMPLEX_NUMBERS 1
#define H5_SIZEOF_FLOAT_COMPLEX 8
#define H5_SIZEOF_DOUBLE_COMPLEX 16
#define H5_SIZEOF_LONG_DOUBLE_COMPLEX 16
#ifndef _MSC_VER
#define H5_HAVE_C99_COMPLEX_NUMBERS 1
#endif
#if !defined(_MSC_VER) || defined(__clang__)
#define H5_HAVE_ATTRIBUTE 1
#endif

#else /* Linux and macOS */

#define H5_DEFAULT_PLUGINDIR "/usr/local/hdf5/lib/plugin"
#define H5_HAVE_ALARM 1
#define H5_HAVE_ARPA_INET_H 1
#define H5_HAVE_ASPRINTF 1
#define H5_HAVE_ATTRIBUTE 1
#define H5_HAVE_C99_COMPLEX_NUMBERS 1
#define H5_HAVE_COMPLEX_NUMBERS 1
#define H5_HAVE_CLOCK_GETTIME 1
#define H5_HAVE_DIRENT_H 1
#define H5_HAVE_DLFCN_H 1
#define H5_HAVE_FCNTL 1
#define H5_HAVE_FLOCK 1
#define H5_HAVE_FORK 1
#define H5_HAVE_GETHOSTNAME 1
#define H5_HAVE_GETRUSAGE 1
#define H5_HAVE_GETTIMEOFDAY 1
#define H5_HAVE_IOCTL 1
#define H5_HAVE_LIBDL 1
#define H5_HAVE_LIBM 1
#define H5_HAVE_NETDB_H 1
#define H5_HAVE_NETINET_IN_H 1
#define H5_HAVE_PREADWRITE 1
#define H5_HAVE_PTHREAD_H 1
#define H5_HAVE_PWD_H 1
#define H5_HAVE_QSORT_REENTRANT 1
#define H5_HAVE_STAT_ST_BLOCKS 1
#define H5_HAVE_STDATOMIC_H 1
#define H5_HAVE_STRCASESTR 1
#define H5_HAVE_STRDUP 1
#define H5_HAVE_SYMLINK 1
#define H5_HAVE_SYS_FILE_H 1
#define H5_HAVE_SYS_IOCTL_H 1
#define H5_HAVE_SYS_RESOURCE_H 1
#define H5_HAVE_SYS_SOCKET_H 1
#define H5_HAVE_SYS_STAT_H 1
#define H5_HAVE_SYS_TIME_H 1
#define H5_HAVE_THREADS 1
#define H5_HAVE_TIOCGETD 1
#define H5_HAVE_TIOCGWINSZ 1
#define H5_HAVE_TMPFILE 1
#define H5_HAVE_TM_GMTOFF 1
#define H5_HAVE_UNISTD_H 1
#define H5_HAVE_VASPRINTF 1
#define H5_HAVE_WAITPID 1
#define H5_SIZEOF_LONG 8
#define H5_SIZEOF_OFF_T 8
#define H5_SIZEOF_FLOAT_COMPLEX 8
#define H5_SIZEOF_DOUBLE_COMPLEX 16
#ifdef __APPLE__
#define H5_HAVE_DARWIN 1
#define H5_SIZEOF_INT_FAST16_T 2
#define H5_SIZEOF_INT_FAST32_T 4
#define H5_SIZEOF_UINT_FAST16_T 2
#define H5_SIZEOF_UINT_FAST32_T 4
#else
#define H5_HAVE_TIMEZONE 1
#define H5_SIZEOF_INT_FAST16_T 8
#define H5_SIZEOF_INT_FAST32_T 8
#define H5_SIZEOF_UINT_FAST16_T 8
#define H5_SIZEOF_UINT_FAST32_T 8
#endif
#if defined(__APPLE__) && defined(__aarch64__)
#define H5_SIZEOF_LONG_DOUBLE 8
#define H5_SIZEOF_LONG_DOUBLE_COMPLEX 16
#else
#define H5_SIZEOF_LONG_DOUBLE 16
#define H5_SIZEOF_LONG_DOUBLE_COMPLEX 32
#endif
/* _Float16, where the compiler has it (x86_64 with SSE2, aarch64). */
#if defined(__FLT16_MANT_DIG__)
#define H5_HAVE__FLOAT16 1
#define H5_SIZEOF__FLOAT16 2
#else
#define H5_SIZEOF__FLOAT16 0
#endif

#endif
#endif
]==],
            ["mcpp_generated/src/H5build_settings.c"] = "const char H5build_settings[] = \"\";\n",
        },
        sources         = {
            "*/src/*.c",
            "*/hl/src/*.c",
            "mcpp_generated/src/H5build_settings.c",
        },
        linux           = {
            cflags  = { "-D_GNU_SOURCE", "-D_POSIX_C_SOURCE=200809L", "-D_LARGEFILE_SOURCE",
                        "-D_FILE_OFFSET_BITS=64" },
            ldflags = { "-lm", "-ldl", "-lpthread" },
        },
        windows         = {
            cflags  = { "-D_CRT_SECURE_NO_WARNINGS", "-D_CRT_NONSTDC_NO_DEPRECATE" },
            runtime = { libraries = { "ws2_32", "wsock32", "shlwapi", "advapi32", "user32" } },
        },
        target_cfg      = {
            ["cfg(compiler = \"msvc\")"] = { cflags = { "/std:c17" } },
        },
        targets         = { hdf5 = { kind = "lib" } },
        deps            = { ["compat.zlib"] = "^1.3.2" },
    },
}
