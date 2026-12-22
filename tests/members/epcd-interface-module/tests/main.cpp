#include <SKL/EPCD/Macros.h>

import std.compat;
import skl.abix.error;
import skl.abix.interface;
import skl.abix.model;
import skl.epcd.interface;

#define TEST_ERROR_LIST(X) X(timeout, 1, "Operation timed out", ::skl::epcd::GenericCondition::timed_out)

EPCD_DEFINE_STATIC_DOMAIN(TestError, ::skl::epcd::domain::usr_party_begin, "TEST", TEST_ERROR_LIST);

using namespace skl::epcd;
using namespace skl::epcd::iface;

int main() {
    const StaticCategory category{TestError_domain};

    ErrorCategoryProxy proxy;
    const auto provider = category.provider();
    if (!proxy.bind_provider(provider)) return 1;
    if (!proxy.valid()) return 2;

    char buffer[64] = {};
    if (proxy.name(buffer, sizeof buffer) != 4) return 3;
    if (proxy.descriptor().domain != domain::usr_party_begin) return 4;
    if (proxy.default_condition(1) != make_condition(GenericCondition::timed_out)) return 5;

    CategoryRegistry<8> registry;
    if (registry.add_static(TestError_domain) != CategoryStatus::ok) return 6;
    if (registry.size() != 1) return 7;

    CategoryHandle handle;
    if (registry.acquire(domain::usr_party_begin, handle) != CategoryStatus::ok) return 8;
    if (!handle.valid()) return 9;
    if (handle.message(1, buffer, sizeof buffer) != 19) return 10;
    if (std::string(buffer) != "Operation timed out") return 11;
    if (!handle.equivalent(1, make_condition(GenericCondition::timed_out))) return 12;
    return 0;
}
