// openlifa.openhal: a source with one display holds the specification, and one whose device has no id does not.
import std;
import openhal;
import openhal.conformance;

namespace {

struct One {
    std::string id;
    std::string_view name() const { return "one"; }
    openhal::Listing list(openhal::Kind kind) const {
        if (kind != openhal::Kind::Display) return std::vector<openhal::Device>{};
        openhal::Device device;
        device.kind = kind;
        device.id   = id;
        device.name = "a display";
        return std::vector{device};
    }
};

}  // namespace

int main() {
    const auto good = openhal::conformance::check(One{"display-0"});
    if (!good.ok() || good.held == 0) return 1;
    if (openhal::conformance::check(One{""}).ok()) return 2;
    std::println("openhal: {} clauses hold", good.held);
    return 0;
}
