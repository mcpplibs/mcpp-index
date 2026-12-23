-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- Eclipse Paho MQTT C: the MQTT client library, built from src/ as upstream's src/CMakeLists.txt builds the static
-- libraries (heap and stack tracing on, file persistence on). Upstream builds two libraries, one for each client API,
-- and the two define the same global symbols (state, bstate, socket_mutex and others), so a program can hold only one.
-- This package is one library and a feature chooses the API; exactly one of the two must be on:
--
--   async     MQTTAsync.h, the asynchronous client (paho-mqtt3a).
--   client    MQTTClient.h, the classic client (paho-mqtt3c).
--   openssl   TLS by compat.openssl (paho-mqtt3as and 3cs); without it an ssl:// or wss:// address fails.
--
-- Both headers are installed whichever API is built. Without openssl paho brings its own SHA-1 (for the WebSocket
-- handshake) under the names OpenSSL uses; they are renamed here, so that libcrypto can be in the same program.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "paho-mqtt-c",
    description = "Eclipse Paho MQTT C client: MQTTAsync or MQTTClient by feature; TLS by the openssl feature",
    licenses    = { "EPL-2.0", "BSD-3-Clause" },
    repo        = "https://github.com/eclipse-paho/paho.mqtt.c",
    type        = "package",

    xpm = {
        linux = {
            ["1.3.17"] = {
                url = {
                    GLOBAL = "https://github.com/eclipse-paho/paho.mqtt.c/archive/refs/tags/v1.3.17.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/paho-mqtt-c/releases/download/1.3.17/paho-mqtt-c-1.3.17.tar.gz",
                },
                sha256 = "514d7a689ff22b2c026d404af10d49dfad27886a00c77b024eab2c0b7f89a65d",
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
        c_standard    = "gnu11",
        license_files = { "*/LICENSE", "*/epl-v20", "*/edl-v10" },
        -- public: the installed headers; private: VersionInfo.h, for this package's own sources.
        include_dirs  = { "mcpp_generated/public", "mcpp_generated/private" },
        private_include_dirs = { "mcpp_generated/private" },
        generated_files = {
            ["mcpp_generated/private/VersionInfo.h"] =
[[
/* compat.paho-mqtt-c: src/VersionInfo.h.in filled in from the version.* files. */
#ifndef VERSIONINFO_H
#define VERSIONINFO_H

#define BUILD_TIMESTAMP "2026-12-12T09:38:36Z"
#define CLIENT_VERSION  "1.3.17"

#define PAHO_MQTT_C_VERSION  "1.3.17"

#define PAHO_MQTT_C_VERSION_MAJOR  1
#define PAHO_MQTT_C_VERSION_MINOR  3
#define PAHO_MQTT_C_VERSION_PATCH  17

#endif
]],
            ["mcpp_generated/mwrap_api.c"] =
[[
/* compat.paho-mqtt-c: exactly one client API. */
#if defined(MWRAP_PAHO_ASYNC) && defined(MWRAP_PAHO_CLIENT)
#error "compat.paho-mqtt-c: the features async and client are exclusive (both define the same global symbols): choose one"
#elif !defined(MWRAP_PAHO_ASYNC) && !defined(MWRAP_PAHO_CLIENT)
#error "compat.paho-mqtt-c: choose a client API: the feature async (MQTTAsync) or the feature client (MQTTClient)"
#endif
typedef int mwrap_paho_api_chosen;
]],
            ["mcpp_generated/mwrap_sha1.c"] =
[[
/* compat.paho-mqtt-c: paho's SHA-1 under names that do not meet libcrypto's (empty with OPENSSL). */
#if !defined(OPENSSL)
#define SHA1_Init mwrap_paho_SHA1_Init
#define SHA1_Update mwrap_paho_SHA1_Update
#define SHA1_Final mwrap_paho_SHA1_Final
#endif
#include "../paho.mqtt.c-1.3.17/src/SHA1.c"
]],
            ["mcpp_generated/mwrap_websocket.c"] =
[[
/* compat.paho-mqtt-c: src/WebSocket.c, the one caller of paho's SHA-1, with the same names as mwrap_sha1.c. */
#if !defined(OPENSSL)
#define SHA1_Init mwrap_paho_SHA1_Init
#define SHA1_Update mwrap_paho_SHA1_Update
#define SHA1_Final mwrap_paho_SHA1_Final
#endif
#include "../paho.mqtt.c-1.3.17/src/WebSocket.c"
]],
            ["mcpp_generated/public/MQTTAsync.h"] =
[[
#include "../../paho.mqtt.c-1.3.17/src/MQTTAsync.h"
]],
            ["mcpp_generated/public/MQTTClient.h"] =
[[
#include "../../paho.mqtt.c-1.3.17/src/MQTTClient.h"
]],
            ["mcpp_generated/public/MQTTClientPersistence.h"] =
[[
#include "../../paho.mqtt.c-1.3.17/src/MQTTClientPersistence.h"
]],
            ["mcpp_generated/public/MQTTExportDeclarations.h"] =
[[
#include "../../paho.mqtt.c-1.3.17/src/MQTTExportDeclarations.h"
]],
            ["mcpp_generated/public/MQTTProperties.h"] =
[[
/* compat.paho-mqtt-c: upstream's header has no extern "C" of its own; MQTTAsync.h and MQTTClient.h include it inside
 * theirs, and a C++ program that includes it first would look for C++ names. */
#if defined(__cplusplus)
extern "C" {
#endif
#include "../../paho.mqtt.c-1.3.17/src/MQTTProperties.h"
#if defined(__cplusplus)
}
#endif
]],
            ["mcpp_generated/public/MQTTReasonCodes.h"] =
[[
/* compat.paho-mqtt-c: upstream's header has no extern "C" of its own; MQTTAsync.h and MQTTClient.h include it inside
 * theirs, and a C++ program that includes it first would look for C++ names. */
#if defined(__cplusplus)
extern "C" {
#endif
#include "../../paho.mqtt.c-1.3.17/src/MQTTReasonCodes.h"
#if defined(__cplusplus)
}
#endif
]],
            ["mcpp_generated/public/MQTTSubscribeOpts.h"] =
[[
#include "../../paho.mqtt.c-1.3.17/src/MQTTSubscribeOpts.h"
]],
        },
        sources = {
            "mcpp_generated/mwrap_api.c",
            "mcpp_generated/mwrap_sha1.c",
            "mcpp_generated/mwrap_websocket.c",
            "*/src/Base64.c",
            "*/src/Clients.c",
            "*/src/Heap.c",
            "*/src/LinkedList.c",
            "*/src/Log.c",
            "*/src/MQTTClientOptions.c",
            "*/src/MQTTPacket.c",
            "*/src/MQTTPacketOut.c",
            "*/src/MQTTPersistence.c",
            "*/src/MQTTPersistenceDefault.c",
            "*/src/MQTTProperties.c",
            "*/src/MQTTProtocolClient.c",
            "*/src/MQTTProtocolOut.c",
            "*/src/MQTTReasonCodes.c",
            "*/src/MQTTTime.c",
            "*/src/Messages.c",
            "*/src/Proxy.c",
            "*/src/Socket.c",
            "*/src/SocketBuffer.c",
            "*/src/StackTrace.c",
            "*/src/Thread.c",
            "*/src/Tree.c",
            "*/src/utf-8.c",
        },
        cflags  = { "-DPAHO_MQTT_STATIC=1" },
        features = {
            ["async"] = {
                sources = { "*/src/MQTTAsync.c", "*/src/MQTTAsyncUtils.c" },
                defines = { "MWRAP_PAHO_ASYNC" },
            },
            ["client"] = {
                sources = { "*/src/MQTTClient.c" },
                defines = { "MWRAP_PAHO_CLIENT" },
            },
            ["openssl"] = {
                sources = { "*/src/SSLSocket.c" },
                defines = { "OPENSSL=1" },
                deps = { ["compat.openssl"] = "~3.5.9" },
            },
        },
        targets = { ["paho-mqtt-c"] = { kind = "lib" } },
        deps    = {},
        linux = {
            cflags  = { "-D_GNU_SOURCE", "-pthread" },
            ldflags = { "-pthread" },
        },
        macosx = {
            cflags  = { "-pthread" },
            ldflags = { "-pthread" },
        },
        windows = {
            cflags = { "-D_CRT_SECURE_NO_WARNINGS", "-DWIN32_LEAN_AND_MEAN" },
            -- By name: cl.exe's link.exe does not read `-l`.
            -- advapi32: paho's SHA-1 is CryptoAPI here.
            runtime = { libraries = { "ws2_32", "crypt32", "rpcrt4", "advapi32" } },
        },
        -- cl.exe ignores c_standard.
        target_cfg = {
            ['cfg(compiler = "msvc")'] = { cflags = { "/std:c17" } },
        },
    },
}
