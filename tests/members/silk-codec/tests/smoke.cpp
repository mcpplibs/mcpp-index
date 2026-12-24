#include <SKP_Silk_SDK_API.h>

#include <cassert>
#include <cstring>
#include <vector>

int main() {
    const char* version = SKP_Silk_SDK_get_version();
    assert(version != nullptr && std::strlen(version) > 0);

    SKP_int32 enc_size = 0;
    assert(SKP_Silk_SDK_Get_Encoder_Size(&enc_size) == 0);
    assert(enc_size > 0);

    std::vector<unsigned char> enc_state(static_cast<std::size_t>(enc_size));
    SKP_SILK_SDK_EncControlStruct enc_ctrl{};
    assert(SKP_Silk_SDK_InitEncoder(enc_state.data(), &enc_ctrl) == 0);

    SKP_int32 dec_size = 0;
    assert(SKP_Silk_SDK_Get_Decoder_Size(&dec_size) == 0);
    assert(dec_size > 0);

    std::vector<unsigned char> dec_state(static_cast<std::size_t>(dec_size));
    assert(SKP_Silk_SDK_InitDecoder(dec_state.data()) == 0);

    return 0;
}
