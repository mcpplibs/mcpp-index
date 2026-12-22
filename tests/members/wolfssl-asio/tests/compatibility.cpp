#include <wolfssl/options.h>
#include <wolfssl/openssl/ssl.h>
#include <wolfssl/openssl/bio.h>
#include <wolfssl/openssl/evp.h>

#include <cstdio>
#include <cstring>
#include <memory>

#if !defined(WOLFSSL_USE_OPTIONS_H) || !defined(WOLFSSL_ASIO) || \
    !defined(OPENSSL_ALL) || !defined(OPENSSL_EXTRA) || !defined(HAVE_OCSP) || \
    defined(NO_MD5) || defined(NO_DES3) || !defined(NO_DES3_TLS_SUITES)
#error "compat.wolfssl: inconsistent Asio configuration"
#endif

int main() {
    std::unique_ptr<SSL_CTX, decltype(&wolfSSL_CTX_free)> context(
        SSL_CTX_new(TLS_client_method()), wolfSSL_CTX_free);
    if (!context) return 1;
    SSL_CTX_set_options(context.get(), SSL_OP_ALL);
    std::unique_ptr<SSL, decltype(&wolfSSL_free)> ssl(
        SSL_new(context.get()), wolfSSL_free);
    if (!ssl) return 1;

    // Asio's SSL engine uses a BIO pair to exchange encrypted bytes with the
    // underlying transport. Exercise the real compatibility implementation.
    BIO* first = nullptr;
    BIO* second = nullptr;
    if (BIO_new_bio_pair(&first, 256, &second, 256) != 1) return 1;
    std::unique_ptr<BIO, decltype(&wolfSSL_BIO_free)> writer(first, wolfSSL_BIO_free);
    std::unique_ptr<BIO, decltype(&wolfSSL_BIO_free)> reader(second, wolfSSL_BIO_free);
    const char message[] = "asio BIO";
    char received[sizeof message] = {};
    if (BIO_write(writer.get(), message, sizeof message) != sizeof message ||
        BIO_read(reader.get(), received, sizeof received) != sizeof received ||
        std::memcmp(message, received, sizeof message) != 0) return 1;

    // The compatibility profile also builds the optional crypto sources.
    const unsigned char input[] = {'a', 'b', 'c'};
    unsigned char digest[EVP_MAX_MD_SIZE] = {};
    unsigned int size = 0;
    if (EVP_Digest(input, sizeof input, digest, &size, EVP_md5(), nullptr) != 1 || size != 16 ||
        EVP_des_ede3_cbc() == nullptr) return 1;

    std::puts("wolfssl Asio compatibility OK");
    return 0;
}
