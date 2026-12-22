#include "SKL/HALO/Plugin/Plugin.h"

import std.compat;
import skl.abix.plugin;
import skl.abix.utils;
import skl.halo.plugin;

int main() {
    static_assert(HALO_PLUGIN_API_VERSION == HALO_CAPI_ABI_VERSION);
    if (skl::halo::plugin::HaloPluginError_domain.descriptor.domain != 0X1004000000000002ULL) return 1;
    if (skl::abix::plugin::validate(nullptr) != skl::abix::plugin::PluginError::MANIFEST_MISSING) return 2;

    skl::abix::utils::LogState state;
    auto const status = skl::halo::plugin::attach_abix_log_state(state, nullptr, 0);
    if (status.ok()) return 3;
    if (status.error().domain != skl::halo::plugin::HaloPluginError_domain.descriptor.domain) return 4;
    return 0;
}
