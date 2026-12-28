// openlifa.openferry: whom a node takes letters for, what a path is for, and the vectors an implementation is held to.
import std;
import openferry;
import openferry.conformance;
import openferry.vectors;

int main() {
    if (openferry::version != "0.1") return 1;
    if (openferry::name_of(openferry::TakesFor::related) != "related") return 2;
    if (openferry::path_for("relay") != openferry::For::relay || openferry::path_for("elsewhere")) return 3;
    if (std::ranges::none_of(openferry::vectors, [](const auto& v) { return !v.expected.empty(); })) return 4;
    std::println("openferry {}: {} vectors", openferry::version, std::size(openferry::vectors));
    return 0;
}
