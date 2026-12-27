-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- mongo-c-driver, the MongoDB C driver: libbson and libmongoc as one static library, built from the source list of
-- upstream's CMakeLists. <bson/config.h>, <mongoc/mongoc-config.h> and the version headers, which that configure
-- writes, are written here.
--
--   default   no TLS and no SCRAM; zlib and zstd wire compression; mongodb+srv URIs. Windows also SSPI (GSSAPI).
--   openssl   TLS, SCRAM-SHA-1 and SCRAM-SHA-256, X.509 and MONGODB-AWS authentication by compat.openssl.
--
-- Not built: Cyrus SASL (GSSAPI on Linux and macOS), snappy, in-use encryption (libmongocrypt). compat.zlib,
-- compat.zstd and compat.utf8proc replace upstream's bundled copies.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "mongo-c-driver",
    description = "mongo-c-driver: the MongoDB C driver with libbson; TLS and SCRAM by the openssl feature",
    licenses    = { "Apache-2.0" },
    repo        = "https://github.com/mongodb/mongo-c-driver",
    type        = "package",

    xpm = {
        linux = {
            ["2.6.1"] = {
                url = {
                    GLOBAL = "https://github.com/mongodb/mongo-c-driver/releases/download/2.6.1/mongo-c-driver-2.6.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/mongo-c-driver/releases/download/2.6.1/mongo-c-driver-2.6.1.tar.gz",
                },
                sha256 = "3bf874a0c3070c5fb2790182cf556404244f51f77290f936618ac18cd99383b0",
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
        license_files = { "*/COPYING", "*/THIRD_PARTY_NOTICES" },
        generated_files = {
            ["mcpp_generated/public/bson/config.h"] =
[[
/* <bson/config.h>, which upstream's configure writes: what it finds on Linux, macOS and Windows. */
#ifndef BSON_CONFIG_H
#define BSON_CONFIG_H

/* The static libraries: no dllimport on Windows. */
#ifndef BSON_STATIC
#define BSON_STATIC
#endif
#ifndef MONGOC_STATIC
#define MONGOC_STATIC
#endif

#define BSON_BYTE_ORDER 1234
#define BSON_HAVE_STDBOOL_H 1
#define BSON_HAVE_STRNLEN 1
#define BSON_HAVE_SNPRINTF 1
#define BSON_HAVE_TIMESPEC 1

#if defined(_WIN32)
#define BSON_OS 2
#else
#define BSON_OS 1
#define BSON_HAVE_CLOCK_GETTIME 1
#define BSON_HAVE_STRINGS_H 1
#define BSON_HAVE_GMTIME_R 1
#define BSON_HAVE_RAND_R 1
#endif

#if defined(__APPLE__)
#define BSON_HAVE_STRLCPY 1
#endif

#endif
]],
            ["mcpp_generated/public/bson/version.h"] =
[[
/*
 * Copyright 2009-present MongoDB, Inc.
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *   http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

// clang-format off

#ifndef BSON_VERSION_H
#define BSON_VERSION_H


/**
 * BSON_MAJOR_VERSION:
 *
 * BSON major version component (e.g. 1 if %BSON_VERSION is 1.2.3)
 */
#define BSON_MAJOR_VERSION (2)


/**
 * BSON_MINOR_VERSION:
 *
 * BSON minor version component (e.g. 2 if %BSON_VERSION is 1.2.3)
 */
#define BSON_MINOR_VERSION (6)


/**
 * BSON_MICRO_VERSION:
 *
 * BSON micro version component (e.g. 3 if %BSON_VERSION is 1.2.3)
 */
#define BSON_MICRO_VERSION (1)


/**
 * BSON_PRERELEASE_VERSION:
 *
 * BSON prerelease version component (e.g. pre if %BSON_VERSION is 1.2.3-pre)
 */
#define BSON_PRERELEASE_VERSION ()

/**
 * BSON_VERSION:
 *
 * BSON version.
 */
#define BSON_VERSION (2.6.1)


/**
 * BSON_VERSION_S:
 *
 * BSON version, encoded as a string, useful for printing and
 * concatenation.
 */
#define BSON_VERSION_S "2.6.1"


/**
 * BSON_VERSION_HEX:
 *
 * BSON version, encoded as an hexadecimal number, useful for
 * integer comparisons.
 */
#define BSON_VERSION_HEX (BSON_MAJOR_VERSION << 24 | \
                          BSON_MINOR_VERSION << 16 | \
                          BSON_MICRO_VERSION << 8)


/**
 * BSON_CHECK_VERSION:
 * @major: required major version
 * @minor: required minor version
 * @micro: required micro version
 *
 * Compile-time version checking. Evaluates to %TRUE if the version
 * of BSON is greater than or equal to the required one.
 */
#define BSON_CHECK_VERSION(major,minor,micro)   \
        (BSON_MAJOR_VERSION > (major) || \
         (BSON_MAJOR_VERSION == (major) && BSON_MINOR_VERSION > (minor)) || \
         (BSON_MAJOR_VERSION == (major) && BSON_MINOR_VERSION == (minor) && \
          BSON_MICRO_VERSION >= (micro)))

#endif /* BSON_VERSION_H */
]],
            ["mcpp_generated/public/mongoc/mongoc-config.h"] =
[[
/* <mongoc/mongoc-config.h>, which upstream's configure writes. TLS and the crypto of SCRAM and MONGODB-AWS
 * follow the openssl feature (MWRAP_MONGOC_OPENSSL). */
#if !defined(MONGOC_INSIDE) && !defined(MONGOC_COMPILATION)
#error "Only <mongoc/mongoc.h> can be included directly."
#endif

#ifndef MONGOC_CONFIG_H
#define MONGOC_CONFIG_H

#define MONGOC_USER_SET_CFLAGS ""
#define MONGOC_USER_SET_LDFLAGS ""
#define MONGOC_CC ""

#if defined(MWRAP_MONGOC_OPENSSL)
#define MONGOC_ENABLE_SSL_OPENSSL 1
#define MONGOC_ENABLE_CRYPTO_LIBCRYPTO 1
#define MONGOC_ENABLE_SSL 1
#define MONGOC_ENABLE_CRYPTO 1
#define MONGOC_HAVE_ASN1_STRING_GET0_DATA 1
#define MONGOC_ENABLE_MONGODB_AWS_AUTH 1
#endif

#define MONGOC_HAVE_SOCKLEN 1
#define MONGOC_HAVE_SS_FAMILY 1
#define MONGOC_SOCKET_ARG2 struct sockaddr
#define MONGOC_SOCKET_ARG3 socklen_t

#define MONGOC_ENABLE_SRV 1
#if defined(_WIN32)
#define MONGOC_HAVE_DNSAPI 1
#define MONGOC_ENABLE_SASL 1
#define MONGOC_ENABLE_SASL_SSPI 1
#else
#define MONGOC_HAVE_RES_NSEARCH 1
#define MONGOC_HAVE_RES_SEARCH 1
#if defined(__APPLE__)
#define MONGOC_HAVE_RES_NDESTROY 1
#else
#define MONGOC_HAVE_RES_NCLOSE 1
#endif
#define MONGOC_ENABLE_SHM_COUNTERS 1
#endif

#define MONGOC_ENABLE_COMPRESSION 1
#define MONGOC_ENABLE_COMPRESSION_ZLIB 1
#define MONGOC_ENABLE_COMPRESSION_ZSTD 1

#define MONGOC_TRACE 0

enum {
   MONGOC_TRACE_ENABLED = MONGOC_TRACE,
   MONGOC_SRV_ENABLED = MONGOC_ENABLE_SRV,
};

#endif
]],
            ["mcpp_generated/public/mongoc/mongoc-version.h"] =
[[
/*
 * Copyright 2009-present MongoDB, Inc.
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *   http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */


#if !defined(MONGOC_INSIDE) && !defined(MONGOC_COMPILATION)
#error "Only <mongoc/mongoc.h> can be included directly."
#endif

// clang-format off

#ifndef MONGOC_VERSION_H
#define MONGOC_VERSION_H


/**
 * MONGOC_MAJOR_VERSION:
 *
 * MONGOC major version component (e.g. 1 if %MONGOC_VERSION is 1.2.3)
 */
#define MONGOC_MAJOR_VERSION (2)


/**
 * MONGOC_MINOR_VERSION:
 *
 * MONGOC minor version component (e.g. 2 if %MONGOC_VERSION is 1.2.3)
 */
#define MONGOC_MINOR_VERSION (6)


/**
 * MONGOC_MICRO_VERSION:
 *
 * MONGOC micro version component (e.g. 3 if %MONGOC_VERSION is 1.2.3)
 */
#define MONGOC_MICRO_VERSION (1)


/**
 * MONGOC_PRERELEASE_VERSION:
 *
 * MONGOC prerelease version component (e.g. pre if %MONGOC_VERSION is 1.2.3-pre)
 */
#define MONGOC_PRERELEASE_VERSION ()


/**
 * MONGOC_VERSION:
 *
 * MONGOC version.
 */
#define MONGOC_VERSION (2.6.1)


/**
 * MONGOC_VERSION_S:
 *
 * MONGOC version, encoded as a string, useful for printing and
 * concatenation.
 */
#define MONGOC_VERSION_S "2.6.1"


/**
 * MONGOC_VERSION_HEX:
 *
 * MONGOC version, encoded as an hexadecimal number, useful for
 * integer comparisons.
 */
#define MONGOC_VERSION_HEX (MONGOC_MAJOR_VERSION << 24 | \
                          MONGOC_MINOR_VERSION << 16 | \
                          MONGOC_MICRO_VERSION << 8)


/**
 * MONGOC_CHECK_VERSION:
 * @major: required major version
 * @minor: required minor version
 * @micro: required micro version
 *
 * Compile-time version checking. Evaluates to %TRUE if the version
 * of MONGOC is greater than or equal to the required one.
 */
#define MONGOC_CHECK_VERSION(major,minor,micro)   \
        (MONGOC_MAJOR_VERSION > (major) || \
         (MONGOC_MAJOR_VERSION == (major) && MONGOC_MINOR_VERSION > (minor)) || \
         (MONGOC_MAJOR_VERSION == (major) && MONGOC_MINOR_VERSION == (minor) && \
          MONGOC_MICRO_VERSION >= (micro)))

#endif /* MONGOC_VERSION_H */
]],
            ["mcpp_generated/private/mongoc/mongoc-config-private.h"] =
[[
#ifndef MONGOC_CONFIG_PRIVATE_H
#define MONGOC_CONFIG_PRIVATE_H
#define MONGOC_CXX_COMPILER_ID ""
#define MONGOC_CXX_COMPILER_VERSION ""
#endif
]],
            ["mcpp_generated/private/common-config.h"] =
[[
#ifndef COMMON_CONFIG_H
#define COMMON_CONFIG_H
#endif
]],
            ["mcpp_generated/kms/crypto_libcrypto.c"] =
[[
#if defined(MWRAP_MONGOC_OPENSSL)
#define KMS_MESSAGE_ENABLE_CRYPTO
#define KMS_MESSAGE_ENABLE_CRYPTO_LIBCRYPTO
#include "../../mongo-c-driver-2.6.1/src/kms-message/src/kms_crypto_libcrypto.c"
#else
typedef int mwrap_mongoc_kms_libcrypto;
#endif
]],
            ["mcpp_generated/kms/crypto_none.c"] =
[[
#if !defined(MWRAP_MONGOC_OPENSSL)
#include "../../mongo-c-driver-2.6.1/src/kms-message/src/kms_crypto_none.c"
#else
typedef int mwrap_mongoc_kms_none;
#endif
]],
        },
        -- A consumer sees <mongoc/mongoc.h> and <bson/bson.h>; src/common, kms-message and uthash are the
        -- library's.
        include_dirs = {
            "mcpp_generated/public",
            "*/src/libbson/src",
            "*/src/libmongoc/src",
            "mcpp_generated/private",
            "*/src/common/src",
            "*/src/kms-message/src",
            "*/src/uthash",
        },
        sources = {
            "*/src/common/src/common-atomic.c",
            "*/src/common/src/common-b64.c",
            "*/src/common/src/common-json.c",
            "*/src/common/src/common-md5.c",
            "*/src/common/src/common-oid.c",
            "*/src/common/src/common-string.c",
            "*/src/common/src/common-thread.c",
            "*/src/libbson/src/bson/bson-bcon.c",
            "*/src/libbson/src/bson/bson-clock.c",
            "*/src/libbson/src/bson/bson-context.c",
            "*/src/libbson/src/bson/bson-decimal128.c",
            "*/src/libbson/src/bson/bson-iso8601.c",
            "*/src/libbson/src/bson/bson-iter.c",
            "*/src/libbson/src/bson/bson-json.c",
            "*/src/libbson/src/bson/bson-keys.c",
            "*/src/libbson/src/bson/bson-oid.c",
            "*/src/libbson/src/bson/bson-reader.c",
            "*/src/libbson/src/bson/bson-string.c",
            "*/src/libbson/src/bson/bson-timegm.c",
            "*/src/libbson/src/bson/bson-utf8.c",
            "*/src/libbson/src/bson/bson-value.c",
            "*/src/libbson/src/bson/bson-vector.c",
            "*/src/libbson/src/bson/bson-version-functions.c",
            "*/src/libbson/src/bson/bson-writer.c",
            "*/src/libbson/src/bson/bson.c",
            "*/src/libbson/src/bson/error.c",
            "*/src/libbson/src/bson/memory.c",
            "*/src/libbson/src/bson/validate.c",
            "*/src/libbson/src/jsonsl/jsonsl.c",
            "*/src/libmongoc/src/mongoc/mcd-azure.c",
            "*/src/libmongoc/src/mongoc/mcd-nsinfo.c",
            "*/src/libmongoc/src/mongoc/mcd-rpc.c",
            "*/src/libmongoc/src/mongoc/mongoc-aggregate.c",
            "*/src/libmongoc/src/mongoc/mongoc-apm.c",
            "*/src/libmongoc/src/mongoc/mongoc-array.c",
            "*/src/libmongoc/src/mongoc/mongoc-async-cmd.c",
            "*/src/libmongoc/src/mongoc/mongoc-async.c",
            "*/src/libmongoc/src/mongoc/mongoc-buffer.c",
            "*/src/libmongoc/src/mongoc/mongoc-bulk-operation.c",
            "*/src/libmongoc/src/mongoc/mongoc-bulkwrite.c",
            "*/src/libmongoc/src/mongoc/mongoc-change-stream.c",
            "*/src/libmongoc/src/mongoc/mongoc-client-pool.c",
            "*/src/libmongoc/src/mongoc/mongoc-client-session.c",
            "*/src/libmongoc/src/mongoc/mongoc-client-side-encryption.c",
            "*/src/libmongoc/src/mongoc/mongoc-client.c",
            "*/src/libmongoc/src/mongoc/mongoc-cluster-aws.c",
            "*/src/libmongoc/src/mongoc/mongoc-cluster-oidc.c",
            "*/src/libmongoc/src/mongoc/mongoc-cluster-sasl.c",
            "*/src/libmongoc/src/mongoc/mongoc-cluster.c",
            "*/src/libmongoc/src/mongoc/mongoc-cmd.c",
            "*/src/libmongoc/src/mongoc/mongoc-collection.c",
            "*/src/libmongoc/src/mongoc/mongoc-compression.c",
            "*/src/libmongoc/src/mongoc/mongoc-counters.c",
            "*/src/libmongoc/src/mongoc/mongoc-crypt.c",
            "*/src/libmongoc/src/mongoc/mongoc-crypto-cng.c",
            "*/src/libmongoc/src/mongoc/mongoc-crypto-common-crypto.c",
            "*/src/libmongoc/src/mongoc/mongoc-crypto-openssl.c",
            "*/src/libmongoc/src/mongoc/mongoc-crypto.c",
            "*/src/libmongoc/src/mongoc/mongoc-cursor-array.c",
            "*/src/libmongoc/src/mongoc/mongoc-cursor-change-stream.c",
            "*/src/libmongoc/src/mongoc/mongoc-cursor-cmd.c",
            "*/src/libmongoc/src/mongoc/mongoc-cursor-find.c",
            "*/src/libmongoc/src/mongoc/mongoc-cursor.c",
            "*/src/libmongoc/src/mongoc/mongoc-database.c",
            "*/src/libmongoc/src/mongoc/mongoc-deprioritized-servers.c",
            "*/src/libmongoc/src/mongoc/mongoc-error.c",
            "*/src/libmongoc/src/mongoc/mongoc-find-and-modify.c",
            "*/src/libmongoc/src/mongoc/mongoc-flags.c",
            "*/src/libmongoc/src/mongoc/mongoc-generation-map.c",
            "*/src/libmongoc/src/mongoc/mongoc-gridfs-bucket-file.c",
            "*/src/libmongoc/src/mongoc/mongoc-gridfs-bucket.c",
            "*/src/libmongoc/src/mongoc/mongoc-gridfs-file-list.c",
            "*/src/libmongoc/src/mongoc/mongoc-gridfs-file-page.c",
            "*/src/libmongoc/src/mongoc/mongoc-gridfs-file.c",
            "*/src/libmongoc/src/mongoc/mongoc-gridfs.c",
            "*/src/libmongoc/src/mongoc/mongoc-handshake.c",
            "*/src/libmongoc/src/mongoc/mongoc-host-list.c",
            "*/src/libmongoc/src/mongoc/mongoc-http.c",
            "*/src/libmongoc/src/mongoc/mongoc-init.c",
            "*/src/libmongoc/src/mongoc/mongoc-interrupt.c",
            "*/src/libmongoc/src/mongoc/mongoc-jitter-source.c",
            "*/src/libmongoc/src/mongoc/mongoc-linux-distro-scanner.c",
            "*/src/libmongoc/src/mongoc/mongoc-list.c",
            "*/src/libmongoc/src/mongoc/mongoc-log-and-monitor-private.c",
            "*/src/libmongoc/src/mongoc/mongoc-log.c",
            "*/src/libmongoc/src/mongoc/mongoc-memcmp.c",
            "*/src/libmongoc/src/mongoc/mongoc-ocsp-cache.c",
            "*/src/libmongoc/src/mongoc/mongoc-oidc-cache.c",
            "*/src/libmongoc/src/mongoc/mongoc-oidc-callback.c",
            "*/src/libmongoc/src/mongoc/mongoc-oidc-env.c",
            "*/src/libmongoc/src/mongoc/mongoc-opcode.c",
            "*/src/libmongoc/src/mongoc/mongoc-openssl.c",
            "*/src/libmongoc/src/mongoc/mongoc-optional.c",
            "*/src/libmongoc/src/mongoc/mongoc-opts-helpers.c",
            "*/src/libmongoc/src/mongoc/mongoc-opts.c",
            "*/src/libmongoc/src/mongoc/mongoc-punycode.c",
            "*/src/libmongoc/src/mongoc/mongoc-queue.c",
            "*/src/libmongoc/src/mongoc/mongoc-rand-cng.c",
            "*/src/libmongoc/src/mongoc/mongoc-rand-common-crypto.c",
            "*/src/libmongoc/src/mongoc/mongoc-rand-openssl.c",
            "*/src/libmongoc/src/mongoc/mongoc-read-concern.c",
            "*/src/libmongoc/src/mongoc/mongoc-read-prefs.c",
            "*/src/libmongoc/src/mongoc/mongoc-retry-backoff-generator.c",
            "*/src/libmongoc/src/mongoc/mongoc-retryable-cmd.c",
            "*/src/libmongoc/src/mongoc/mongoc-rpc.c",
            "*/src/libmongoc/src/mongoc/mongoc-scram.c",
            "*/src/libmongoc/src/mongoc/mongoc-secure-channel.c",
            "*/src/libmongoc/src/mongoc/mongoc-secure-transport.c",
            "*/src/libmongoc/src/mongoc/mongoc-server-api.c",
            "*/src/libmongoc/src/mongoc/mongoc-server-description.c",
            "*/src/libmongoc/src/mongoc/mongoc-server-monitor.c",
            "*/src/libmongoc/src/mongoc/mongoc-server-stream.c",
            "*/src/libmongoc/src/mongoc/mongoc-set.c",
            "*/src/libmongoc/src/mongoc/mongoc-shared.c",
            "*/src/libmongoc/src/mongoc/mongoc-socket.c",
            "*/src/libmongoc/src/mongoc/mongoc-ssl.c",
            "*/src/libmongoc/src/mongoc/mongoc-stream-buffered.c",
            "*/src/libmongoc/src/mongoc/mongoc-stream-file.c",
            "*/src/libmongoc/src/mongoc/mongoc-stream-gridfs-download.c",
            "*/src/libmongoc/src/mongoc/mongoc-stream-gridfs-upload.c",
            "*/src/libmongoc/src/mongoc/mongoc-stream-gridfs.c",
            "*/src/libmongoc/src/mongoc/mongoc-stream-socket.c",
            "*/src/libmongoc/src/mongoc/mongoc-stream-tls-openssl-bio.c",
            "*/src/libmongoc/src/mongoc/mongoc-stream-tls-openssl.c",
            "*/src/libmongoc/src/mongoc/mongoc-stream-tls-secure-channel.c",
            "*/src/libmongoc/src/mongoc/mongoc-stream-tls-secure-transport.c",
            "*/src/libmongoc/src/mongoc/mongoc-stream-tls.c",
            "*/src/libmongoc/src/mongoc/mongoc-stream.c",
            "*/src/libmongoc/src/mongoc/mongoc-structured-log.c",
            "*/src/libmongoc/src/mongoc/mongoc-timeout.c",
            "*/src/libmongoc/src/mongoc/mongoc-topology-background-monitoring.c",
            "*/src/libmongoc/src/mongoc/mongoc-topology-description-apm.c",
            "*/src/libmongoc/src/mongoc/mongoc-topology-description.c",
            "*/src/libmongoc/src/mongoc/mongoc-topology-scanner.c",
            "*/src/libmongoc/src/mongoc/mongoc-topology.c",
            "*/src/libmongoc/src/mongoc/mongoc-ts-pool.c",
            "*/src/libmongoc/src/mongoc/mongoc-uri.c",
            "*/src/libmongoc/src/mongoc/mongoc-util.c",
            "*/src/libmongoc/src/mongoc/mongoc-version-functions.c",
            "*/src/libmongoc/src/mongoc/mongoc-write-command.c",
            "*/src/libmongoc/src/mongoc/mongoc-write-concern.c",
            "*/src/libmongoc/src/mongoc/service-gcp.c",
            "*/src/kms-message/src/hexlify.c",
            "*/src/kms-message/src/kms_azure_request.c",
            "*/src/kms-message/src/kms_b64.c",
            "*/src/kms-message/src/kms_caller_identity_request.c",
            "*/src/kms-message/src/kms_decrypt_request.c",
            "*/src/kms-message/src/kms_encrypt_request.c",
            "*/src/kms-message/src/kms_gcp_request.c",
            "*/src/kms-message/src/kms_kmip_reader_writer.c",
            "*/src/kms-message/src/kms_kmip_request.c",
            "*/src/kms-message/src/kms_kmip_response.c",
            "*/src/kms-message/src/kms_kmip_response_parser.c",
            "*/src/kms-message/src/kms_kv_list.c",
            "*/src/kms-message/src/kms_message.c",
            "*/src/kms-message/src/kms_port.c",
            "*/src/kms-message/src/kms_request.c",
            "*/src/kms-message/src/kms_request_opt.c",
            "*/src/kms-message/src/kms_request_str.c",
            "*/src/kms-message/src/kms_response.c",
            "*/src/kms-message/src/kms_response_parser.c",
            "*/src/kms-message/src/sort.c",
            "mcpp_generated/kms/crypto_libcrypto.c",
            "mcpp_generated/kms/crypto_none.c",
        },
        cflags = {
            "-DBSON_COMPILATION",
            "-DMONGOC_COMPILATION",
            "-DBSON_STATIC",
            "-DMONGOC_STATIC",
            "-DKMS_MSG_STATIC",
            "-DKMS_MESSAGE_LITTLE_ENDIAN",
            "-DUTF8PROC_STATIC",
            "-DMCOMMON_NAME_PREFIX=_mwrap_mcommon",
            "-DJSONSL_PARSE_NAN",
            "-Dassemble_query=mwrap_mongoc_assemble_query",
            "-Dassemble_query_result_cleanup=mwrap_mongoc_assemble_query_result_cleanup",
            "-Dbin_to_hex=mwrap_mongoc_bin_to_hex",
            "-D_change_stream_init=mwrap_mongoc_change_stream_init",
            "-D_dec128_istreq=mwrap_mongoc_dec128_istreq",
            "-D_dec128_tolower=mwrap_mongoc_dec128_tolower",
            "-D_free_verified_chain=mwrap_mongoc_free_verified_chain",
            "-Dgcp_access_token_destroy=mwrap_mongoc_gcp_access_token_destroy",
            "-Dgcp_access_token_from_gcp_server=mwrap_mongoc_gcp_access_token_from_gcp_server",
            "-Dgcp_access_token_try_parse_from_json=mwrap_mongoc_gcp_access_token_try_parse_from_json",
            "-Dgcp_identity_token_from_gcp_server=mwrap_mongoc_gcp_identity_token_from_gcp_server",
            "-Dgcp_request_destroy=mwrap_mongoc_gcp_request_destroy",
            "-Dgcp_request_init=mwrap_mongoc_gcp_request_init",
            "-D_get_extensions=mwrap_mongoc_get_extensions",
            "-D_get_first_existing=mwrap_mongoc_get_first_existing",
            "-D_get_must_staple=mwrap_mongoc_get_must_staple",
            "-D_get_next_batch=mwrap_mongoc_get_next_batch",
            "-D_get_timeout_ms=mwrap_mongoc_get_timeout_ms",
            "-D_get_verified_chain=mwrap_mongoc_get_verified_chain",
            "-DgLogTrace=mwrap_mongoc_gLogTrace",
            "-DgSDAMTransitionTable=mwrap_mongoc_gSDAMTransitionTable",
            "-D_has_write_key=mwrap_mongoc_has_write_key",
            "-Dhexlify=mwrap_mongoc_hexlify",
            "-Dhex_to_bin=mwrap_mongoc_hex_to_bin",
            "-Dinsertionsort=mwrap_mongoc_insertionsort",
            "-D_is_retryable_read=mwrap_mongoc_is_retryable_read",
            "-Djsonsl_destroy=mwrap_mongoc_jsonsl_destroy",
            "-Djsonsl_feed=mwrap_mongoc_jsonsl_feed",
            "-Djsonsl_jpr_destroy=mwrap_mongoc_jsonsl_jpr_destroy",
            "-Djsonsl_jpr_match=mwrap_mongoc_jsonsl_jpr_match",
            "-Djsonsl_jpr_match_state=mwrap_mongoc_jsonsl_jpr_match_state",
            "-Djsonsl_jpr_match_state_cleanup=mwrap_mongoc_jsonsl_jpr_match_state_cleanup",
            "-Djsonsl_jpr_match_state_init=mwrap_mongoc_jsonsl_jpr_match_state_init",
            "-Djsonsl_jpr_new=mwrap_mongoc_jsonsl_jpr_new",
            "-Djsonsl_new=mwrap_mongoc_jsonsl_new",
            "-Djsonsl_path_match=mwrap_mongoc_jsonsl_path_match",
            "-Djsonsl_reset=mwrap_mongoc_jsonsl_reset",
            "-Djsonsl_strerror=mwrap_mongoc_jsonsl_strerror",
            "-Djsonsl_strmatchtype=mwrap_mongoc_jsonsl_strmatchtype",
            "-Djsonsl_strtype=mwrap_mongoc_jsonsl_strtype",
            "-Djsonsl_util_unescape_ex=mwrap_mongoc_jsonsl_util_unescape_ex",
            "-Dkmip_reader_destroy=mwrap_mongoc_kmip_reader_destroy",
            "-Dkmip_reader_find=mwrap_mongoc_kmip_reader_find",
            "-Dkmip_reader_find_and_read_bytes=mwrap_mongoc_kmip_reader_find_and_read_bytes",
            "-Dkmip_reader_find_and_read_enum=mwrap_mongoc_kmip_reader_find_and_read_enum",
            "-Dkmip_reader_find_and_recurse=mwrap_mongoc_kmip_reader_find_and_recurse",
            "-Dkmip_reader_has_data=mwrap_mongoc_kmip_reader_has_data",
            "-Dkmip_reader_in_place=mwrap_mongoc_kmip_reader_in_place",
            "-Dkmip_reader_new=mwrap_mongoc_kmip_reader_new",
            "-Dkmip_reader_read_bool=mwrap_mongoc_kmip_reader_read_bool",
            "-Dkmip_reader_read_bytes=mwrap_mongoc_kmip_reader_read_bytes",
            "-Dkmip_reader_read_enumeration=mwrap_mongoc_kmip_reader_read_enumeration",
            "-Dkmip_reader_read_integer=mwrap_mongoc_kmip_reader_read_integer",
            "-Dkmip_reader_read_length=mwrap_mongoc_kmip_reader_read_length",
            "-Dkmip_reader_read_long_integer=mwrap_mongoc_kmip_reader_read_long_integer",
            "-Dkmip_reader_read_string=mwrap_mongoc_kmip_reader_read_string",
            "-Dkmip_reader_read_tag=mwrap_mongoc_kmip_reader_read_tag",
            "-Dkmip_reader_read_type=mwrap_mongoc_kmip_reader_read_type",
            "-Dkmip_reader_read_u16=mwrap_mongoc_kmip_reader_read_u16",
            "-Dkmip_reader_read_u32=mwrap_mongoc_kmip_reader_read_u32",
            "-Dkmip_reader_read_u64=mwrap_mongoc_kmip_reader_read_u64",
            "-Dkmip_reader_read_u8=mwrap_mongoc_kmip_reader_read_u8",
            "-Dkmip_writer_begin_struct=mwrap_mongoc_kmip_writer_begin_struct",
            "-Dkmip_writer_close_struct=mwrap_mongoc_kmip_writer_close_struct",
            "-Dkmip_writer_destroy=mwrap_mongoc_kmip_writer_destroy",
            "-Dkmip_writer_get_buffer=mwrap_mongoc_kmip_writer_get_buffer",
            "-Dkmip_writer_new=mwrap_mongoc_kmip_writer_new",
            "-Dkmip_writer_write_bool=mwrap_mongoc_kmip_writer_write_bool",
            "-Dkmip_writer_write_bytes=mwrap_mongoc_kmip_writer_write_bytes",
            "-Dkmip_writer_write_datetime=mwrap_mongoc_kmip_writer_write_datetime",
            "-Dkmip_writer_write_enumeration=mwrap_mongoc_kmip_writer_write_enumeration",
            "-Dkmip_writer_write_integer=mwrap_mongoc_kmip_writer_write_integer",
            "-Dkmip_writer_write_long_integer=mwrap_mongoc_kmip_writer_write_long_integer",
            "-Dkmip_writer_write_string=mwrap_mongoc_kmip_writer_write_string",
            "-Dkmip_writer_write_tag_enum=mwrap_mongoc_kmip_writer_write_tag_enum",
            "-Dkmip_writer_write_u16=mwrap_mongoc_kmip_writer_write_u16",
            "-Dkmip_writer_write_u32=mwrap_mongoc_kmip_writer_write_u32",
            "-Dkmip_writer_write_u64=mwrap_mongoc_kmip_writer_write_u64",
            "-Dkmip_writer_write_u8=mwrap_mongoc_kmip_writer_write_u8",
            "-DkZeroObjectId=mwrap_mongoc_kZeroObjectId",
            "-Dmcd_azure_access_token_destroy=mwrap_mongoc_mcd_azure_access_token_destroy",
            "-Dmcd_azure_access_token_from_imds=mwrap_mongoc_mcd_azure_access_token_from_imds",
            "-Dmcd_azure_access_token_try_init_from_json_str=mwrap_mongoc_mcd_azure_access_token_try_init_from_json_str",
            "-Dmcd_azure_imds_request_destroy=mwrap_mongoc_mcd_azure_imds_request_destroy",
            "-Dmcd_azure_imds_request_init=mwrap_mongoc_mcd_azure_imds_request_init",
            "-Dmcd_nsinfo_append=mwrap_mongoc_mcd_nsinfo_append",
            "-Dmcd_nsinfo_as_document_sequence=mwrap_mongoc_mcd_nsinfo_as_document_sequence",
            "-Dmcd_nsinfo_destroy=mwrap_mongoc_mcd_nsinfo_destroy",
            "-Dmcd_nsinfo_find=mwrap_mongoc_mcd_nsinfo_find",
            "-Dmcd_nsinfo_get_bson_size=mwrap_mongoc_mcd_nsinfo_get_bson_size",
            "-Dmcd_nsinfo_new=mwrap_mongoc_mcd_nsinfo_new",
            "-Dmcd_rpc_header_get_message_length=mwrap_mongoc_mcd_rpc_header_get_message_length",
            "-Dmcd_rpc_header_get_op_code=mwrap_mongoc_mcd_rpc_header_get_op_code",
            "-Dmcd_rpc_header_get_request_id=mwrap_mongoc_mcd_rpc_header_get_request_id",
            "-Dmcd_rpc_header_get_response_to=mwrap_mongoc_mcd_rpc_header_get_response_to",
            "-Dmcd_rpc_header_set_message_length=mwrap_mongoc_mcd_rpc_header_set_message_length",
            "-Dmcd_rpc_header_set_op_code=mwrap_mongoc_mcd_rpc_header_set_op_code",
            "-Dmcd_rpc_header_set_request_id=mwrap_mongoc_mcd_rpc_header_set_request_id",
            "-Dmcd_rpc_header_set_response_to=mwrap_mongoc_mcd_rpc_header_set_response_to",
            "-Dmcd_rpc_message_check_ok=mwrap_mongoc_mcd_rpc_message_check_ok",
            "-Dmcd_rpc_message_compress=mwrap_mongoc_mcd_rpc_message_compress",
            "-Dmcd_rpc_message_decompress=mwrap_mongoc_mcd_rpc_message_decompress",
            "-Dmcd_rpc_message_decompress_if_necessary=mwrap_mongoc_mcd_rpc_message_decompress_if_necessary",
            "-Dmcd_rpc_message_destroy=mwrap_mongoc_mcd_rpc_message_destroy",
            "-Dmcd_rpc_message_egress=mwrap_mongoc_mcd_rpc_message_egress",
            "-Dmcd_rpc_message_from_data=mwrap_mongoc_mcd_rpc_message_from_data",
            "-Dmcd_rpc_message_from_data_in_place=mwrap_mongoc_mcd_rpc_message_from_data_in_place",
            "-Dmcd_rpc_message_get_body=mwrap_mongoc_mcd_rpc_message_get_body",
            "-Dmcd_rpc_message_ingress=mwrap_mongoc_mcd_rpc_message_ingress",
            "-Dmcd_rpc_message_new=mwrap_mongoc_mcd_rpc_message_new",
            "-Dmcd_rpc_message_reset=mwrap_mongoc_mcd_rpc_message_reset",
            "-Dmcd_rpc_message_set_length=mwrap_mongoc_mcd_rpc_message_set_length",
            "-Dmcd_rpc_message_to_iovecs=mwrap_mongoc_mcd_rpc_message_to_iovecs",
            "-Dmcd_rpc_op_compressed_get_compressed_message=mwrap_mongoc_mcd_rpc_op_compressed_get_compressed_message",
            "-Dmcd_rpc_op_compressed_get_compressed_message_length=mwrap_mongoc_mcd_rpc_op_compressed_get_compressed_message_length",
            "-Dmcd_rpc_op_compressed_get_compressor_id=mwrap_mongoc_mcd_rpc_op_compressed_get_compressor_id",
            "-Dmcd_rpc_op_compressed_get_original_opcode=mwrap_mongoc_mcd_rpc_op_compressed_get_original_opcode",
            "-Dmcd_rpc_op_compressed_get_uncompressed_size=mwrap_mongoc_mcd_rpc_op_compressed_get_uncompressed_size",
            "-Dmcd_rpc_op_compressed_set_compressed_message=mwrap_mongoc_mcd_rpc_op_compressed_set_compressed_message",
            "-Dmcd_rpc_op_compressed_set_compressor_id=mwrap_mongoc_mcd_rpc_op_compressed_set_compressor_id",
            "-Dmcd_rpc_op_compressed_set_original_opcode=mwrap_mongoc_mcd_rpc_op_compressed_set_original_opcode",
            "-Dmcd_rpc_op_compressed_set_uncompressed_size=mwrap_mongoc_mcd_rpc_op_compressed_set_uncompressed_size",
            "-Dmcd_rpc_op_delete_get_flags=mwrap_mongoc_mcd_rpc_op_delete_get_flags",
            "-Dmcd_rpc_op_delete_get_full_collection_name=mwrap_mongoc_mcd_rpc_op_delete_get_full_collection_name",
            "-Dmcd_rpc_op_delete_get_selector=mwrap_mongoc_mcd_rpc_op_delete_get_selector",
            "-Dmcd_rpc_op_delete_set_flags=mwrap_mongoc_mcd_rpc_op_delete_set_flags",
            "-Dmcd_rpc_op_delete_set_full_collection_name=mwrap_mongoc_mcd_rpc_op_delete_set_full_collection_name",
            "-Dmcd_rpc_op_delete_set_selector=mwrap_mongoc_mcd_rpc_op_delete_set_selector",
            "-Dmcd_rpc_op_get_more_get_cursor_id=mwrap_mongoc_mcd_rpc_op_get_more_get_cursor_id",
            "-Dmcd_rpc_op_get_more_get_full_collection_name=mwrap_mongoc_mcd_rpc_op_get_more_get_full_collection_name",
            "-Dmcd_rpc_op_get_more_get_number_to_return=mwrap_mongoc_mcd_rpc_op_get_more_get_number_to_return",
            "-Dmcd_rpc_op_get_more_set_cursor_id=mwrap_mongoc_mcd_rpc_op_get_more_set_cursor_id",
            "-Dmcd_rpc_op_get_more_set_full_collection_name=mwrap_mongoc_mcd_rpc_op_get_more_set_full_collection_name",
            "-Dmcd_rpc_op_get_more_set_number_to_return=mwrap_mongoc_mcd_rpc_op_get_more_set_number_to_return",
            "-Dmcd_rpc_op_insert_get_documents=mwrap_mongoc_mcd_rpc_op_insert_get_documents",
            "-Dmcd_rpc_op_insert_get_documents_len=mwrap_mongoc_mcd_rpc_op_insert_get_documents_len",
            "-Dmcd_rpc_op_insert_get_flags=mwrap_mongoc_mcd_rpc_op_insert_get_flags",
            "-Dmcd_rpc_op_insert_get_full_collection_name=mwrap_mongoc_mcd_rpc_op_insert_get_full_collection_name",
            "-Dmcd_rpc_op_insert_set_documents=mwrap_mongoc_mcd_rpc_op_insert_set_documents",
            "-Dmcd_rpc_op_insert_set_flags=mwrap_mongoc_mcd_rpc_op_insert_set_flags",
            "-Dmcd_rpc_op_insert_set_full_collection_name=mwrap_mongoc_mcd_rpc_op_insert_set_full_collection_name",
            "-Dmcd_rpc_op_kill_cursors_get_cursor_ids=mwrap_mongoc_mcd_rpc_op_kill_cursors_get_cursor_ids",
            "-Dmcd_rpc_op_kill_cursors_get_number_of_cursor_ids=mwrap_mongoc_mcd_rpc_op_kill_cursors_get_number_of_cursor_ids",
            "-Dmcd_rpc_op_kill_cursors_set_cursor_ids=mwrap_mongoc_mcd_rpc_op_kill_cursors_set_cursor_ids",
            "-Dmcd_rpc_op_msg_get_checksum=mwrap_mongoc_mcd_rpc_op_msg_get_checksum",
            "-Dmcd_rpc_op_msg_get_flag_bits=mwrap_mongoc_mcd_rpc_op_msg_get_flag_bits",
            "-Dmcd_rpc_op_msg_get_sections_count=mwrap_mongoc_mcd_rpc_op_msg_get_sections_count",
            "-Dmcd_rpc_op_msg_section_get_body=mwrap_mongoc_mcd_rpc_op_msg_section_get_body",
            "-Dmcd_rpc_op_msg_section_get_document_sequence=mwrap_mongoc_mcd_rpc_op_msg_section_get_document_sequence",
            "-Dmcd_rpc_op_msg_section_get_document_sequence_length=mwrap_mongoc_mcd_rpc_op_msg_section_get_document_sequence_length",
            "-Dmcd_rpc_op_msg_section_get_identifier=mwrap_mongoc_mcd_rpc_op_msg_section_get_identifier",
            "-Dmcd_rpc_op_msg_section_get_kind=mwrap_mongoc_mcd_rpc_op_msg_section_get_kind",
            "-Dmcd_rpc_op_msg_section_get_length=mwrap_mongoc_mcd_rpc_op_msg_section_get_length",
            "-Dmcd_rpc_op_msg_section_set_body=mwrap_mongoc_mcd_rpc_op_msg_section_set_body",
            "-Dmcd_rpc_op_msg_section_set_document_sequence=mwrap_mongoc_mcd_rpc_op_msg_section_set_document_sequence",
            "-Dmcd_rpc_op_msg_section_set_identifier=mwrap_mongoc_mcd_rpc_op_msg_section_set_identifier",
            "-Dmcd_rpc_op_msg_section_set_kind=mwrap_mongoc_mcd_rpc_op_msg_section_set_kind",
            "-Dmcd_rpc_op_msg_section_set_length=mwrap_mongoc_mcd_rpc_op_msg_section_set_length",
            "-Dmcd_rpc_op_msg_set_checksum=mwrap_mongoc_mcd_rpc_op_msg_set_checksum",
            "-Dmcd_rpc_op_msg_set_flag_bits=mwrap_mongoc_mcd_rpc_op_msg_set_flag_bits",
            "-Dmcd_rpc_op_msg_set_sections_count=mwrap_mongoc_mcd_rpc_op_msg_set_sections_count",
            "-Dmcd_rpc_op_query_get_flags=mwrap_mongoc_mcd_rpc_op_query_get_flags",
            "-Dmcd_rpc_op_query_get_full_collection_name=mwrap_mongoc_mcd_rpc_op_query_get_full_collection_name",
            "-Dmcd_rpc_op_query_get_number_to_return=mwrap_mongoc_mcd_rpc_op_query_get_number_to_return",
            "-Dmcd_rpc_op_query_get_number_to_skip=mwrap_mongoc_mcd_rpc_op_query_get_number_to_skip",
            "-Dmcd_rpc_op_query_get_query=mwrap_mongoc_mcd_rpc_op_query_get_query",
            "-Dmcd_rpc_op_query_get_return_fields_selector=mwrap_mongoc_mcd_rpc_op_query_get_return_fields_selector",
            "-Dmcd_rpc_op_query_set_flags=mwrap_mongoc_mcd_rpc_op_query_set_flags",
            "-Dmcd_rpc_op_query_set_full_collection_name=mwrap_mongoc_mcd_rpc_op_query_set_full_collection_name",
            "-Dmcd_rpc_op_query_set_number_to_return=mwrap_mongoc_mcd_rpc_op_query_set_number_to_return",
            "-Dmcd_rpc_op_query_set_number_to_skip=mwrap_mongoc_mcd_rpc_op_query_set_number_to_skip",
            "-Dmcd_rpc_op_query_set_query=mwrap_mongoc_mcd_rpc_op_query_set_query",
            "-Dmcd_rpc_op_query_set_return_fields_selector=mwrap_mongoc_mcd_rpc_op_query_set_return_fields_selector",
            "-Dmcd_rpc_op_reply_get_cursor_id=mwrap_mongoc_mcd_rpc_op_reply_get_cursor_id",
            "-Dmcd_rpc_op_reply_get_documents=mwrap_mongoc_mcd_rpc_op_reply_get_documents",
            "-Dmcd_rpc_op_reply_get_documents_len=mwrap_mongoc_mcd_rpc_op_reply_get_documents_len",
            "-Dmcd_rpc_op_reply_get_number_returned=mwrap_mongoc_mcd_rpc_op_reply_get_number_returned",
            "-Dmcd_rpc_op_reply_get_response_flags=mwrap_mongoc_mcd_rpc_op_reply_get_response_flags",
            "-Dmcd_rpc_op_reply_get_starting_from=mwrap_mongoc_mcd_rpc_op_reply_get_starting_from",
            "-Dmcd_rpc_op_reply_set_cursor_id=mwrap_mongoc_mcd_rpc_op_reply_set_cursor_id",
            "-Dmcd_rpc_op_reply_set_documents=mwrap_mongoc_mcd_rpc_op_reply_set_documents",
            "-Dmcd_rpc_op_reply_set_number_returned=mwrap_mongoc_mcd_rpc_op_reply_set_number_returned",
            "-Dmcd_rpc_op_reply_set_response_flags=mwrap_mongoc_mcd_rpc_op_reply_set_response_flags",
            "-Dmcd_rpc_op_reply_set_starting_from=mwrap_mongoc_mcd_rpc_op_reply_set_starting_from",
            "-Dmcd_rpc_op_update_get_flags=mwrap_mongoc_mcd_rpc_op_update_get_flags",
            "-Dmcd_rpc_op_update_get_full_collection_name=mwrap_mongoc_mcd_rpc_op_update_get_full_collection_name",
            "-Dmcd_rpc_op_update_get_selector=mwrap_mongoc_mcd_rpc_op_update_get_selector",
            "-Dmcd_rpc_op_update_get_update=mwrap_mongoc_mcd_rpc_op_update_get_update",
            "-Dmcd_rpc_op_update_set_flags=mwrap_mongoc_mcd_rpc_op_update_set_flags",
            "-Dmcd_rpc_op_update_set_full_collection_name=mwrap_mongoc_mcd_rpc_op_update_set_full_collection_name",
            "-Dmcd_rpc_op_update_set_selector=mwrap_mongoc_mcd_rpc_op_update_set_selector",
            "-Dmcd_rpc_op_update_set_update=mwrap_mongoc_mcd_rpc_op_update_set_update",
            "-Dmcommon_oid_is_zero=mwrap_mongoc_mcommon_oid_is_zero",
            "-Dmcommon_oid_set_zero=mwrap_mongoc_mcommon_oid_set_zero",
            "-Dmc_tpld_modify_begin=mwrap_mongoc_mc_tpld_modify_begin",
            "-Dmc_tpld_modify_commit=mwrap_mongoc_mc_tpld_modify_commit",
            "-Dmc_tpld_modify_drop=mwrap_mongoc_mc_tpld_modify_drop",
            "-D_siphash=mwrap_mongoc_siphash",
            "-D_sip_round=mwrap_mongoc_sip_round",
            "-Dunhexlify=mwrap_mongoc_unhexlify",
            "-Dvalidate_replace=mwrap_mongoc_validate_replace",
        },
        features = {
            ["openssl"] = {
                defines = { "MWRAP_MONGOC_OPENSSL=1" },
                deps = { ["compat.openssl"] = "~3.5.9" },
            },
        },
        targets = { mongoc = { kind = "lib" } },
        deps    = {
            ["compat.zlib"] = "^1.3.2", ["compat.zstd"] = "^1.5.7", ["compat.utf8proc"] = "^2.10.0",
        },
        linux = {
            cflags  = { "-pthread", "-D_XOPEN_SOURCE=700", "-D_BSD_SOURCE", "-D_DEFAULT_SOURCE" },
            ldflags = { "-pthread", "-lm", "-lrt", "-lresolv" },
        },
        macosx = {
            cflags  = { "-D_DARWIN_C_SOURCE" },
            ldflags = { "-lresolv" },
        },
        windows = {
            sources = {
                "*/src/libmongoc/src/mongoc/mongoc-cluster-sspi.c",
                "*/src/libmongoc/src/mongoc/mongoc-sspi.c",
                "*/src/libmongoc/src/mongoc/mongoc-sasl.c",
            },
            cflags = { "-D_CRT_SECURE_NO_WARNINGS", "-D_WIN32_WINNT=0x0601" },
            -- By name: cl.exe's link.exe does not read `-l`.
            runtime = { libraries = { "ws2_32", "dnsapi", "secur32", "crypt32", "shlwapi", "bcrypt", "advapi32" } },
        },
        target_cfg = {
            ['cfg(compiler = "msvc")'] = { cflags = { "/std:c17" } },
        },
    },
}
