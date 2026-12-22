#include <SKL/EPCD/CABI/Category.h>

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
    epcd_error_category_provider provider = {};
    if (!epcd_static_category_provider(&domain, &provider)) return 1;

    epcd_category_ref ref = {};
    if (!epcd_category_ref_bind(&ref, provider)) return 2;
    if (!epcd_category_ref_valid(&ref)) return 3;

    char buffer[64] = {};
    if (epcd_category_ref_name(&ref, buffer, sizeof(buffer)) != 4) return 4;
    if (strcmp(buffer, "TEST") != 0) return 5;

    const epcd_error error = {domain.descriptor.domain, 1};
    if (epcd_category_ref_describe(&ref, error, buffer, sizeof(buffer)) != 19) return 6;
    if (strcmp(buffer, "Operation timed out") != 0) return 7;

    if (epcd_write_text("hello", buffer, 3) != 5 || strcmp(buffer, "he") != 0) return 8;
    return 0;
}
