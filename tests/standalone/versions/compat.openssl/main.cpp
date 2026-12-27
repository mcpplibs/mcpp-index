// Consumer test for the mcpplibs/openssl release archive: what a user's program
// does with it. Known-answer tests for digest, MAC and AEAD, then a TLS 1.3
// handshake and a record round trip between a client and a server over memory
// BIOs with a certificate made at run time.
//
//   argv[1]  the expected OpenSSL version (compared with the header's and the library's)
#include <openssl/crypto.h>
#include <openssl/evp.h>
#include <openssl/hmac.h>
#include <openssl/pem.h>
#include <openssl/ssl.h>
#include <openssl/x509.h>

#include <cstdio>
#include <cstring>
#include <string>
#include <vector>

static std::string hex(const unsigned char* p, size_t n) {
    static const char* d = "0123456789abcdef";
    std::string s;
    for (size_t i = 0; i < n; ++i) { s += d[p[i] >> 4]; s += d[p[i] & 15]; }
    return s;
}

static int fail(const char* what) { std::printf("FAIL: %s\n", what); return 1; }

static int kat_sha256() {
    unsigned char md[32]; unsigned int n = 0;
    if (!EVP_Digest("abc", 3, md, &n, EVP_sha256(), nullptr)) return fail("sha256 call");
    return hex(md, n) == "ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad"
        ? 0 : fail("sha256 abc");
}

static int kat_hmac() {  // RFC 4231, test case 1
    unsigned char key[20]; std::memset(key, 0x0b, sizeof key);
    unsigned char md[32]; unsigned int n = 0;
    if (!HMAC(EVP_sha256(), key, sizeof key, reinterpret_cast<const unsigned char*>("Hi There"), 8, md, &n))
        return fail("hmac call");
    return hex(md, n) == "b0344c61d8db38535ca8afceaf0bf12b881dc200c9833da726e9376c2e32cff7"
        ? 0 : fail("hmac-sha256 rfc4231 case 1");
}

static int kat_gcm() {  // The GCM specification's test case 2: zero key, IV and plaintext
    unsigned char key[16] = {}, iv[12] = {}, pt[16] = {}, ct[16], tag[16];
    EVP_CIPHER_CTX* c = EVP_CIPHER_CTX_new();
    int l = 0, rc = 0;
    if (!EVP_EncryptInit_ex(c, EVP_aes_128_gcm(), nullptr, key, iv)
        || !EVP_EncryptUpdate(c, ct, &l, pt, sizeof pt)
        || !EVP_EncryptFinal_ex(c, ct + l, &l)
        || !EVP_CIPHER_CTX_ctrl(c, EVP_CTRL_AEAD_GET_TAG, 16, tag)) rc = fail("gcm call");
    EVP_CIPHER_CTX_free(c);
    if (rc) return rc;
    if (hex(ct, 16) != "0388dace60b6a392f328c2b971b2fe78") return fail("aes-128-gcm ciphertext");
    if (hex(tag, 16) != "ab6e47d42cec13bdf53a67b21257bddf") return fail("aes-128-gcm tag");
    return 0;
}

static X509* make_cert(EVP_PKEY* k) {
    X509* x = X509_new();
    ASN1_INTEGER_set(X509_get_serialNumber(x), 1);
    X509_gmtime_adj(X509_getm_notBefore(x), 0);
    X509_gmtime_adj(X509_getm_notAfter(x), 3600);
    X509_set_pubkey(x, k);
    X509_NAME* n = X509_NAME_new();
    X509_NAME_add_entry_by_txt(n, "CN", MBSTRING_ASC, reinterpret_cast<const unsigned char*>("mcpp"), -1, -1, 0);
    X509_set_subject_name(x, n); X509_set_issuer_name(x, n); X509_NAME_free(n);
    X509_sign(x, k, EVP_sha256());
    return x;
}

static int tls_loopback() {
    EVP_PKEY* k = EVP_PKEY_Q_keygen(nullptr, nullptr, "EC", "P-256");
    if (!k) return fail("keygen");
    X509* c = make_cert(k);
    SSL_CTX* sc = SSL_CTX_new(TLS_server_method());
    SSL_CTX* cc = SSL_CTX_new(TLS_client_method());
    SSL_CTX_set_min_proto_version(sc, TLS1_3_VERSION);
    SSL_CTX_set_min_proto_version(cc, TLS1_3_VERSION);
    if (SSL_CTX_use_certificate(sc, c) != 1 || SSL_CTX_use_PrivateKey(sc, k) != 1) return fail("server credentials");
    SSL* s = SSL_new(sc); SSL* cl = SSL_new(cc);
    BIO* a = BIO_new(BIO_s_mem()); BIO* b = BIO_new(BIO_s_mem());
    BIO_up_ref(a); BIO_up_ref(b);
    SSL_set_bio(cl, a, b); SSL_set_bio(s, b, a);   // client reads a, writes b; server the reverse
    SSL_set_connect_state(cl); SSL_set_accept_state(s);
    for (int i = 0; i < 20; ++i) {
        int r1 = SSL_do_handshake(cl), r2 = SSL_do_handshake(s);
        if (r1 == 1 && r2 == 1) break;
    }
    if (!SSL_is_init_finished(cl) || !SSL_is_init_finished(s)) return fail("handshake");
    const char m[] = "hello"; char buf[16] = {};
    if (SSL_write(cl, m, 5) != 5) return fail("ssl_write");
    if (SSL_read(s, buf, sizeof buf) != 5 || std::memcmp(buf, m, 5)) return fail("ssl_read");
    std::printf("negotiated %s / %s\n", SSL_get_version(cl), SSL_get_cipher_name(cl));
    if (std::strcmp(SSL_get_version(cl), "TLSv1.3")) return fail("not TLS 1.3");
    SSL_free(s); SSL_free(cl); SSL_CTX_free(sc); SSL_CTX_free(cc); X509_free(c); EVP_PKEY_free(k);
    return 0;
}

int main(int argc, char** argv) {
    std::printf("%s\n", OpenSSL_version(OPENSSL_VERSION));
    if (argc > 1) {
        // Both the headers and the library that was linked are the asked version.
        const std::string linked = std::string("OpenSSL ") + argv[1] + " ";
        if (std::strcmp(argv[1], OPENSSL_VERSION_STR) != 0
            || std::string(OpenSSL_version(OPENSSL_VERSION)).rfind(linked, 0) != 0) {
            std::printf("FAIL: expected %s, the header says %s\n", argv[1], OPENSSL_VERSION_STR);
            return 6;
        }
    }
    // The assembly is part of the build on x86_64 and aarch64 outside Windows.
    // Without it AES-GCM is tens of times slower and every known answer below
    // still passes, so ask the library what it detected.
#if !defined(_WIN32) && (defined(__x86_64__) || defined(__aarch64__))
    std::printf("%s\n", OpenSSL_version(OPENSSL_CPU_INFO));
    if (std::strstr(OpenSSL_version(OPENSSL_CPU_INFO), "N/A")) return fail("built without assembly");
#endif
    if (int r = kat_sha256()) return r;
    if (int r = kat_hmac()) return r;
    if (int r = kat_gcm()) return r;
    if (int r = tls_loopback()) return r;
    std::printf("ok\n");
    return 0;
}
