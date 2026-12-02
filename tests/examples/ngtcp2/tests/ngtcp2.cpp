#include <ngtcp2/ngtcp2.h>

#include <array>
#include <cstdint>
#include <cstdio>
#include <cstring>

int main() {
    const ngtcp2_info* info = ngtcp2_version(0);
    if (!info || info->version_num != NGTCP2_VERSION_NUM ||
        std::strcmp(info->version_str, NGTCP2_VERSION) != 0) {
        std::fprintf(stderr, "version mismatch\n");
        return 1;
    }

    ngtcp2_transport_params tx{}, rx{};
    ngtcp2_transport_params_default(&tx);
    tx.initial_max_data = 1048576;
    tx.initial_max_stream_data_bidi_local = 262144;
    tx.initial_max_stream_data_bidi_remote = 262144;
    tx.initial_max_stream_data_uni = 131072;
    tx.initial_max_streams_bidi = 100;
    tx.initial_max_streams_uni = 100;
    tx.max_idle_timeout = 30 * NGTCP2_SECONDS;
    tx.active_connection_id_limit = 4;

    std::array<uint8_t, 512> buf{};
    ngtcp2_ssize enc = ngtcp2_transport_params_encode(buf.data(), buf.size(), &tx);
    if (enc <= 0) {
        std::fprintf(stderr, "transport_params_encode failed\n");
        return 2;
    }
    if (ngtcp2_transport_params_decode(&rx, buf.data(), static_cast<size_t>(enc)) != 0) {
        std::fprintf(stderr, "transport_params_decode failed\n");
        return 3;
    }
    if (rx.initial_max_data != tx.initial_max_data ||
        rx.initial_max_streams_bidi != tx.initial_max_streams_bidi ||
        rx.max_idle_timeout != tx.max_idle_timeout ||
        rx.active_connection_id_limit != tx.active_connection_id_limit) {
        std::fprintf(stderr, "transport params round-trip mismatch\n");
        return 4;
    }

    ngtcp2_cid dcid{}, scid{};
    const uint8_t dcid_bytes[8] = {1, 2, 3, 4, 5, 6, 7, 8};
    const uint8_t scid_bytes[8] = {9, 10, 11, 12, 13, 14, 15, 16};
    ngtcp2_cid_init(&dcid, dcid_bytes, sizeof(dcid_bytes));
    ngtcp2_cid_init(&scid, scid_bytes, sizeof(scid_bytes));

    const uint32_t supported_versions[] = {NGTCP2_PROTO_VER_V1, NGTCP2_PROTO_VER_V2};
    std::array<uint8_t, 128> vn_pkt{};
    ngtcp2_ssize vn_len = ngtcp2_pkt_write_version_negotiation(
        vn_pkt.data(), vn_pkt.size(), 0x42, dcid.data, dcid.datalen,
        scid.data, scid.datalen, supported_versions, 2);
    if (vn_len <= 0) {
        std::fprintf(stderr, "write_version_negotiation failed\n");
        return 5;
    }

    ngtcp2_version_cid vc{};
    int rv = ngtcp2_pkt_decode_version_cid(&vc, vn_pkt.data(), static_cast<size_t>(vn_len), 8);
    if (rv != 0 || vc.version != 0 || vc.dcidlen != 8 || vc.scidlen != 8 ||
        std::memcmp(vc.dcid, dcid.data, 8) != 0 ||
        std::memcmp(vc.scid, scid.data, 8) != 0) {
        std::fprintf(stderr, "decode_version_cid mismatch (rv=%d)\n", rv);
        return 6;
    }

    ngtcp2_settings settings{};
    ngtcp2_settings_default(&settings);
    if (settings.max_tx_udp_payload_size == 0 || !ngtcp2_strerror(NGTCP2_ERR_PROTO)) {
        return 7;
    }
    return 0;
}
