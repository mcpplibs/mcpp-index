// Consuming `mcpplibs.xpkg` through the published index: a recipe is read
// and what it declares comes back, a recipe that is not there is refused, and
// the format's specification the library embeds is there to read.
import std;
import mcpplibs.xpkg;
import mcpplibs.xpkg.loader;
import mcpplibs.xpkg.conformance;

namespace fs = std::filesystem;
namespace xpkg = mcpplibs::xpkg;

int main() {
    int failures = 0;
    auto check = [&](bool ok, std::string_view what) {
        if (!ok) { std::println("FAIL: {}", what); ++failures; }
    };

    const auto dir = fs::temp_directory_path() / std::format("xpkg-consume-{}",
        std::chrono::steady_clock::now().time_since_epoch().count());
    fs::create_directories(dir);
    const auto recipe = dir / "probe.lua";
    std::ofstream(recipe) << R"(package = {
    spec = "1", name = "probe", description = "a recipe read by the consumer test",
    type = "package", status = "stable", archs = {"x86_64", "aarch64"},
    xpm = { linux = { ["1.0.0"] = {} } },
}
)";

    const auto loaded = xpkg::load_package(recipe);
    check(loaded.has_value(), "a recipe loads");
    if (loaded) {
        check(loaded->name == "probe", "its name is read");
        check(loaded->type == xpkg::PackageType::Package, "its type is read");
        check(!loaded->xpm.entries.empty(), "its versions are read");
    }
    check(!xpkg::load_package(dir / "absent.lua").has_value(), "a recipe that is not there is refused");
    check(xpkg::conformance::specification().contains("xpkg"), "the specification is embedded");

    fs::remove_all(dir);
    if (failures == 0) std::println("xpkg: ok");
    return failures == 0 ? 0 : 1;
}
