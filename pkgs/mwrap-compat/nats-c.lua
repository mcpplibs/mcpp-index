-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.nats-c — nats.c 3.15.0 (Apache-2.0), the C client of the NATS messaging system: core NATS, JetStream,
-- key-value and object stores, and the services (micro) API. The sources are those of upstream's CMake build with
-- streaming (protobuf-c) and libsodium off; NKey signatures use upstream's own ed25519. TLS is off unless the
-- `openssl` feature is on (compat.openssl), as upstream's NATS_BUILD_WITH_TLS=OFF. The headers are <nats/nats.h>,
-- <nats/status.h> and <nats/version.h>, as installed; the libuv and libevent adapter headers are not provided.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "nats-c",
    description = "nats.c, the C client of the NATS messaging system (static)",
    licenses    = { "Apache-2.0" },
    repo        = "https://github.com/nats-io/nats.c",
    type        = "package",

    xpm = {
        linux = {
            ["3.15.0"] = {
                url    = "https://github.com/nats-io/nats.c/archive/refs/tags/v3.15.0.tar.gz",
                sha256 = "aed133ecf121b0ec454c9d28d34edab41898f56a67dacce09a1a645e84c0edfe",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language             = "c++23",
        import_std           = false,
        c_standard           = "c11",
        license_files        = { "*/LICENSE" },
        -- upstream's src/ holds generic names (util.h, gc.h, hash.h): it is for the sources alone.
        include_dirs         = { "mcpp_generated/include", "*/src" },
        private_include_dirs = { "*/src" },
        generated_files      = {
            ["mcpp_generated/include/nats/nats.h"] = [==[
#include <stdlib.h>
#include <stdint.h>
#include <stdbool.h>
#include <inttypes.h>
#include <stdio.h>
#include "../../../nats.c-3.15.0/src/nats.h"
]==],
            ["mcpp_generated/include/nats/status.h"] = [==[
#include "../../../nats.c-3.15.0/src/status.h"
]==],
            ["mcpp_generated/include/nats/version.h"] = [==[
#include "../../../nats.c-3.15.0/src/version.h"
]==],
        },
        sources              = {
            "*/src/asynccb.c",
            "*/src/buf.c",
            "*/src/comsock.c",
            "*/src/conn.c",
            "*/src/crypto.c",
            "*/src/dispatch.c",
            "*/src/hash.c",
            "*/src/js.c",
            "*/src/jsm.c",
            "*/src/kv.c",
            "*/src/micro.c",
            "*/src/micro_client.c",
            "*/src/micro_endpoint.c",
            "*/src/micro_error.c",
            "*/src/micro_monitoring.c",
            "*/src/micro_request.c",
            "*/src/msg.c",
            "*/src/nats.c",
            "*/src/natstime.c",
            "*/src/nkeys.c",
            "*/src/nuid.c",
            "*/src/object.c",
            "*/src/opts.c",
            "*/src/parser.c",
            "*/src/pub.c",
            "*/src/srvpool.c",
            "*/src/stats.c",
            "*/src/status.c",
            "*/src/sub.c",
            "*/src/timer.c",
            "*/src/url.c",
            "*/src/util.c",
            "*/src/glib/glib.c",
            "*/src/glib/glib_async_cb.c",
            "*/src/glib/glib_dispatch_pool.c",
            "*/src/glib/glib_gc.c",
            "*/src/glib/glib_last_error.c",
            "*/src/glib/glib_ssl.c",
            "*/src/glib/glib_timer.c",
        },
        cflags               = { "-D_REENTRANT" },
        -- NATS_STATIC is the consumer's too: without it <nats/nats.h> declares every name __declspec(dllimport) on
        -- Windows.
        features             = {
            ["default"]   = { implies = { "staticlib" } },
            ["staticlib"] = { defines = { "NATS_STATIC" } },
            ["openssl"]   = {
                defines = { "NATS_HAS_TLS", "NATS_FORCE_HOST_VERIFICATION" },
                deps    = { ["compat.openssl"] = "~3.5.9" },
            },
        },
        targets = { nats = { kind = "lib" } },
        deps    = {},
        linux = {
            sources = {
                "*/src/unix/cond.c",
                "*/src/unix/mutex.c",
                "*/src/unix/sock.c",
                "*/src/unix/thread.c",
            },
            cflags  = { "-D_GNU_SOURCE", "-DLINUX", "-pthread" },
            ldflags = { "-pthread" },
        },
        macosx = {
            sources = {
                "*/src/unix/cond.c",
                "*/src/unix/mutex.c",
                "*/src/unix/sock.c",
                "*/src/unix/thread.c",
            },
            cflags  = { "-DDARWIN" },
        },
        windows = {
            sources = {
                "*/src/win/cond.c",
                "*/src/win/mutex.c",
                "*/src/win/sock.c",
                "*/src/win/strings.c",
                "*/src/win/thread.c",
            },
            cflags  = { "-D_WIN32", "-D_CRT_SECURE_NO_WARNINGS" },
            runtime = { libraries = { "ws2_32" } },
        },
        -- mcpp does not pass c_standard to cl.exe.
        target_cfg = { ["cfg(compiler = \"msvc\")"] = { cflags = { "/std:c17" } } },
    },
}
