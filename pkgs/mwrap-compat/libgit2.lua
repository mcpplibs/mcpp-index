-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.libgit2 — libgit2 1.9.7 static C library (GPL-2.0-only WITH GCC-exception-2.0 / linking exception).
--
-- Form B source-built package compiling libgit2 core + util + its xdiff against `compat.zlib`, `compat.llhttp` and
-- `compat.pcre2` (all platforms). The copies of llhttp and PCRE2 that libgit2 carries are not built: a program that
-- also uses `compat.pcre2` (glib) or `compat.llhttp` stopped at `duplicate symbol: pcre2_maketables_free_8`.
--   * linux, openkal — `compat.mbedtls` (`GIT_MBEDTLS=1`, default cert bundle `/etc/ssl/certs/ca-certificates.crt`;
--     a program states another one with `git_libgit2_opts(GIT_OPT_SET_SSL_CERT_LOCATIONS, file, dir)`)
--   * macosx  — Apple `SecureTransport` (`Security.framework`, `CoreFoundation.framework`, `-liconv`)
--   * windows — Windows `WinHTTP` (`winhttp`, `urlmon`, `rpcrt4`, `crypt32`, `ole32`, `ws2_32`, `advapi32`, `secur32`)
--
-- `src/util/hash/collisiondetect.c` (`sha1dc`) + `src/util/hash/builtin.c` (`rfc6234`)
-- provide uniform SHA-1 / SHA-256 across all platforms without extra crypto headers.
-- Consumers only see `*/include` (`<git2.h>`); internal directories sit in both
-- platform `include_dirs` and `private_include_dirs` (matching `compat.thorvg`).
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "libgit2",
    description = "Cross-platform, linkable library implementation of Git",
    licenses    = { "GPL-2.0-only WITH GCC-exception-2.0" },
    repo        = "https://github.com/libgit2/libgit2",
    type        = "package",

    xpm = {
        linux = {
            ["1.9.7"] = {
                url    = {
                    GLOBAL = "https://github.com/libgit2/libgit2/archive/refs/tags/v1.9.7.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/libgit2/releases/download/1.9.7/libgit2-1.9.7.tar.gz",
                },
                sha256 = "1a4fbe7589e814777ae76b64734ad80f4ecad22cd33a22682a2aaea4ae5375e7",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                -- 2: openkal; compat.llhttp and compat.pcre2 in place of the carried copies.
                -- 3: compat.pcre2 on macOS and Windows too; Windows system libraries by name, for cl.exe.
                revision = 3,
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language      = "c++23",
        import_std    = false,
        c_standard    = "c11",
        license_files = { "*/COPYING" },
        include_dirs  = { "*/include" },

        cflags = {
            "-DHAVE_CONFIG_H",
            "-DPCRE2_CODE_UNIT_WIDTH=8",
            "-DPCRE2_STATIC",
            "-DPCRE2_EXPORT=",
            "-DPCRE2_EXP_DECL=",
            "-DPCRE2_EXP_DEFN=",
            "-DSHA1DC_NO_STANDARD_INCLUDES=1",
            "-DSHA1DC_CUSTOM_INCLUDE_SHA1_C=\\\"git2_util.h\\\"",
            "-DSHA1DC_CUSTOM_INCLUDE_UBC_CHECK_C=\\\"git2_util.h\\\"",
        },

        generated_files = {
            ["mcpp_generated/gen_headers/experimental.h"] = "#ifndef INCLUDE_experimental_h__\n#define INCLUDE_experimental_h__\n/* #undef GIT_EXPERIMENTAL_SHA256 */\n#endif\n",
            ["mcpp_generated/gen_headers/git2_features.h"] = [==[
#ifndef INCLUDE_features_h__
#define INCLUDE_features_h__

#define GIT_THREADS 1
#if defined(__LP64__) || defined(_WIN64) || defined(__x86_64__) || defined(__aarch64__)
#define GIT_ARCH_64 1
#else
#define GIT_ARCH_32 1
#endif

#define GIT_USE_NSEC 1

#if defined(_WIN32) && !defined(__CYGWIN__)
#define GIT_IO_WSAPOLL 1
#define GIT_QSORT_MSC 1
#define GIT_HTTPS 1
#define GIT_WINHTTP 1
#elif defined(__APPLE__)
#define GIT_USE_STAT_MTIMESPEC 1
#define GIT_USE_STAT_ATIMESPEC 1
#define GIT_USE_FUTIMENS 1
#define GIT_IO_POLL 1
#define GIT_QSORT_BSD 1
#define GIT_HTTPS 1
#define GIT_SECURE_TRANSPORT 1
#define GIT_USE_ICONV 1
#else
#define GIT_USE_STAT_MTIM 1
#define GIT_USE_STAT_MTIME_NSEC 1
#define GIT_USE_FUTIMENS 1
#define GIT_IO_POLL 1
#if defined(__GLIBC__)
#define GIT_QSORT_GNU 1
#endif
#define GIT_HTTPS 1
#define GIT_MBEDTLS 1
#endif

#define GIT_REGEX_PCRE2 1
#define GIT_HTTPPARSER_LLHTTP 1
#define GIT_SHA1_COLLISIONDETECT 1
#define GIT_SHA256_BUILTIN 1
#define GIT_COMPRESSION_ZLIB 1

#endif
]==],
        },

        sources = {
            "*/src/libgit2/*.c",
            "*/src/libgit2/streams/*.c",
            "*/src/libgit2/transports/*.c",
            "*/src/util/*.c",
            "*/src/util/allocators/*.c",
            "*/src/util/hash.c",
            "*/src/util/hash/collisiondetect.c",
            "*/src/util/hash/sha1dc/*.c",
            "*/src/util/hash/builtin.c",
            "*/src/util/hash/rfc6234/*.c",
            "*/deps/xdiff/*.c",
        },

        linux = {
            sources = { "*/src/util/unix/*.c" },
            include_dirs = {
                "mcpp_generated/gen_headers",
                "*/src/libgit2",
                "*/src/util",
                "*/deps/xdiff",
            },
            private_include_dirs = {
                "mcpp_generated/gen_headers",
                "*/src/libgit2",
                "*/src/util",
                "*/deps/xdiff",
            },
            cflags  = { "-D_GNU_SOURCE", "-DGIT_DEFAULT_CERT_LOCATION=\\\"/etc/ssl/certs/ca-certificates.crt\\\"" },
            deps    = { ["compat.zlib"] = "^1.3.2", ["compat.mbedtls"] = "^3.6.8", ["compat.llhttp"] = "^9.5.0", ["compat.pcre2"] = "^10.44" },
            ldflags = { "-lpthread" },
        },

        -- An ok image (openkal SPEC 12) reads its own block, and the `linux` one when a package has none.
        -- openkal-musl supplies the same POSIX surface with its threads in the C library, and ships no
        -- libpthread archive: `-lpthread` stopped the link with `unable to find library -lpthread`.
        openkal = {
            sources = { "*/src/util/unix/*.c" },
            include_dirs = {
                "mcpp_generated/gen_headers",
                "*/src/libgit2",
                "*/src/util",
                "*/deps/xdiff",
            },
            private_include_dirs = {
                "mcpp_generated/gen_headers",
                "*/src/libgit2",
                "*/src/util",
                "*/deps/xdiff",
            },
            cflags  = { "-D_GNU_SOURCE", "-DGIT_DEFAULT_CERT_LOCATION=\\\"/etc/ssl/certs/ca-certificates.crt\\\"" },
            deps    = { ["compat.zlib"] = "^1.3.2", ["compat.mbedtls"] = "^3.6.8", ["compat.llhttp"] = "^9.5.0", ["compat.pcre2"] = "^10.44" },
            ldflags = { },
        },

        macosx = {
            sources = { "*/src/util/unix/*.c" },
            include_dirs = {
                "mcpp_generated/gen_headers",
                "*/src/libgit2",
                "*/src/util",
                "*/deps/xdiff",
            },
            private_include_dirs = {
                "mcpp_generated/gen_headers",
                "*/src/libgit2",
                "*/src/util",
                "*/deps/xdiff",
            },
            cflags  = { "-D_DARWIN_C_SOURCE", "-Wno-deprecated-declarations" },
            deps    = { ["compat.zlib"] = "^1.3.2", ["compat.llhttp"] = "^9.5.0", ["compat.pcre2"] = "^10.44" },
            ldflags = { "-lpthread", "-liconv", "-framework", "CoreFoundation", "-framework", "Security" },
        },

        windows = {
            sources = {
                "*/src/util/win32/*.c",
                "!*/src/util/win32/precompiled.c",
            },
            include_dirs = {
                "mcpp_generated/gen_headers",
                "*/src/libgit2",
                "*/src/util",
                "*/deps/xdiff",
            },
            private_include_dirs = {
                "mcpp_generated/gen_headers",
                "*/src/libgit2",
                "*/src/util",
                "*/deps/xdiff",
            },
            cflags  = { "-DWIN32_LEAN_AND_MEAN", "-DNOMINMAX", "-D_CRT_SECURE_NO_WARNINGS", "-D_CRT_NONSTDC_NO_DEPRECATE" },
            deps    = { ["compat.zlib"] = "^1.3.2", ["compat.llhttp"] = "^9.5.0", ["compat.pcre2"] = "^10.44" },
            runtime = { libraries = { "winhttp", "urlmon", "rpcrt4", "crypt32", "ole32", "ws2_32", "advapi32", "secur32" } },
        },

        targets = { git2 = { kind = "lib" } },
        deps    = {},
    },
}
