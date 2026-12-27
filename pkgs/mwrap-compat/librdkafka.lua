-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- librdkafka, the C client of Apache Kafka (producer, consumer, admin and the in-process mock cluster), built from the
-- source list of upstream's src/CMakeLists.txt as the static library. config.h, which upstream's configure writes, and
-- the installed headers <librdkafka/*.h> are written here.
--
--   default   gzip by compat.zlib, zstd by compat.zstd, lz4 by compat.lz4, snappy by upstream's own port; no TLS; SASL
--             PLAIN (and on Windows the system's SSPI).
--   openssl   TLS and SASL SCRAM and OAUTHBEARER by compat.openssl. On Windows the link also needs mwrap's patch
--             modules/librdkafka/patches/: rdkafka_ssl.c names libcrypto.lib and libssl.lib, which compat.openssl
--             does not make.
--
-- Not built: the OAUTHBEARER OIDC methods (they need libcurl) and SASL through Cyrus. Upstream's bundled copies of lz4,
-- xxHash and cJSON are replaced by compat.lz4, compat.xxhash and compat.cjson. Its copy of nanopb (0.4.8-dev) stays,
-- with its pb_* symbols renamed so that compat.nanopb can be in the same program: the generated opentelemetry/*.pb.c
-- include it by a relative path.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "librdkafka",
    description = "librdkafka: Apache Kafka client (producer, consumer, admin, mock cluster); TLS by the openssl feature",
    licenses    = { "BSD-2-Clause" },
    repo        = "https://github.com/confluentinc/librdkafka",
    type        = "package",

    xpm = {
        linux = {
            ["2.16.0"] = {
                url = {
                    GLOBAL = "https://github.com/confluentinc/librdkafka/archive/refs/tags/v2.16.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/librdkafka/releases/download/2.16.0/librdkafka-2.16.0.tar.gz",
                },
                sha256 = "e6b61de61d3282879a88e4ee3d9f634a8b05bf78a9198dfc25c4820c0c9ed231",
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
        license_files = { "*/LICENSE*" },
        generated_files = {
            ["mcpp_generated/public/librdkafka/rdkafka.h"] =
[[
/* <librdkafka/rdkafka.h>, the name upstream installs src/rdkafka.h under; the static library. */
#ifndef LIBRDKAFKA_STATICLIB
#define LIBRDKAFKA_STATICLIB
#endif
#include "../../../librdkafka-2.16.0/src/rdkafka.h"
]],
            ["mcpp_generated/public/librdkafka/rdkafka_mock.h"] =
[[
/* <librdkafka/rdkafka_mock.h>, the name upstream installs src/rdkafka_mock.h under. */
#include "rdkafka.h"
#include "../../../librdkafka-2.16.0/src/rdkafka_mock.h"
]],
            -- src/rd.h includes "../config.h", looked for beside src/ and then beside each include directory: the file
            -- sits above an include directory of its own, so that no <config.h> is on a consumer's include path.
            ["mcpp_generated/cfg/inc/mwrap_librdkafka_config_dir.h"] =
[[
/* Only here to make the directory; librdkafka's config.h is one level up. */
]],
            -- nanopb's and opentelemetry's headers include "nanopb/..." and "opentelemetry/..." as src/ were an include
            -- directory, which it cannot be (queue.h, rd.h ...): these forward, for the library's own units.
            ["mcpp_generated/cfg/inc/nanopb/pb.h"] =
[[
#if defined(LIBRDKAFKA_BUILD)
#include "../../../../librdkafka-2.16.0/src/nanopb/pb.h"
#elif defined(__has_include_next)
#if __has_include_next(<nanopb/pb.h>)
#include_next <nanopb/pb.h>
#endif
#endif
]],
            ["mcpp_generated/cfg/inc/nanopb/pb_common.h"] =
[[
#if defined(LIBRDKAFKA_BUILD)
#include "../../../../librdkafka-2.16.0/src/nanopb/pb_common.h"
#endif
]],
            ["mcpp_generated/cfg/inc/nanopb/pb_decode.h"] =
[[
#if defined(LIBRDKAFKA_BUILD)
#include "../../../../librdkafka-2.16.0/src/nanopb/pb_decode.h"
#endif
]],
            ["mcpp_generated/cfg/inc/nanopb/pb_encode.h"] =
[[
#if defined(LIBRDKAFKA_BUILD)
#include "../../../../librdkafka-2.16.0/src/nanopb/pb_encode.h"
#endif
]],
            ["mcpp_generated/cfg/inc/opentelemetry/common.pb.h"] =
[[
#if defined(LIBRDKAFKA_BUILD)
#include "../../../../librdkafka-2.16.0/src/opentelemetry/common.pb.h"
#endif
]],
            ["mcpp_generated/cfg/inc/opentelemetry/metrics.pb.h"] =
[[
#if defined(LIBRDKAFKA_BUILD)
#include "../../../../librdkafka-2.16.0/src/opentelemetry/metrics.pb.h"
#endif
]],
            ["mcpp_generated/cfg/inc/opentelemetry/resource.pb.h"] =
[[
#if defined(LIBRDKAFKA_BUILD)
#include "../../../../librdkafka-2.16.0/src/opentelemetry/resource.pb.h"
#endif
]],
            ["mcpp_generated/cfg/config.h"] =
[[
/* The config.h of librdkafka 2.16.0's configure, with what it finds on Linux and macOS. */
#ifndef MWRAP_LIBRDKAFKA_CONFIG_H
#define MWRAP_LIBRDKAFKA_CONFIG_H

#define WITHOUT_OPTIMIZATION 0
#define ENABLE_DEVEL 0
#define ENABLE_REFCNT_DEBUG 0

#define HAVE_ATOMICS_32 1
#define HAVE_ATOMICS_32_ATOMIC 1
#define HAVE_ATOMICS_32_SYNC 0
#define ATOMIC_OP32(OP1,OP2,PTR,VAL) __atomic_ ## OP1 ## _ ## OP2(PTR, VAL, __ATOMIC_SEQ_CST)
#define HAVE_ATOMICS_64 1
#define HAVE_ATOMICS_64_ATOMIC 1
#define HAVE_ATOMICS_64_SYNC 0
#define ATOMIC_OP64(OP1,OP2,PTR,VAL) __atomic_ ## OP1 ## _ ## OP2(PTR, VAL, __ATOMIC_SEQ_CST)

#define WITH_PKGCONFIG 0
#define WITH_HDRHISTOGRAM 1
#define WITH_ZLIB 1
#define WITH_ZSTD 1
#define WITH_LZ4_EXT 1
#define WITH_SNAPPY 1
#define WITH_SOCKEM 1
#define WITH_CURL 0
#define WITH_OAUTHBEARER_OIDC 0
#define WITH_LIBDL 1
#define WITH_PLUGINS 1
#define WITH_SASL 0
#define WITH_SASL_CYRUS 0
#if defined(MWRAP_RDKAFKA_SSL)
#define WITH_SSL 1
#define WITH_SASL_SCRAM 1
#define WITH_SASL_OAUTHBEARER 1
#else
#define WITH_SSL 0
#define WITH_SASL_SCRAM 0
#define WITH_SASL_OAUTHBEARER 0
#endif

#define HAVE_REGEX 1
#define HAVE_STRNDUP 1
#define HAVE_RAND_R 1
#if defined(__APPLE__)
#define HAVE_GETENTROPY 0
#define HAVE_PTHREAD_SETNAME_DARWIN 1
#define WITH_C11THREADS 0
#define SOLIB_EXT ".dylib"
#else
#define HAVE_GETENTROPY 1
#define HAVE_PTHREAD_SETNAME_GNU 1
#define WITH_C11THREADS 1
#define SOLIB_EXT ".so"
#endif
#define HAVE_PTHREAD_SETNAME_FREEBSD 0
#if defined(__x86_64__)
#define WITH_CRC32C_HW 1
#else
#define WITH_CRC32C_HW 0
#endif

#define BUILT_WITH "MCPP ZLIB ZSTD LZ4_EXT SNAPPY HDRHISTOGRAM"

#endif
]],
            ["mcpp_generated/mwrap_regexp.c"] =
[[
/* The regular expressions of platforms without <regex.h> (upstream's HAVE_REGEX=OFF): Windows. */
#if defined(_WIN32)
#include "../librdkafka-2.16.0/src/regexp.c"
#else
typedef int mwrap_rdkafka_libc_regex;
#endif
]],
            ["mcpp_generated/mwrap_snappy.c"] =
[[
/* src/snappy.c, with its branch for _MSC_VER mended (clang targeting that ABI takes it too). That branch passes int *
   where _BitScanForward takes unsigned long *, and counts the trailing zeros of eight bytes with _BitScanReverse64,
   which finds the highest set bit: on x86_64 the compressor then takes a match to be longer than it is. */
#if defined(_MSC_VER)
#include "../librdkafka-2.16.0/src/rd.h"
#include <intrin.h>
static __inline unsigned char mwrap_rdkafka_bsf(int *index, unsigned long mask) {
    unsigned long found = 0;
    const unsigned char any = _BitScanForward(&found, mask);
    *index = (int)found;
    return any;
}
#if defined(_M_X64)
static __inline unsigned char mwrap_rdkafka_bsf64(int *index, unsigned __int64 mask) {
    unsigned long found = 0;
    const unsigned char any = _BitScanForward64(&found, mask);
    *index = (int)found;
    return any;
}
#define _BitScanReverse64 mwrap_rdkafka_bsf64
#endif
#define _BitScanForward mwrap_rdkafka_bsf
#endif
#include "../librdkafka-2.16.0/src/snappy.c"
]],
        },
        -- A consumer sees <librdkafka/rdkafka.h> and <librdkafka/rdkafka_mock.h>.
        include_dirs = { "mcpp_generated/public", "mcpp_generated/cfg/inc" },
        sources = {
            "*/src/crc32c.c",
            "*/src/rdaddr.c",
            "*/src/rdavl.c",
            "*/src/rdbuf.c",
            "*/src/rdcrc32.c",
            "*/src/rdfnv1a.c",
            "*/src/rdbase64.c",
            "*/src/rdkafka.c",
            "*/src/rdkafka_assignor.c",
            "*/src/rdkafka_broker.c",
            "*/src/rdkafka_buf.c",
            "*/src/rdkafka_cgrp.c",
            "*/src/rdkafka_conf.c",
            "*/src/rdkafka_event.c",
            "*/src/rdkafka_feature.c",
            "*/src/rdkafka_lz4.c",
            "*/src/rdkafka_metadata.c",
            "*/src/rdkafka_metadata_cache.c",
            "*/src/rdkafka_msg.c",
            "*/src/rdkafka_msgset_reader.c",
            "*/src/rdkafka_msgset_writer.c",
            "*/src/rdkafka_offset.c",
            "*/src/rdkafka_op.c",
            "*/src/rdkafka_partition.c",
            "*/src/rdkafka_share_acknowledgement.c",
            "*/src/rdkafka_pattern.c",
            "*/src/rdkafka_queue.c",
            "*/src/rdkafka_range_assignor.c",
            "*/src/rdkafka_request.c",
            "*/src/rdkafka_roundrobin_assignor.c",
            "*/src/rdkafka_sasl.c",
            "*/src/rdkafka_sasl_plain.c",
            "*/src/rdkafka_sticky_assignor.c",
            "*/src/rdkafka_subscription.c",
            "*/src/rdkafka_assignment.c",
            "*/src/rdkafka_timer.c",
            "*/src/rdkafka_topic.c",
            "*/src/rdkafka_transport.c",
            "*/src/rdkafka_interceptor.c",
            "*/src/rdkafka_header.c",
            "*/src/rdkafka_admin.c",
            "*/src/rdkafka_aux.c",
            "*/src/rdkafka_background.c",
            "*/src/rdkafka_idempotence.c",
            "*/src/rdkafka_txnmgr.c",
            "*/src/rdkafka_cert.c",
            "*/src/rdkafka_coord.c",
            "*/src/rdkafka_mock.c",
            "*/src/rdkafka_mock_handlers.c",
            "*/src/rdkafka_mock_cgrp.c",
            "*/src/rdkafka_mock_sharegrp.c",
            "*/src/rdkafka_error.c",
            "*/src/rdkafka_fetcher.c",
            "*/src/rdkafka_telemetry.c",
            "*/src/rdkafka_telemetry_decode.c",
            "*/src/rdkafka_telemetry_encode.c",
            "*/src/nanopb/pb_encode.c",
            "*/src/nanopb/pb_decode.c",
            "*/src/nanopb/pb_common.c",
            "*/src/opentelemetry/metrics.pb.c",
            "*/src/opentelemetry/common.pb.c",
            "*/src/opentelemetry/resource.pb.c",
            "*/src/rdlist.c",
            "*/src/rdlog.c",
            "*/src/rdmurmur2.c",
            "*/src/rdports.c",
            "*/src/rdrand.c",
            "*/src/rdregex.c",
            "*/src/rdstring.c",
            "*/src/rdunittest.c",
            "*/src/rdunittest_acknowledge.c",
            "*/src/rdunittest_fetcher.c",
            "*/src/rdunittest_msgset_errors.c",
            "*/src/rdvarint.c",
            "*/src/rdmap.c",
            "mcpp_generated/mwrap_snappy.c",
            "*/src/tinycthread.c",
            "*/src/tinycthread_extra.c",
            "*/src/rdhdrhistogram.c",
            "*/src/rddl.c",
            "*/src/rdkafka_plugin.c",
            "*/src/rdgz.c",
            "*/src/rdkafka_zstd.c",
            "mcpp_generated/mwrap_regexp.c",
        },
        cflags = {
            "-DLIBRDKAFKA_STATICLIB", "-DLIBRDKAFKA_BUILD",
            -- The global names of the sources that another library could define too: the bundled nanopb's pb_*,
            -- tinycthread's additions, a CRC table and the unit tests.
            "-Dcnd_timedwait_abs=mwrap_rdkafka_cnd_timedwait_abs",
            "-Dcnd_timedwait_ms=mwrap_rdkafka_cnd_timedwait_ms",
            "-Dcnd_timedwait_msp=mwrap_rdkafka_cnd_timedwait_msp", "-Dcrc_table=mwrap_rdkafka_crc_table",
            "-DisFullyBalanced0=mwrap_rdkafka_isFullyBalanced0",
            "-Dpb_close_string_substream=mwrap_rdkafka_pb_close_string_substream",
            "-Dpb_decode=mwrap_rdkafka_pb_decode", "-Dpb_decode_bool=mwrap_rdkafka_pb_decode_bool",
            "-Dpb_decode_ex=mwrap_rdkafka_pb_decode_ex", "-Dpb_decode_fixed32=mwrap_rdkafka_pb_decode_fixed32",
            "-Dpb_decode_fixed64=mwrap_rdkafka_pb_decode_fixed64",
            "-Dpb_decode_svarint=mwrap_rdkafka_pb_decode_svarint", "-Dpb_decode_tag=mwrap_rdkafka_pb_decode_tag",
            "-Dpb_decode_varint=mwrap_rdkafka_pb_decode_varint",
            "-Dpb_decode_varint32=mwrap_rdkafka_pb_decode_varint32",
            "-Dpb_default_field_callback=mwrap_rdkafka_pb_default_field_callback",
            "-Dpb_encode=mwrap_rdkafka_pb_encode", "-Dpb_encode_ex=mwrap_rdkafka_pb_encode_ex",
            "-Dpb_encode_fixed32=mwrap_rdkafka_pb_encode_fixed32",
            "-Dpb_encode_fixed64=mwrap_rdkafka_pb_encode_fixed64",
            "-Dpb_encode_string=mwrap_rdkafka_pb_encode_string",
            "-Dpb_encode_submessage=mwrap_rdkafka_pb_encode_submessage",
            "-Dpb_encode_svarint=mwrap_rdkafka_pb_encode_svarint", "-Dpb_encode_tag=mwrap_rdkafka_pb_encode_tag",
            "-Dpb_encode_tag_for_field=mwrap_rdkafka_pb_encode_tag_for_field",
            "-Dpb_encode_varint=mwrap_rdkafka_pb_encode_varint",
            "-Dpb_field_iter_begin=mwrap_rdkafka_pb_field_iter_begin",
            "-Dpb_field_iter_begin_const=mwrap_rdkafka_pb_field_iter_begin_const",
            "-Dpb_field_iter_begin_extension=mwrap_rdkafka_pb_field_iter_begin_extension",
            "-Dpb_field_iter_begin_extension_const=mwrap_rdkafka_pb_field_iter_begin_extension_const",
            "-Dpb_field_iter_find=mwrap_rdkafka_pb_field_iter_find",
            "-Dpb_field_iter_find_extension=mwrap_rdkafka_pb_field_iter_find_extension",
            "-Dpb_field_iter_next=mwrap_rdkafka_pb_field_iter_next",
            "-Dpb_get_encoded_size=mwrap_rdkafka_pb_get_encoded_size",
            "-Dpb_istream_from_buffer=mwrap_rdkafka_pb_istream_from_buffer",
            "-Dpb_make_string_substream=mwrap_rdkafka_pb_make_string_substream",
            "-Dpb_ostream_from_buffer=mwrap_rdkafka_pb_ostream_from_buffer", "-Dpb_read=mwrap_rdkafka_pb_read",
            "-Dpb_release=mwrap_rdkafka_pb_release", "-Dpb_skip_field=mwrap_rdkafka_pb_skip_field",
            "-Dpb_write=mwrap_rdkafka_pb_write", "-Drwlock_destroy=mwrap_rdkafka_rwlock_destroy",
            "-Drwlock_init=mwrap_rdkafka_rwlock_init", "-Drwlock_rdlock=mwrap_rdkafka_rwlock_rdlock",
            "-Drwlock_rdunlock=mwrap_rdkafka_rwlock_rdunlock", "-Drwlock_wrlock=mwrap_rdkafka_rwlock_wrlock",
            "-Drwlock_wrunlock=mwrap_rdkafka_rwlock_wrunlock", "-Dthrd_current_id=mwrap_rdkafka_thrd_current_id",
            "-Dthrd_is_current=mwrap_rdkafka_thrd_is_current", "-Dthrd_setname=mwrap_rdkafka_thrd_setname",
            "-Dunittest_sasl_oauthbearer=mwrap_rdkafka_unittest_sasl_oauthbearer",
            "-Dunittest_scram=mwrap_rdkafka_unittest_scram", "-Dunittest_ssl=mwrap_rdkafka_unittest_ssl",
            "-Dunittest_aborted_txns=mwrap_rdkafka_unittest_aborted_txns",
            "-Dunittest_admin=mwrap_rdkafka_unittest_admin",
            "-Dunittest_assignment=mwrap_rdkafka_unittest_assignment",
            "-Dunittest_assignors=mwrap_rdkafka_unittest_assignors",
            "-Dunittest_broker=mwrap_rdkafka_unittest_broker", "-Dunittest_cgrp=mwrap_rdkafka_unittest_cgrp",
            "-Dunittest_conf=mwrap_rdkafka_unittest_conf", "-Dunittest_feature=mwrap_rdkafka_unittest_feature",
            "-Dunittest_fetcher_share_filter_forward=mwrap_rdkafka_unittest_fetcher_share_filter_forward",
            "-Dunittest_fnv1a=mwrap_rdkafka_unittest_fnv1a", "-Dunittest_map=mwrap_rdkafka_unittest_map",
            "-Dunittest_member_metadata_serdes=mwrap_rdkafka_unittest_member_metadata_serdes",
            "-Dunittest_mock_cluster=mwrap_rdkafka_unittest_mock_cluster",
            "-Dunittest_msg=mwrap_rdkafka_unittest_msg", "-Dunittest_murmur2=mwrap_rdkafka_unittest_murmur2",
            "-Dunittest_rdbuf=mwrap_rdkafka_unittest_rdbuf", "-Dunittest_rd_crc32c=mwrap_rdkafka_unittest_rd_crc32c",
            "-Dunittest_rdhdrhistogram=mwrap_rdkafka_unittest_rdhdrhistogram",
            "-Dunittest_rdvarint=mwrap_rdkafka_unittest_rdvarint",
            "-Dunittest_request=mwrap_rdkafka_unittest_request",
            "-Dunittest_share_acknowledge=mwrap_rdkafka_unittest_share_acknowledge",
            "-Dunittest_string=mwrap_rdkafka_unittest_string",
            "-Dunit_test_telemetry=mwrap_rdkafka_unit_test_telemetry",
            "-Dunittest_telemetry=mwrap_rdkafka_unittest_telemetry",
            "-Dunittest_telemetry_decode=mwrap_rdkafka_unittest_telemetry_decode",
            "-Dunit_test_telemetry_gauge=mwrap_rdkafka_unit_test_telemetry_gauge",
            "-Dunit_test_telemetry_match_requested_metrics_no_duplicates=mwrap_rdkafka_unit_test_telemetry_match_requested_metrics_no_duplicates",
            "-Dunit_test_telemetry_set_acknowledgements_send_total=mwrap_rdkafka_unit_test_telemetry_set_acknowledgements_send_total",
            "-Dunit_test_telemetry_set_commit_latency=mwrap_rdkafka_unit_test_telemetry_set_commit_latency",
            "-Dunit_test_telemetry_set_connects=mwrap_rdkafka_unit_test_telemetry_set_connects",
            "-Dunit_test_telemetry_set_connects2=mwrap_rdkafka_unit_test_telemetry_set_connects2",
            "-Dunit_test_telemetry_set_coordinator_assigned_partitions=mwrap_rdkafka_unit_test_telemetry_set_coordinator_assigned_partitions",
            "-Dunit_test_telemetry_set_fetch_latency=mwrap_rdkafka_unit_test_telemetry_set_fetch_latency",
            "-Dunit_test_telemetry_set_heartbeat_total=mwrap_rdkafka_unit_test_telemetry_set_heartbeat_total",
            "-Dunit_test_telemetry_set_poll_idle_ratio=mwrap_rdkafka_unit_test_telemetry_set_poll_idle_ratio",
            "-Dunit_test_telemetry_set_produce_latency=mwrap_rdkafka_unit_test_telemetry_set_produce_latency",
            "-Dunit_test_telemetry_set_queue_time=mwrap_rdkafka_unit_test_telemetry_set_queue_time",
            "-Dunit_test_telemetry_set_rebalance_latency=mwrap_rdkafka_unit_test_telemetry_set_rebalance_latency",
            "-Dunit_test_telemetry_set_rtt=mwrap_rdkafka_unit_test_telemetry_set_rtt",
            "-Dunit_test_telemetry_set_share_fetch_latency=mwrap_rdkafka_unit_test_telemetry_set_share_fetch_latency",
            "-Dunit_test_telemetry_set_share_fetch_size=mwrap_rdkafka_unit_test_telemetry_set_share_fetch_size",
            "-Dunit_test_telemetry_set_share_fetch_total=mwrap_rdkafka_unit_test_telemetry_set_share_fetch_total",
            "-Dunit_test_telemetry_set_share_poll_idle_ratio=mwrap_rdkafka_unit_test_telemetry_set_share_poll_idle_ratio",
            "-Dunit_test_telemetry_set_throttle_time=mwrap_rdkafka_unit_test_telemetry_set_throttle_time",
            "-Dunit_test_telemetry_set_time_between_poll=mwrap_rdkafka_unit_test_telemetry_set_time_between_poll",
            "-Dunit_test_telemetry_sum=mwrap_rdkafka_unit_test_telemetry_sum",
            "-Dut_destroy_metadata=mwrap_rdkafka_ut_destroy_metadata",
            "-Dut_init_member=mwrap_rdkafka_ut_init_member",
            "-Dut_init_member_with_rack=mwrap_rdkafka_ut_init_member_with_rack",
            "-Dut_init_member_with_rackv=mwrap_rdkafka_ut_init_member_with_rackv",
            "-Dut_populate_internal_broker_metadata=mwrap_rdkafka_ut_populate_internal_broker_metadata",
            "-Dut_populate_internal_topic_metadata=mwrap_rdkafka_ut_populate_internal_topic_metadata",
            "-Dut_print_toppar_list=mwrap_rdkafka_ut_print_toppar_list",
            "-Dut_rd_kafka_msg_new=mwrap_rdkafka_ut_rd_kafka_msg_new",
            "-Dut_rd_kafka_msgq_purge=mwrap_rdkafka_ut_rd_kafka_msgq_purge",
            "-Dut_set_owned=mwrap_rdkafka_ut_set_owned", "-DverifyAssignment0=mwrap_rdkafka_verifyAssignment0",
            "-DverifyMultipleAssignment0=mwrap_rdkafka_verifyMultipleAssignment0",
            "-DverifyNumPartitionsWithRackMismatch0=mwrap_rdkafka_verifyNumPartitionsWithRackMismatch0",
            "-DverifyValidityAndBalance0=mwrap_rdkafka_verifyValidityAndBalance0",
        },
        features = {
            ["openssl"] = {
                sources = {
                    "*/src/rdkafka_ssl.c",
                    "*/src/rdkafka_sasl_scram.c",
                    "*/src/rdkafka_sasl_oauthbearer.c",
                },
                defines = { "MWRAP_RDKAFKA_SSL=1" },
                deps = { ["compat.openssl"] = "~3.5.9" },
            },
        },
        targets = { rdkafka = { kind = "lib" } },
        deps    = {
            ["compat.zlib"] = "^1.3.2", ["compat.zstd"] = "^1.5.7", ["compat.lz4"] = "^1.10.0",
            ["compat.xxhash"] = "^0.8.3", ["compat.cjson"] = "^1.7.19",
        },
        -- Without the C library's <threads.h>, upstream's tinycthread defines C11's names: renamed.
        macosx = {
            cflags = {
                "-Dcall_once=mwrap_rdkafka_call_once", "-Dcnd_broadcast=mwrap_rdkafka_cnd_broadcast",
                "-Dcnd_destroy=mwrap_rdkafka_cnd_destroy", "-Dcnd_init=mwrap_rdkafka_cnd_init",
                "-Dcnd_signal=mwrap_rdkafka_cnd_signal", "-Dcnd_timedwait=mwrap_rdkafka_cnd_timedwait",
                "-Dcnd_wait=mwrap_rdkafka_cnd_wait", "-Dmtx_destroy=mwrap_rdkafka_mtx_destroy",
                "-Dmtx_init=mwrap_rdkafka_mtx_init", "-Dmtx_lock=mwrap_rdkafka_mtx_lock",
                "-Dmtx_timedlock=mwrap_rdkafka_mtx_timedlock", "-Dmtx_trylock=mwrap_rdkafka_mtx_trylock",
                "-Dmtx_unlock=mwrap_rdkafka_mtx_unlock", "-Dthrd_create=mwrap_rdkafka_thrd_create",
                "-Dthrd_current=mwrap_rdkafka_thrd_current", "-Dthrd_detach=mwrap_rdkafka_thrd_detach",
                "-Dthrd_equal=mwrap_rdkafka_thrd_equal", "-Dthrd_exit=mwrap_rdkafka_thrd_exit",
                "-Dthrd_join=mwrap_rdkafka_thrd_join", "-Dthrd_sleep=mwrap_rdkafka_thrd_sleep",
                "-Dthrd_yield=mwrap_rdkafka_thrd_yield", "-Dtss_create=mwrap_rdkafka_tss_create",
                "-Dtss_delete=mwrap_rdkafka_tss_delete", "-Dtss_set=mwrap_rdkafka_tss_set",
            },
        },
        linux = {
            cflags  = { "-pthread" },
            ldflags = { "-pthread", "-lm", "-ldl", "-lrt" },
        },
        windows = {
            sources = { "*/src/rdkafka_sasl_win32.c" },
            -- Without config.h: what upstream's CMake passes on Windows (WITHOUT_WIN32_CONFIG). WITH_SSL and the SASL
            -- methods follow the openssl feature's MWRAP_RDKAFKA_SSL (0 in an #if when undefined).
            cflags = {
                "-DWITHOUT_WIN32_CONFIG", "-D_CRT_SECURE_NO_WARNINGS", "-DENABLE_DEVEL=0", "-DWITH_CURL=0",
                -- and its definitions for Windows: rdkafka_sasl_win32.c calls SSPI with wide strings.
                "-DUNICODE", "-DWINVER=0x0603", "-D_WIN32_WINNT=0x0603",
                "-DWITH_OAUTHBEARER_OIDC=0",
                "-DWITH_ZLIB=1", "-DWITH_ZSTD=1", "-DWITH_LZ4_EXT=1", "-DWITH_SNAPPY=1", "-DWITH_PLUGINS=1",
                "-DWITH_HDRHISTOGRAM=1", "-DWITH_SSL=MWRAP_RDKAFKA_SSL", "-DWITH_SASL_SCRAM=MWRAP_RDKAFKA_SSL",
                "-DWITH_SASL_OAUTHBEARER=MWRAP_RDKAFKA_SSL",
                -- tinycthread, as on macOS.
                "-Dcall_once=mwrap_rdkafka_call_once", "-Dcnd_broadcast=mwrap_rdkafka_cnd_broadcast",
                "-Dcnd_destroy=mwrap_rdkafka_cnd_destroy", "-Dcnd_init=mwrap_rdkafka_cnd_init",
                "-Dcnd_signal=mwrap_rdkafka_cnd_signal", "-Dcnd_timedwait=mwrap_rdkafka_cnd_timedwait",
                "-Dcnd_wait=mwrap_rdkafka_cnd_wait", "-Dmtx_destroy=mwrap_rdkafka_mtx_destroy",
                "-Dmtx_init=mwrap_rdkafka_mtx_init", "-Dmtx_lock=mwrap_rdkafka_mtx_lock",
                "-Dmtx_timedlock=mwrap_rdkafka_mtx_timedlock", "-Dmtx_trylock=mwrap_rdkafka_mtx_trylock",
                "-Dmtx_unlock=mwrap_rdkafka_mtx_unlock", "-Dthrd_create=mwrap_rdkafka_thrd_create",
                "-Dthrd_current=mwrap_rdkafka_thrd_current", "-Dthrd_detach=mwrap_rdkafka_thrd_detach",
                "-Dthrd_equal=mwrap_rdkafka_thrd_equal", "-Dthrd_exit=mwrap_rdkafka_thrd_exit",
                "-Dthrd_join=mwrap_rdkafka_thrd_join", "-Dthrd_sleep=mwrap_rdkafka_thrd_sleep",
                "-Dthrd_yield=mwrap_rdkafka_thrd_yield", "-Dtss_create=mwrap_rdkafka_tss_create",
                "-Dtss_delete=mwrap_rdkafka_tss_delete", "-Dtss_set=mwrap_rdkafka_tss_set",
            },
            -- By name: cl.exe's link.exe does not read `-l`.
            runtime = { libraries = { "ws2_32", "secur32", "crypt32" } },
        },
        target_cfg = {
            ['cfg(compiler = "msvc")'] = { cflags = { "/std:c17" } },
        },
    },
}
