// openlifa.opendesk: its operations are read by name, and a desktop that has a part in part has none of it.
import std;
import opendesk.conformance;

int main() {
    const auto* close = opendesk::find("desktop.close");
    if (!close || close->effect != "irreversible") return 1;
    std::vector<std::string> named;
    for (const auto& one : opendesk::operations)
        if (one.part == opendesk::Part::state) named.emplace_back(one.name);
    const auto parts = opendesk::parts_of(named);
    if (!parts || parts->size() != 1) return 2;
    named.emplace_back("desktop.pointed");
    if (opendesk::parts_of(named).has_value()) return 3;
    std::println("opendesk: {} operations", opendesk::operations.size());
    return 0;
}
