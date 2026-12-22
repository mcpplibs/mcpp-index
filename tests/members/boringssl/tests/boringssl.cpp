#if defined(_WIN32)
#  ifndef NOMINMAX
#    define NOMINMAX
#  endif
#  ifndef WIN32_LEAN_AND_MEAN
#    define WIN32_LEAN_AND_MEAN
#  endif
#endif

#include <openssl/aead.h>
#include <openssl/bio.h>
#include <openssl/bytestring.h>
#include <openssl/curve25519.h>
#include <openssl/digest.h>
#include <openssl/ec.h>
#include <openssl/ec_key.h>
#include <openssl/err.h>
#include <openssl/evp.h>
#include <openssl/hkdf.h>
#include <openssl/mlkem.h>
#include <openssl/nid.h>
#include <openssl/rand.h>
#include <openssl/ssl.h>
#include <openssl/x509.h>

#include <array>
#include <cstdint>
#include <cstdio>
#include <cstring>
#include <deque>
#include <string>
#include <vector>

namespace {

bool make_self_signed_cert(EVP_PKEY** out_pkey, X509** out_x509) {
    EC_KEY* ec = EC_KEY_new_by_curve_name(NID_X9_62_prime256v1);
    if (!ec || !EC_KEY_generate_key(ec)) return false;

    EVP_PKEY* pkey = EVP_PKEY_new();
    if (!pkey || !EVP_PKEY_assign_EC_KEY(pkey, ec)) {
        EC_KEY_free(ec);
        EVP_PKEY_free(pkey);
        return false;
    }

    X509* x509 = X509_new();
    if (!x509) {
        EVP_PKEY_free(pkey);
        return false;
    }
    X509_set_version(x509, 2);
    ASN1_INTEGER_set(X509_get_serialNumber(x509), 1);
    X509_gmtime_adj(X509_get_notBefore(x509), -60);
    X509_gmtime_adj(X509_get_notAfter(x509), 3600);
    X509_set_pubkey(x509, pkey);
    X509_NAME* name = X509_get_subject_name(x509);
    X509_NAME_add_entry_by_txt(name, "CN", MBSTRING_ASC,
                               reinterpret_cast<const unsigned char*>("localhost"),
                               -1, -1, 0);
    X509_set_issuer_name(x509, name);
    if (!X509_sign(x509, pkey, EVP_sha256())) {
        X509_free(x509);
        EVP_PKEY_free(pkey);
        return false;
    }
    *out_pkey = pkey;
    *out_x509 = x509;
    return true;
}

int alpn_select_h2(SSL*, const uint8_t** out, uint8_t* outlen,
                   const uint8_t* in, unsigned inlen, void*) {
    static const uint8_t server_protos[] = {2, 'h', '2'};
    unsigned char* selected = nullptr;
    unsigned char selected_len = 0;
    if (SSL_select_next_proto(&selected, &selected_len, server_protos,
                              sizeof(server_protos), in, inlen) != OPENSSL_NPN_NEGOTIATED) {
        return SSL_TLSEXT_ERR_NOACK;
    }
    *out = selected;
    *outlen = selected_len;
    return SSL_TLSEXT_ERR_OK;
}

bool pump_bio(SSL* from, SSL* to) {
    uint8_t buf[4096];
    bool moved = false;
    while (BIO_ctrl_pending(SSL_get_wbio(from)) > 0) {
        int n = BIO_read(SSL_get_wbio(from), buf, sizeof(buf));
        if (n <= 0) break;
        if (BIO_write(SSL_get_rbio(to), buf, n) != n) return false;
        moved = true;
    }
    return moved;
}

bool test_tls13_utls_alps_loopback(EVP_PKEY* pkey, X509* cert) {
    SSL_CTX* sctx = SSL_CTX_new(TLS_server_method());
    SSL_CTX* cctx = SSL_CTX_new(TLS_client_method());
    if (!sctx || !cctx) return false;

    SSL_CTX_set_min_proto_version(sctx, TLS1_3_VERSION);
    SSL_CTX_set_max_proto_version(sctx, TLS1_3_VERSION);
    SSL_CTX_set_min_proto_version(cctx, TLS1_3_VERSION);
    SSL_CTX_set_max_proto_version(cctx, TLS1_3_VERSION);

    SSL_CTX_set_grease_enabled(cctx, 1);
    SSL_CTX_set_permute_extensions(cctx, 1);

    if (!SSL_CTX_use_certificate(sctx, cert) ||
        !SSL_CTX_use_PrivateKey(sctx, pkey) ||
        !SSL_CTX_check_private_key(sctx)) {
        SSL_CTX_free(sctx);
        SSL_CTX_free(cctx);
        return false;
    }

    SSL_CTX_set_alpn_select_cb(sctx, alpn_select_h2, nullptr);
    const uint8_t alpn_h2[] = {2, 'h', '2'};
    if (SSL_CTX_set_alpn_protos(cctx, alpn_h2, sizeof(alpn_h2)) != 0) {
        SSL_CTX_free(sctx);
        SSL_CTX_free(cctx);
        return false;
    }

    SSL* server = SSL_new(sctx);
    SSL* client = SSL_new(cctx);
    SSL_set_bio(server, BIO_new(BIO_s_mem()), BIO_new(BIO_s_mem()));
    SSL_set_bio(client, BIO_new(BIO_s_mem()), BIO_new(BIO_s_mem()));
    SSL_set_accept_state(server);
    SSL_set_connect_state(client);
    SSL_set_enable_ech_grease(client, 1);
    SSL_set_tlsext_host_name(client, "localhost");

    const uint8_t proto[] = {'h', '2'};
    const uint8_t client_alps[] = {'c', 'l', 'i', 'e', 'n', 't'};
    const uint8_t server_alps[] = {'s', 'e', 'r', 'v', 'e', 'r'};
    if (!SSL_add_application_settings(client, proto, sizeof(proto),
                                      client_alps, sizeof(client_alps)) ||
        !SSL_add_application_settings(server, proto, sizeof(proto),
                                      server_alps, sizeof(server_alps))) {
        SSL_free(client);
        SSL_free(server);
        SSL_CTX_free(cctx);
        SSL_CTX_free(sctx);
        return false;
    }

    bool c_done = false, s_done = false;
    for (int i = 0; i < 32 && (!c_done || !s_done); ++i) {
        if (!c_done) {
            int r = SSL_do_handshake(client);
            if (r == 1) c_done = true;
            else if (SSL_get_error(client, r) != SSL_ERROR_WANT_READ) break;
        }
        pump_bio(client, server);
        if (!s_done) {
            int r = SSL_do_handshake(server);
            if (r == 1) s_done = true;
            else if (SSL_get_error(server, r) != SSL_ERROR_WANT_READ) break;
        }
        pump_bio(server, client);
    }

    bool ok = c_done && s_done;
    if (ok) {
        const uint8_t* alpn_out = nullptr;
        unsigned alpn_len = 0;
        SSL_get0_alpn_selected(client, &alpn_out, &alpn_len);
        ok = (alpn_len == 2 && std::memcmp(alpn_out, "h2", 2) == 0);
    }
    if (ok) {
        const uint8_t* peer_alps = nullptr;
        size_t peer_alps_len = 0;
        SSL_get0_peer_application_settings(client, &peer_alps, &peer_alps_len);
        ok = (peer_alps_len == sizeof(server_alps) &&
              std::memcmp(peer_alps, server_alps, sizeof(server_alps)) == 0);
    }
    if (ok) {
        const char msg[] = "hello boringssl tls 1.3";
        char recv_buf[64] = {};
        int wn = SSL_write(client, msg, static_cast<int>(sizeof(msg) - 1));
        pump_bio(client, server);
        int rn = SSL_read(server, recv_buf, sizeof(recv_buf));
        ok = (wn == static_cast<int>(sizeof(msg) - 1) && rn == wn &&
              std::memcmp(recv_buf, msg, static_cast<size_t>(rn)) == 0);
    }

    SSL_free(client);
    SSL_free(server);
    SSL_CTX_free(cctx);
    SSL_CTX_free(sctx);
    return ok;
}

struct QuicPeer {
    struct Chunk {
        ssl_encryption_level_t level;
        std::vector<uint8_t> data;
    };
    std::deque<Chunk> outbound;
    bool has_hs_read = false;
    bool has_hs_write = false;
    bool has_app_read = false;
    bool has_app_write = false;
};

int g_quic_ex_idx = -1;

int quic_set_read_secret(SSL* ssl, ssl_encryption_level_t level,
                         const SSL_CIPHER*, const uint8_t* secret, size_t len) {
    auto* p = static_cast<QuicPeer*>(SSL_get_ex_data(ssl, g_quic_ex_idx));
    if (!p || !secret || len == 0) return 0;
    if (level == ssl_encryption_handshake) p->has_hs_read = true;
    if (level == ssl_encryption_application) p->has_app_read = true;
    return 1;
}

int quic_set_write_secret(SSL* ssl, ssl_encryption_level_t level,
                          const SSL_CIPHER*, const uint8_t* secret, size_t len) {
    auto* p = static_cast<QuicPeer*>(SSL_get_ex_data(ssl, g_quic_ex_idx));
    if (!p || !secret || len == 0) return 0;
    if (level == ssl_encryption_handshake) p->has_hs_write = true;
    if (level == ssl_encryption_application) p->has_app_write = true;
    return 1;
}

int quic_add_handshake_data(SSL* ssl, ssl_encryption_level_t level,
                            const uint8_t* data, size_t len) {
    auto* p = static_cast<QuicPeer*>(SSL_get_ex_data(ssl, g_quic_ex_idx));
    if (!p) return 0;
    p->outbound.push_back({level, std::vector<uint8_t>(data, data + len)});
    return 1;
}

int quic_flush_flight(SSL*) { return 1; }
int quic_send_alert(SSL*, ssl_encryption_level_t, uint8_t) { return 1; }

bool test_quic_tls_handshake(EVP_PKEY* pkey, X509* cert) {
    static const SSL_QUIC_METHOD quic_method = {
        quic_set_read_secret,
        quic_set_write_secret,
        quic_add_handshake_data,
        quic_flush_flight,
        quic_send_alert,
    };

    SSL_CTX* sctx = SSL_CTX_new(TLS_server_method());
    SSL_CTX* cctx = SSL_CTX_new(TLS_client_method());
    if (!sctx || !cctx) return false;
    SSL_CTX_set_min_proto_version(sctx, TLS1_3_VERSION);
    SSL_CTX_set_max_proto_version(sctx, TLS1_3_VERSION);
    SSL_CTX_set_min_proto_version(cctx, TLS1_3_VERSION);
    SSL_CTX_set_max_proto_version(cctx, TLS1_3_VERSION);
    SSL_CTX_use_certificate(sctx, cert);
    SSL_CTX_use_PrivateKey(sctx, pkey);
    SSL_CTX_set_alpn_select_cb(sctx, alpn_select_h2, nullptr);
    const uint8_t alpn_h2[] = {2, 'h', '2'};
    SSL_CTX_set_alpn_protos(cctx, alpn_h2, sizeof(alpn_h2));
    SSL_CTX_set_quic_method(sctx, &quic_method);
    SSL_CTX_set_quic_method(cctx, &quic_method);

    g_quic_ex_idx = SSL_get_ex_new_index(0, nullptr, nullptr, nullptr, nullptr);
    SSL* server = SSL_new(sctx);
    SSL* client = SSL_new(cctx);
    QuicPeer s_peer, c_peer;
    SSL_set_ex_data(server, g_quic_ex_idx, &s_peer);
    SSL_set_ex_data(client, g_quic_ex_idx, &c_peer);
    SSL_set_accept_state(server);
    SSL_set_connect_state(client);

    const uint8_t tp[] = {0x04, 0x01, 0x00};
    SSL_set_quic_transport_params(client, tp, sizeof(tp));
    SSL_set_quic_transport_params(server, tp, sizeof(tp));

    bool c_done = false, s_done = false;
    for (int i = 0; i < 32 && (!c_done || !s_done); ++i) {
        if (!c_done) {
            int r = SSL_do_handshake(client);
            if (r == 1) c_done = true;
            else if (SSL_get_error(client, r) != SSL_ERROR_WANT_READ) {
                char errbuf[256];
                ERR_error_string_n(ERR_get_error(), errbuf, sizeof(errbuf));
                std::fprintf(stderr, "quic client err=%d (%s)\n", SSL_get_error(client, r), errbuf);
                break;
            }
        }
        while (!c_peer.outbound.empty() &&
               c_peer.outbound.front().level == SSL_quic_read_level(server)) {
            auto ch = std::move(c_peer.outbound.front());
            c_peer.outbound.pop_front();
            if (!SSL_provide_quic_data(server, ch.level, ch.data.data(), ch.data.size())) break;
        }
        if (!s_done) {
            int r = SSL_do_handshake(server);
            if (r == 1) s_done = true;
            else if (SSL_get_error(server, r) != SSL_ERROR_WANT_READ) {
                char errbuf[256];
                ERR_error_string_n(ERR_get_error(), errbuf, sizeof(errbuf));
                std::fprintf(stderr, "quic server err=%d (%s)\n", SSL_get_error(server, r), errbuf);
                break;
            }
        }
        while (!s_peer.outbound.empty() &&
               s_peer.outbound.front().level == SSL_quic_read_level(client)) {
            auto ch = std::move(s_peer.outbound.front());
            s_peer.outbound.pop_front();
            if (!SSL_provide_quic_data(client, ch.level, ch.data.data(), ch.data.size())) break;
        }
    }

    uint8_t exported_c[32] = {}, exported_s[32] = {};
    int exp_c = SSL_export_keying_material(client, exported_c, sizeof(exported_c),
                                           "EXPORTER-test", 13, nullptr, 0, 0);
    int exp_s = SSL_export_keying_material(server, exported_s, sizeof(exported_s),
                                           "EXPORTER-test", 13, nullptr, 0, 0);
    bool ok = c_done && s_done &&
              c_peer.has_hs_read && c_peer.has_hs_write &&
              c_peer.has_app_read && c_peer.has_app_write &&
              exp_c == 1 && exp_s == 1 &&
              std::memcmp(exported_c, exported_s, sizeof(exported_c)) == 0;
    if (!ok) {
        std::fprintf(stderr, "quic flags: c=%d s=%d hsr=%d hsw=%d ar=%d aw=%d ec=%d es=%d\n",
                     c_done, s_done, c_peer.has_hs_read, c_peer.has_hs_write,
                     c_peer.has_app_read, c_peer.has_app_write, exp_c, exp_s);
    }

    SSL_free(client);
    SSL_free(server);
    SSL_CTX_free(cctx);
    SSL_CTX_free(sctx);
    return ok;
}

bool test_crypto_primitives() {
    // 1. XChaCha20-Poly1305 AEAD
    uint8_t key[32], nonce[24];
    if (!RAND_bytes(key, sizeof(key)) || !RAND_bytes(nonce, sizeof(nonce))) return false;
    EVP_AEAD_CTX aead_ctx;
    if (!EVP_AEAD_CTX_init(&aead_ctx, EVP_aead_xchacha20_poly1305(), key, sizeof(key),
                           EVP_AEAD_DEFAULT_TAG_LENGTH, nullptr)) {
        return false;
    }
    const uint8_t pt[] = "boringssl-aead-payload";
    uint8_t ct[64] = {}, dec[64] = {};
    size_t ct_len = 0, dec_len = 0;
    bool aead_ok =
        EVP_AEAD_CTX_seal(&aead_ctx, ct, &ct_len, sizeof(ct), nonce, sizeof(nonce),
                          pt, sizeof(pt) - 1, nullptr, 0) == 1 &&
        EVP_AEAD_CTX_open(&aead_ctx, dec, &dec_len, sizeof(dec), nonce, sizeof(nonce),
                          ct, ct_len, nullptr, 0) == 1 &&
        dec_len == sizeof(pt) - 1 &&
        std::memcmp(dec, pt, dec_len) == 0;
    EVP_AEAD_CTX_cleanup(&aead_ctx);
    if (!aead_ok) return false;

    // 2. X25519 key agreement
    uint8_t pub_a[32], priv_a[32], pub_b[32], priv_b[32], sec_a[32], sec_b[32];
    X25519_keypair(pub_a, priv_a);
    X25519_keypair(pub_b, priv_b);
    if (!X25519(sec_a, priv_a, pub_b) || !X25519(sec_b, priv_b, pub_a) ||
        std::memcmp(sec_a, sec_b, 32) != 0) {
        return false;
    }

    // 3. Ed25519 sign/verify
    uint8_t ed_pub[32], ed_priv[64], sig[64];
    ED25519_keypair(ed_pub, ed_priv);
    if (!ED25519_sign(sig, pt, sizeof(pt) - 1, ed_priv) ||
        !ED25519_verify(pt, sizeof(pt) - 1, sig, ed_pub)) {
        return false;
    }

    // 4. ML-KEM-768 post-quantum KEM round-trip
    uint8_t encoded_pub[MLKEM768_PUBLIC_KEY_BYTES];
    MLKEM768_private_key mlkem_priv;
    MLKEM768_generate_key(encoded_pub, nullptr, &mlkem_priv);

    CBS cbs;
    CBS_init(&cbs, encoded_pub, sizeof(encoded_pub));
    MLKEM768_public_key mlkem_pub;
    if (!MLKEM768_parse_public_key(&mlkem_pub, &cbs)) return false;

    uint8_t kem_ct[MLKEM768_CIPHERTEXT_BYTES];
    uint8_t ss1[MLKEM_SHARED_SECRET_BYTES], ss2[MLKEM_SHARED_SECRET_BYTES];
    MLKEM768_encap(kem_ct, ss1, &mlkem_pub);
    if (!MLKEM768_decap(ss2, kem_ct, sizeof(kem_ct), &mlkem_priv) ||
        std::memcmp(ss1, ss2, sizeof(ss1)) != 0) {
        return false;
    }

    return true;
}

}  // namespace

int main() {
    EVP_PKEY* pkey = nullptr;
    X509* cert = nullptr;
    if (!make_self_signed_cert(&pkey, &cert)) {
        std::fprintf(stderr, "cert generation failed\n");
        return 1;
    }

    bool ok = true;
    if (!test_tls13_utls_alps_loopback(pkey, cert)) {
        std::fprintf(stderr, "tls13 utls/alps loopback failed\n");
        ok = false;
    }
    if (!test_quic_tls_handshake(pkey, cert)) {
        std::fprintf(stderr, "quic tls handshake failed\n");
        ok = false;
    }
    if (!test_crypto_primitives()) {
        std::fprintf(stderr, "crypto primitives failed\n");
        ok = false;
    }

    X509_free(cert);
    EVP_PKEY_free(pkey);
    return ok ? 0 : 1;
}
