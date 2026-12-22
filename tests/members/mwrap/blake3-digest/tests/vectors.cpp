import std;
import farnaherry.mwrap.blake3;

namespace b3m = farnaherry::mwrap::blake3::macros;

namespace {
std::string to_hex(std::span<const std::uint8_t> data) {
    std::string out;
    out.reserve(data.size() * 2);
    for (std::uint8_t b : data) out += std::format("{:02x}", b);
    return out;
}
}  // namespace

int main() {
    if (std::string_view(blake3_version()) != b3m::BLAKE3_VERSION_STRING) return 1;

    blake3_hasher hasher{};
    blake3_hasher_init(&hasher);
    std::array<std::uint8_t, b3m::BLAKE3_OUT_LEN> out{};
    blake3_hasher_finalize(&hasher, out.data(), out.size());
    if (to_hex(out) != "af1349b9f5f9a1a6a0404dea36dcc9499bcb25c9adc112b7cc9a93cae41f3262") return 2;

    const std::string_view key = "whats the Elvish word for friend";
    blake3_hasher_init_keyed(&hasher, reinterpret_cast<const std::uint8_t*>(key.data()));
    blake3_hasher_finalize(&hasher, out.data(), out.size());
    if (to_hex(out) != "92b2b75604ed3c761f9d6f62392c8a9227ad0ea3f09573e783f1498a4ed60d26") return 3;

    blake3_hasher_init_derive_key(&hasher, "BLAKE3 2019-12-27 16:29:52 test vectors context");
    blake3_hasher_finalize(&hasher, out.data(), out.size());
    if (to_hex(out) != "2cc39783c223154fea8dfb7c1b1660f2ac2dcbd1c1de8277b0b0dd39b7e50d7d") return 4;

    blake3_hasher_init(&hasher);
    std::array<std::uint8_t, 64> xof{};
    std::array<std::uint8_t, 32> tail{};
    blake3_hasher_finalize(&hasher, xof.data(), xof.size());
    blake3_hasher_finalize_seek(&hasher, 32, tail.data(), tail.size());
    if (!std::ranges::equal(std::span(xof).subspan(32), tail)) return 5;
    return 0;
}
