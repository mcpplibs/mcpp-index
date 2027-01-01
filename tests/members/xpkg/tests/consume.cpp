// Consuming `mcpplibs.xpkg` through the published index: a recipe is read
// and what it declares comes back, a recipe that is not there is refused, a
// recipe outside an index reads the libs of the index the host names, and the
// format's specification the library embeds is there to read.
import std;
import mcpplibs.xpkg;
import mcpplibs.xpkg.loader;
import mcpplibs.xpkg.conformance;
import mcpplibs.xpkg.format;
import mcpplibs.xpkg.platform;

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

    // 0.0.81: the order of platforms of an environment, and one name for a format.
    const std::vector<std::string> stated{"openkal", "host"}, order{"openkal", "linux"};
    check(xpkg::platform::effective_order(stated, "linux", [](std::string_view) { return true; }) == order, "the order of platforms is computed");
    check(xpkg::format::canonical("linux-aarch64") == "linux-arm64", "a format has one name");

    // 0.0.69: a recipe in no index reads the libs of the index the host names.
    fs::create_directories(dir / "host" / "libs");
    std::ofstream(dir / "host" / "libs" / "probelib.lua") << "return { word = function() return 'host' end }\n";
    const auto loose = dir / "loose.lua";
    std::ofstream(loose) << R"(package = { spec = "3", name = "loose", xpm = { linux = { ["1.0.0"] = {} } } }
import("xim.pkgindex.probelib")
local word = probelib.word()
)";
    check(xpkg::load_package(loose, {.platform = "linux", .arch = "x86_64",
                                     .pkgindex_dir = (dir / "host").string()}).has_value(),
          "a recipe outside an index reads the host's index libs");

    fs::remove_all(dir);
    if (failures == 0) std::println("xpkg: ok");
    return failures == 0 ? 0 : 1;
}
