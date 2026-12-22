#include <nghttp3/nghttp3.h>

#include <array>
#include <cstdint>
#include <cstdio>
#include <cstring>
#include <string>
#include <vector>

namespace {

struct CapturedHeader {
    std::string name;
    std::string value;
};

int on_recv_header(nghttp3_conn*, int64_t, int32_t, nghttp3_rcbuf* name,
                   nghttp3_rcbuf* value, uint8_t, void* user_data, void*) {
    auto* out = static_cast<std::vector<CapturedHeader>*>(user_data);
    nghttp3_vec nv = nghttp3_rcbuf_get_buf(name);
    nghttp3_vec vv = nghttp3_rcbuf_get_buf(value);
    out->push_back({
        std::string(reinterpret_cast<const char*>(nv.base), nv.len),
        std::string(reinterpret_cast<const char*>(vv.base), vv.len),
    });
    return 0;
}

bool pump_conn(nghttp3_conn* src, nghttp3_conn* dst) {
    for (int iter = 0; iter < 32; ++iter) {
        std::array<nghttp3_vec, 8> vecs{};
        int64_t stream_id = -1;
        int fin = 0;
        nghttp3_ssize vcnt = nghttp3_conn_writev_stream(src, &stream_id, &fin, vecs.data(), vecs.size());
        if (vcnt < 0) return false;
        if (stream_id < 0) break;

        size_t total = 0;
        for (nghttp3_ssize i = 0; i < vcnt; ++i) {
            if (vecs[i].len > 0) {
                nghttp3_ssize n = nghttp3_conn_read_stream(dst, stream_id, vecs[i].base, vecs[i].len,
                                                           (fin && i + 1 == vcnt) ? 1 : 0);
                if (n < 0) return false;
                total += vecs[i].len;
            }
        }
        if (vcnt == 0 && fin) {
            nghttp3_ssize n = nghttp3_conn_read_stream(dst, stream_id, nullptr, 0, 1);
            if (n < 0) return false;
        }
        if (nghttp3_conn_add_write_offset(src, stream_id, total) != 0) return false;
        if (nghttp3_conn_add_ack_offset(src, stream_id, total) != 0) return false;
    }
    return true;
}

}  // namespace

int main() {
    const nghttp3_info* info = nghttp3_version(0);
    if (!info || info->version_num != NGHTTP3_VERSION_NUM ||
        std::strcmp(info->version_str, NGHTTP3_VERSION) != 0) {
        std::fprintf(stderr, "version mismatch\n");
        return 1;
    }

    nghttp3_settings csettings{}, ssettings{};
    nghttp3_settings_default(&csettings);
    nghttp3_settings_default(&ssettings);

    nghttp3_callbacks ccb{}, scb{};
    std::vector<CapturedHeader> server_headers;
    scb.recv_header = on_recv_header;

    nghttp3_conn* client = nullptr;
    nghttp3_conn* server = nullptr;
    if (nghttp3_conn_client_new(&client, &ccb, &csettings, nghttp3_mem_default(), nullptr) != 0 ||
        nghttp3_conn_server_new(&server, &scb, &ssettings, nghttp3_mem_default(), &server_headers) != 0) {
        std::fprintf(stderr, "conn creation failed\n");
        return 2;
    }

    if (nghttp3_conn_bind_control_stream(client, 2) != 0 ||
        nghttp3_conn_bind_qpack_streams(client, 6, 10) != 0 ||
        nghttp3_conn_bind_control_stream(server, 3) != 0 ||
        nghttp3_conn_bind_qpack_streams(server, 7, 11) != 0) {
        nghttp3_conn_del(client);
        nghttp3_conn_del(server);
        return 3;
    }

    auto make_nv = [](const char* k, const char* v) {
        nghttp3_nv nv{};
        nv.name = reinterpret_cast<uint8_t*>(const_cast<char*>(k));
        nv.namelen = std::strlen(k);
        nv.value = reinterpret_cast<uint8_t*>(const_cast<char*>(v));
        nv.valuelen = std::strlen(v);
        nv.flags = NGHTTP3_NV_FLAG_NONE;
        return nv;
    };

    nghttp3_nv req[] = {
        make_nv(":method", "GET"),
        make_nv(":scheme", "https"),
        make_nv(":authority", "example.com"),
        make_nv(":path", "/hello-h3"),
    };

    bool ok = (nghttp3_conn_submit_request(client, 0, req, 4, nullptr, nullptr) == 0) &&
              pump_conn(client, server) &&
              pump_conn(server, client);

    if (ok) {
        bool saw_method = false, saw_path = false;
        for (const auto& h : server_headers) {
            if (h.name == ":method" && h.value == "GET") saw_method = true;
            if (h.name == ":path" && h.value == "/hello-h3") saw_path = true;
        }
        ok = saw_method && saw_path;
    }

    nghttp3_conn_del(client);
    nghttp3_conn_del(server);
    return ok ? 0 : 4;
}
