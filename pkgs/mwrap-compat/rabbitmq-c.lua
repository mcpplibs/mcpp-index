-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- rabbitmq-c, the AMQP 0-9-1 client of RabbitMQ, built from the source list of upstream's librabbitmq/CMakeLists.txt as
-- the static library. export.h (CMake's GenerateExportHeader) and config.h are written here.
--
--   default         no TLS (upstream's ENABLE_SSL_SUPPORT=OFF): the amqp_ssl_socket_* functions are not built.
--   openssl         TLS by compat.openssl: amqp_openssl.c and amqp_openssl_bio.c (upstream's default). compat.openssl has
--                   no ENGINE support, so amqp_set_ssl_engine answers AMQP_STATUS_SSL_UNIMPLEMENTED or the like, as
--                   upstream does with ENABLE_SSL_ENGINE_API=OFF.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "rabbitmq-c",
    description = "rabbitmq-c: AMQP 0-9-1 client library for RabbitMQ; TLS by the openssl feature",
    licenses    = { "MIT" },
    repo        = "https://github.com/alanxz/rabbitmq-c",
    type        = "package",

    xpm = {
        linux = {
            ["0.18.2"] = {
                url = {
                    GLOBAL = "https://github.com/alanxz/rabbitmq-c/archive/refs/tags/v0.18.2.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/rabbitmq-c/releases/download/0.18.2/rabbitmq-c-0.18.2.tar.gz",
                },
                sha256 = "eacc03355e911d7b03fbc7ba34a33ea8c7d7f416511cb25d580d6a0a7dcd058b",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language      = "c++23",
        import_std    = false,
        c_standard    = "gnu99",
        license_files = { "*/LICENSE" },
        generated_files = {
            ["mcpp_generated/public/rabbitmq-c/export.h"] =
[[
/* <rabbitmq-c/export.h>, which upstream's CMake generates: here for the static library. */
#ifndef RABBITMQ_C_EXPORT_H
#define RABBITMQ_C_EXPORT_H

#if defined(_WIN32)
#define AMQP_EXPORT
#else
#define AMQP_EXPORT __attribute__((visibility("default")))
#endif
#define AMQP_NO_EXPORT

#if defined(_MSC_VER) && !defined(__clang__)
#define AMQP_DEPRECATED __declspec(deprecated)
#else
#define AMQP_DEPRECATED __attribute__((__deprecated__))
#endif
#define AMQP_DEPRECATED_EXPORT AMQP_EXPORT AMQP_DEPRECATED
#define AMQP_DEPRECATED_NO_EXPORT AMQP_NO_EXPORT AMQP_DEPRECATED

#endif
]],
            ["mcpp_generated/private/config.h"] =
[[
/* config.h.in of rabbitmq-c 0.18.2, with what CMake finds on each platform. */
#ifndef CONFIG_H
#define CONFIG_H

#if defined(_WIN32)
#define HAVE_SELECT
#define AMQ_PLATFORM "Windows"
#elif defined(__APPLE__)
#define HAVE_POLL
#define AMQ_PLATFORM "Darwin"
#else
#define HAVE_POLL
#define AMQ_PLATFORM "Linux"
#endif

#endif
]],
            ["mcpp_generated/mwrap_threads_win32.c"] =
[[
/* The openssl feature's pthread mutexes on Windows: upstream's librabbitmq/win32/threads.c; empty elsewhere. */
#if defined(_WIN32)
#include "../rabbitmq-c-0.18.2/librabbitmq/win32/threads.c"
#else
typedef int mwrap_rabbitmq_no_win32_threads;
#endif
]],
        },
        -- A consumer sees <rabbitmq-c/...> (and the deprecated <amqp.h> names upstream installs).
        include_dirs         = { "mcpp_generated/public", "*/include", "mcpp_generated/private", "*/librabbitmq" },
        private_include_dirs = { "mcpp_generated/private", "*/librabbitmq" },
        sources = {
            "*/librabbitmq/amqp_api.c",
            "*/librabbitmq/amqp_connection.c",
            "*/librabbitmq/amqp_consumer.c",
            "*/librabbitmq/amqp_framing.c",
            "*/librabbitmq/amqp_mem.c",
            "*/librabbitmq/amqp_socket.c",
            "*/librabbitmq/amqp_table.c",
            "*/librabbitmq/amqp_tcp_socket.c",
            "*/librabbitmq/amqp_time.c",
            "*/librabbitmq/amqp_url.c",
        },
        cflags  = { "-DHAVE_CONFIG_H" },
        features = {
            ["openssl"] = {
                sources = {
                    "*/librabbitmq/amqp_openssl.c",
                    "*/librabbitmq/amqp_openssl_bio.c",
                    "mcpp_generated/mwrap_threads_win32.c",
                },
                deps = { ["compat.openssl"] = "~3.5.9" },
            },
        },
        targets = { rabbitmq = { kind = "lib" } },
        deps    = {},
        linux = {
            include_dirs         = { "*/librabbitmq/unix" },
            private_include_dirs = { "*/librabbitmq/unix" },
            cflags  = { "-pthread" },
            ldflags = { "-pthread" },
        },
        macosx = {
            include_dirs         = { "*/librabbitmq/unix" },
            private_include_dirs = { "*/librabbitmq/unix" },
        },
        windows = {
            include_dirs         = { "*/librabbitmq/win32" },
            private_include_dirs = { "*/librabbitmq/win32" },
            cflags = {
                "-D_CRT_SECURE_NO_WARNINGS", "-DWIN32_LEAN_AND_MEAN",
                -- win32/threads.c exports the mutexes under POSIX's names, as compat.libpq's own and MinGW's
                -- winpthreads do: a program with both did not link.
                "-Dpthread_self=amqp_win32_pthread_self",
                "-Dpthread_mutex_init=amqp_win32_pthread_mutex_init",
                "-Dpthread_mutex_lock=amqp_win32_pthread_mutex_lock",
                "-Dpthread_mutex_unlock=amqp_win32_pthread_mutex_unlock",
                "-Dpthread_mutex_destroy=amqp_win32_pthread_mutex_destroy",
            },
            -- By name: cl.exe's link.exe does not read `-l`.
            runtime = { libraries = { "ws2_32" } },
        },
        target_cfg = {
            ['cfg(compiler = "msvc")'] = { cflags = { "/std:c17" } },
        },
    },
}
