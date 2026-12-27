-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- libpqxx, the official C++ client API of PostgreSQL, over compat.libpq: every file of src/. configure's
-- pqxx/internal/config.h is written here from the compiler's feature-test macros. Without std::stacktrace and
-- reflection support. For TLS ask for compat.libpq's openssl feature.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "libpqxx",
    description = "libpqxx: the C++ client API of PostgreSQL (static)",
    licenses    = { "BSD-3-Clause" },
    repo        = "https://github.com/jtv/libpqxx",
    type        = "package",

    xpm = {
        linux = {
            ["8.0.2"] = {
                url = {
                    GLOBAL = "https://github.com/jtv/libpqxx/archive/refs/tags/8.0.2.tar.gz",
                    CN = "https://gitcode.com/mcpp-res-1/libpqxx/releases/download/8.0.2/libpqxx-8.0.2.tar.gz",
                },
                sha256 = "028c5fba4982e759fe182af1103ccd08b02bb4e1f9f12a551e01d21cac0c4440",
                -- 1: added CN mirror (gitcode mcpp-res-1); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language             = "c++23",
        import_std           = false,
        license_files        = { "*/COPYING" },
        generated_files      = {
            ["mcpp_generated/public/pqxx/internal/config.h"] = [==[
#ifndef MCPP_LIBPQXX_CONFIG_H
#define MCPP_LIBPQXX_CONFIG_H
// include/pqxx/internal/config.h: what configure's tests would find, read from the compiler and standard library of
// the unit that includes it (upstream's config-tests/).
#include <version>
#if __has_cpp_attribute(assume)
#  define PQXX_HAVE_ASSUME
#endif
// std::to_chars and std::from_chars for long double: libstdc++ and Microsoft's library (libc++ has no from_chars for it).
#if defined(__GLIBCXX__) || defined(_MSVC_STL_VERSION)
#  define PQXX_HAVE_CHARCONV_FLOAT
#endif
#if __has_include(<cxxabi.h>)
#  define PQXX_HAVE_CXA_DEMANGLE
#endif
#if __has_cpp_attribute(gnu::pure)
#  define PQXX_HAVE_GCC_PURE
#endif
#if __has_cpp_attribute(gnu::visibility) && !defined(_WIN32)
#  define PQXX_HAVE_GCC_VISIBILITY
#endif
#if defined(__cpp_multidimensional_subscript)
#  define PQXX_HAVE_MULTIDIM
#endif
#if !defined(_WIN32)
#  define PQXX_HAVE_POLL
#  define PQXX_HAVE_STRERROR_R
#else
#  define PQXX_HAVE_STRERROR_S
#endif
#if defined(__cpp_lib_ranges)
#  define PQXX_HAVE_RANGES
#endif
#define PQXX_HAVE_SLEEP_FOR
#define PQXX_HAVE_UU_RESTRICT
#define PQXX_HAVE_YEAR_MONTH_DAY
// PQXX_HAVE_ZARGS stays off: upstream's test writes gnu::null_terminated_string_arg without the argument number GCC
// requires, so configure does not find it either.
#endif
]==],
        },
        -- include/ holds pqxx/ alone.
        include_dirs         = { "mcpp_generated/public", "*/include" },
        sources              = {
            "*/src/array.cxx",
            "*/src/blob.cxx",
            "*/src/connection.cxx",
            "*/src/cursor.cxx",
            "*/src/encodings.cxx",
            "*/src/errorhandler.cxx",
            "*/src/except.cxx",
            "*/src/field.cxx",
            "*/src/largeobject.cxx",
            "*/src/notification.cxx",
            "*/src/params.cxx",
            "*/src/pipeline.cxx",
            "*/src/result.cxx",
            "*/src/robusttransaction.cxx",
            "*/src/row.cxx",
            "*/src/sql_cursor.cxx",
            "*/src/strconv.cxx",
            "*/src/stream_from.cxx",
            "*/src/stream_to.cxx",
            "*/src/subtransaction.cxx",
            "*/src/time.cxx",
            "*/src/transaction.cxx",
            "*/src/transaction_base.cxx",
            "*/src/types.cxx",
            "*/src/util.cxx",
            "*/src/wait.cxx",
        },
        deps = { ["compat.libpq"] = "19.0" },
        windows = {
            cxxflags = { "-D_CRT_SECURE_NO_WARNINGS", "-DNOMINMAX" },
            runtime  = { libraries = { "ws2_32", "wsock32" } },
        },
    },
}
