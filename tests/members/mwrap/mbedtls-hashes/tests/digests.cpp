// The installed Mbed TLS wrapper: the published digests of "abc" for every
// hash, streaming equal to one call, and HMAC-SHA-256 from RFC 4231.
import std;
import mcpplibs.mwrap.mbedtls;

namespace {
std::string hex(const unsigned char* bytes, std::size_t n) {
    std::string out;
    for (std::size_t i = 0; i < n; ++i) out += std::format("{:02x}", bytes[i]);
    return out;
}
bool sha256_of(std::string_view text, std::string_view want) {
    unsigned char out[32] = {};
    return mbedtls_sha256(reinterpret_cast<const unsigned char*>(text.data()), text.size(), out, 0) == 0
        && hex(out, 32) == want;
}
}  // namespace

int main() {
    if (!sha256_of("abc", "ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad")) return 1;
    unsigned char out[64] = {};
    if (mbedtls_sha512(reinterpret_cast<const unsigned char*>("abc"), 3, out, 0) != 0
        || hex(out, 64) != "ddaf35a193617abacc417349ae20413112e6fa4e89a97ea20a9eeee64b55d39a"
                          "2192992a274fc1a836ba3c23a3feebbd454d4423643ce80e2a9ac94fa54ca49f")
        return 2;
    if (mbedtls_sha1(reinterpret_cast<const unsigned char*>("abc"), 3, out) != 0
        || hex(out, 20) != "a9993e364706816aba3e25717850c26c9cd0d89d") return 3;
    if (mbedtls_md5(reinterpret_cast<const unsigned char*>("abc"), 3, out) != 0
        || hex(out, 16) != "900150983cd24fb0d6963f7d28e17f72") return 4;
    if (mbedtls_sha3(MBEDTLS_SHA3_256, reinterpret_cast<const std::uint8_t*>("abc"), 3, out, 32) != 0
        || hex(out, 32) != "3a985da74fe225b2045c172d6bd390bd855f086e3e9d525b46bfe24511431532") return 5;

    // streaming in uneven pieces equals one call
    std::string text;
    for (int i = 0; i < 400; ++i) text += std::format("{},", i * 31);
    mbedtls_sha256_context ctx;
    mbedtls_sha256_init(&ctx);
    bool ok = mbedtls_sha256_starts(&ctx, 0) == 0;
    for (std::size_t at = 0; ok && at < text.size(); at += 37)
        ok = mbedtls_sha256_update(&ctx, reinterpret_cast<const unsigned char*>(text.data() + at),
                                   std::min<std::size_t>(37, text.size() - at)) == 0;
    unsigned char streamed[32] = {}, direct[32] = {};
    ok = ok && mbedtls_sha256_finish(&ctx, streamed) == 0;
    mbedtls_sha256_free(&ctx);
    ok = ok && mbedtls_sha256(reinterpret_cast<const unsigned char*>(text.data()), text.size(), direct, 0) == 0
         && std::equal(streamed, streamed + 32, direct);
    if (!ok) return 6;

    // HMAC-SHA-256, RFC 4231 test case 2
    const unsigned char key[] = "key";
    constexpr std::string_view msg = "The quick brown fox jumps over the lazy dog";
    unsigned char mac[32] = {};
    if (mbedtls_md_hmac(mbedtls_md_info_from_type(MBEDTLS_MD_SHA256), key, 3,
                        reinterpret_cast<const unsigned char*>(msg.data()), msg.size(), mac) != 0
        || hex(mac, 32) != "f7bc83f430538424b13298e6aa6fb143ef4d59a14946175997479dbc2d1a3cd8")
        return 7;
    std::println("Mbed TLS SHA-256 via mcpplibs.mwrap.mbedtls");
    return 0;
}
