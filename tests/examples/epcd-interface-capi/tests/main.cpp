#include <SKL/EPCD/CABI/Registry.h>

#include <string.h>

static const epcd_static_error_info errors[] = {
    {1, "timeout", "Operation timed out", EPCD_CONDITION_timed_out},
};

static const epcd_static_domain_descriptor domain = {
    {0X2000000000000000ULL, 0, EPCD_DOMAIN_DESCRIPTOR_VERSION, 0},
    "TEST",
    errors,
    1,
};

int main() {
    epcd_registry *registry = epcd_registry_create(4);
    if (registry == nullptr) return 1;

    if (epcd_registry_add_static(registry, &domain) != EPCD_CATEGORY_OK) return 2;
    if (epcd_registry_size(registry) != 1) return 3;

    epcd_category_handle *handle = nullptr;
    if (epcd_registry_acquire(registry, domain.descriptor.domain, &handle) != EPCD_CATEGORY_OK) return 4;
    if (handle == nullptr || !epcd_category_handle_valid(handle)) return 5;

    char buffer[64] = {};
    if (epcd_category_handle_message(handle, 1, buffer, sizeof(buffer)) != 19) return 6;
    if (strcmp(buffer, "Operation timed out") != 0) return 7;

    epcd_category_handle_release(handle);
    epcd_registry_destroy(registry);
    return 0;
}
