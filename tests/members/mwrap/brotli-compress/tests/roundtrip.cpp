import std;
import farnaherry.mwrap.brotli;

namespace bm = farnaherry::mwrap::brotli::macros;

int main() {
    const std::string input = "Brotli C++23 module consumer verification payload. "
                              "Brotli C++23 module consumer verification payload. "
                              "Brotli C++23 module consumer verification payload.";
    std::vector<std::uint8_t> compressed(BrotliEncoderMaxCompressedSize(input.size()));
    std::size_t comp_size = compressed.size();
    if (BrotliEncoderCompress(bm::BROTLI_DEFAULT_QUALITY, bm::BROTLI_DEFAULT_WINDOW,
                              BROTLI_MODE_TEXT, input.size(),
                              reinterpret_cast<const std::uint8_t*>(input.data()),
                              &comp_size, compressed.data()) != bm::BROTLI_TRUE) {
        return 1;
    }
    compressed.resize(comp_size);

    std::string restored(input.size(), '\0');
    std::size_t out_size = restored.size();
    if (BrotliDecoderDecompress(compressed.size(), compressed.data(), &out_size,
                                reinterpret_cast<std::uint8_t*>(restored.data())) !=
        BROTLI_DECODER_RESULT_SUCCESS) {
        return 2;
    }
    if (out_size != input.size() || restored != input) return 3;

    // Verify streaming decoder + version API
    BrotliDecoderState* dec = BrotliDecoderCreateInstance(nullptr, nullptr, nullptr);
    if (!dec) return 4;
    std::size_t avail_in = compressed.size();
    const std::uint8_t* next_in = compressed.data();
    std::string streamed(input.size(), '\0');
    std::size_t avail_out = streamed.size();
    std::uint8_t* next_out = reinterpret_cast<std::uint8_t*>(streamed.data());
    auto res = BrotliDecoderDecompressStream(dec, &avail_in, &next_in, &avail_out, &next_out, nullptr);
    const bool finished = BrotliDecoderIsFinished(dec) == bm::BROTLI_TRUE;
    BrotliDecoderDestroyInstance(dec);
    if (res != BROTLI_DECODER_RESULT_SUCCESS || !finished || streamed != input) return 5;
    if (BrotliEncoderVersion() == 0 || BrotliDecoderVersion() == 0) return 6;
    if (bm::BROTLI_MAKE_UINT64_T(1u, 2u) != ((std::uint64_t{1} << 32) | 2u)) return 7;
    return 0;
}
