// Behavioral test -- verify compat.nv-codec-headers delivers the include layout its users spell, and an interface that says its version: a
// driver refuses a program by that word, so how it is made is the contract and not that the headers compile. No driver is needed.
#include <ffnvcodec/dynlink_cuda.h>
#include <ffnvcodec/nvEncodeAPI.h>

import std;

int main() {
    if (NVENCAPI_MAJOR_VERSION < 12 || NVENCAPI_VERSION != (NVENCAPI_MAJOR_VERSION | NVENCAPI_MINOR_VERSION << 24)) {
        std::println("the interface is {}.{}", NVENCAPI_MAJOR_VERSION, NVENCAPI_MINOR_VERSION);
        return 1;
    }
    // A structure says which it is in its first word: the interface, its own number, and a mark.
    NV_ENCODE_API_FUNCTION_LIST functions{NV_ENCODE_API_FUNCTION_LIST_VER};
    if (functions.version != (NVENCAPI_VERSION | 2u << 16 | 0x7u << 28)) {
        std::println("the list of functions is {:#x}", functions.version);
        return 1;
    }
    // CUDA's own types are written out here: no toolkit of it was asked for.
    CUdeviceptr memory = 0;
    if (sizeof(memory) != sizeof(void*) || CUDA_SUCCESS != 0) return 1;
    return functions.nvEncOpenEncodeSessionEx == nullptr ? 0 : 1;
}
