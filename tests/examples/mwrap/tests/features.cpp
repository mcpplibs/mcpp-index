// Three libraries of the collection through their own modules, and the same names through the umbrella module:
// a round trip each, with the upstream's own API (only the #include became an import).
import std;
import mcpplibs.mwrap;   // every library whose feature is on: zlib, cJSON, LZ4

int main() {
    int failures = 0;
    auto check = [&](bool ok, const char* what) { if (!ok) { std::println("FAIL {}", what); ++failures; } };

    cJSON* doc = cJSON_Parse(R"({"name": "mwrap", "libraries": [1, 2, 3]})");
    check(doc != nullptr, "cJSON_Parse");
    char* text = cJSON_PrintUnformatted(doc);
    const int size = static_cast<int>(std::strlen(text)) + 1;

    std::vector<char> packed(LZ4_compressBound(size));
    const int packed_size = LZ4_compress_default(text, packed.data(), size, static_cast<int>(packed.size()));
    check(packed_size > 0, "LZ4_compress_default");
    std::vector<char> back(size);
    check(LZ4_decompress_safe(packed.data(), back.data(), packed_size, size) == size, "LZ4_decompress_safe");
    check(std::strcmp(text, back.data()) == 0, "the LZ4 round trip");

    uLongf zlen = compressBound(static_cast<uLong>(size));
    std::vector<Bytef> z(zlen);
    check(compress(z.data(), &zlen, reinterpret_cast<const Bytef*>(text), size) == 0, "zlib compress (Z_OK)");
    std::vector<char> unz(size);
    uLongf ulen = size;
    check(uncompress(reinterpret_cast<Bytef*>(unz.data()), &ulen, z.data(), zlen) == 0, "zlib uncompress (Z_OK)");
    check(std::strcmp(text, unz.data()) == 0, "the zlib round trip");

    cJSON_free(text);
    cJSON_Delete(doc);
    return failures;
}
