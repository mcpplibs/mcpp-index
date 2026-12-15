#include "SKL/ABIX/CABI/Loader.h"

int main() {
    if (abix_loader_api_version() != ABIX_LOADER_API_VERSION) return 1;
    if (abix_loader_id_from_name(nullptr) != 0) return 2;
    if (abix_loader_id_from_name("builtin") != 0) return 3;
    const uint32_t id = abix_loader_id_from_name("vendor-aes");
    if (id == 0) return 4;
    if (abix_loader_id_from_name("vendor-aes") != id) return 5;
    return 0;
}
