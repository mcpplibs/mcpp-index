#include "SKL/ABIX/CABI/InterfaceLifecycle.h"

int main() {
    if (abix_interface_lifecycle_version() != ABIX_INTERFACE_LIFECYCLE_VERSION) return 1;
    abix_interface_catalog *catalog = abix_interface_catalog_create();
    if (catalog == nullptr) return 2;
    if (abix_interface_catalog_module_capacity() < 64) return 3;
    if (abix_interface_catalog_interface_capacity() < 512) return 4;
    if (abix_interface_catalog_module_count(catalog) != 0) return 5;
    abix_interface_catalog_destroy(catalog);
    return 0;
}
