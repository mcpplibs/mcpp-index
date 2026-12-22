import std.compat;
import skl.abix.plugin;

int main() {
    using namespace skl::abix::plugin;
    if (validate(nullptr) != PluginError::MANIFEST_MISSING) return 1;
    const SemVer a{1, 2, 3, 0};
    const SemVer b{1, 2, 4, 0};
    if (compare(a, b) >= 0) return 2;
    if (manifest_version == 0) return 3;
    return 0;
}
