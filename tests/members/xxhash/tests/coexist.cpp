// compat.xxhash, compat.lz4 and compat.zstd in one graph: `#include <xxhash.h>` is xxHash's own header.
//
// lz4's tarball keeps a private, older copy of xxhash.h in lib/ (lz4frame's checksum). The package
// used to expose lib/ whole, so the copy shadowed the real header for every consumer: a program
// built against compat.xxhash then failed to compile (XXH_AVX512, XXH_NEON, ... are not in lz4's copy).
// The package now exposes only its five public headers, through forwarders. compat.zstd had the same
// shape (lib/common/xxhash.h on every consumer's include path) and now keeps lib/common, compress and
// decompress private.
#include <lz4.h>
#include <lz4frame.h>
#include <lz4hc.h>
#include <xxhash.h>
#include <zstd.h>

#include <cassert>
#include <cstring>
#include <vector>

int main() {
    // xxHash's own header: the version this package pins, and the vector enum lz4's copy lacks.
    static_assert(XXH_VERSION_MAJOR == 0 && XXH_VERSION_MINOR == 8 && XXH_VERSION_RELEASE == 3);
    static_assert(XXH_SCALAR == 0 && XXH_AVX2 < XXH_AVX512 && XXH_AVX512 < XXH_NEON);
    assert(XXH_versionNumber() == XXH_VERSION_NUMBER);

    // lz4's public headers still resolve, and lz4 works beside it.
    const char text[] = "xxhash and lz4 in one graph, xxhash and lz4 in one graph";
    std::vector<char> packed(LZ4_compressBound(sizeof text));
    const int packed_size = LZ4_compress_default(text, packed.data(), sizeof text, static_cast<int>(packed.size()));
    assert(packed_size > 0);
    std::vector<char> back(sizeof text);
    assert(LZ4_decompress_safe(packed.data(), back.data(), packed_size, sizeof text) == static_cast<int>(sizeof text));
    assert(std::memcmp(text, back.data(), sizeof text) == 0);
    assert(LZ4F_isError(0) == 0);
    assert(LZ4_COMPRESSBOUND(255) > 255);
    assert(LZ4_versionNumber() >= 10000);
    assert(ZSTD_versionNumber() >= 10507);
    assert(LZ4_compress_HC(text, packed.data(), sizeof text, static_cast<int>(packed.size()), LZ4HC_CLEVEL_DEFAULT) > 0);
    return 0;
}
