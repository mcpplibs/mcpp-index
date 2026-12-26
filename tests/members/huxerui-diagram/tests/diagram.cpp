import std;
import huxerui.diagram;

using namespace huxerui::diagram;

int main() {
    constexpr std::string_view source = "flowchart LR\nA --> B";
    const auto graph = ParseMermaid(source);
    if (graph.Empty() || graph.Source() != source || !graph.Diagnostics().empty()) return 1;
    const DiagramController controller;
    const DiagramElementKey first{{}, "A"};
    const DiagramElementKey second{{}, "B"};
    return first != second ? 0 : 2;
}
