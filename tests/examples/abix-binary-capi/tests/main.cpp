#include "SKL/ABIX/CABI/Binary.h"

int main() {
    if (abix_binary_abi_version() != ABIX_BINARY_ABI_VERSION) return 1;
    const uint8_t garbage[4] = {0, 1, 2, 3};
    if (abix_binary_is_elf(garbage, sizeof garbage)) return 2;
    if (abix_binary_is_pe(garbage, sizeof garbage)) return 3;
    if (abix_binary_is_macho(garbage, sizeof garbage)) return 4;
    const abix_binary_parse_result parsed = abix_binary_parse(garbage, sizeof garbage);
    if (parsed.image != nullptr) return 5;
    if (parsed.error.data == nullptr || parsed.error.size == 0) return 6;
    return 0;
}
