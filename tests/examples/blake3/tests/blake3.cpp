#include <blake3.h>

#include <cstdint>
#include <cstdio>
#include <cstring>
#include <string>

namespace {

std::string to_hex(const uint8_t* bytes, size_t len) {
    static const char digits[] = "0123456789abcdef";
    std::string out;
    out.reserve(len * 2);
    for (size_t i = 0; i < len; ++i) {
        out.push_back(digits[bytes[i] >> 4]);
        out.push_back(digits[bytes[i] & 0x0F]);
    }
    return out;
}

}  // namespace

int main() {
    if (std::strcmp(blake3_version(), "1.8.9") != 0) {
        std::fprintf(stderr, "unexpected version: %s\n", blake3_version());
        return 1;
    }

    // 1. Official empty-input vector
    blake3_hasher hasher;
    blake3_hasher_init(&hasher);
    uint8_t out[BLAKE3_OUT_LEN];
    blake3_hasher_finalize(&hasher, out, sizeof(out));
    if (to_hex(out, sizeof(out)) !=
        "af1349b9f5f9a1a6a0404dea36dcc9499bcb25c9adc112b7cc9a93cae41f3262") {
        std::fprintf(stderr, "empty hash mismatch\n");
        return 2;
    }

    // 2. Official 2-byte input {0, 1} + reset
    const uint8_t two[2] = {0, 1};
    blake3_hasher_reset(&hasher);
    blake3_hasher_update(&hasher, two, sizeof(two));
    blake3_hasher_finalize(&hasher, out, sizeof(out));
    if (to_hex(out, sizeof(out)) !=
        "7b7015bb92cf0b318037702a6cdd81dee41224f734684c2c122cd6359cb1ee63") {
        std::fprintf(stderr, "2-byte hash mismatch\n");
        return 3;
    }

    // 3. Official keyed hash on empty input
    const char key_str[] = "whats the Elvish word for friend";
    blake3_hasher_init_keyed(&hasher, reinterpret_cast<const uint8_t*>(key_str));
    blake3_hasher_finalize(&hasher, out, sizeof(out));
    if (to_hex(out, sizeof(out)) !=
        "92b2b75604ed3c761f9d6f62392c8a9227ad0ea3f09573e783f1498a4ed60d26") {
        std::fprintf(stderr, "keyed hash mismatch\n");
        return 4;
    }

    // 4. Official derive_key on empty input
    blake3_hasher_init_derive_key(&hasher, "BLAKE3 2019-12-27 16:29:52 test vectors context");
    blake3_hasher_finalize(&hasher, out, sizeof(out));
    if (to_hex(out, sizeof(out)) !=
        "2cc39783c223154fea8dfb7c1b1660f2ac2dcbd1c1de8277b0b0dd39b7e50d7d") {
        std::fprintf(stderr, "derive_key mismatch\n");
        return 5;
    }

    // 5. XOF finalize_seek agrees with extended finalize
    blake3_hasher_init(&hasher);
    uint8_t xof64[64];
    uint8_t xof_tail[32];
    blake3_hasher_finalize(&hasher, xof64, sizeof(xof64));
    blake3_hasher_finalize_seek(&hasher, 32, xof_tail, sizeof(xof_tail));
    if (std::memcmp(xof64 + 32, xof_tail, 32) != 0) {
        std::fprintf(stderr, "finalize_seek mismatch\n");
        return 6;
    }

    return 0;
}
