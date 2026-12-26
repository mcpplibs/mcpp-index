import std;
import huxerui.formula;

using namespace huxerui::formula;

int main() {
    constexpr std::string_view source = R"(\frac{a+b}{c})";
    const auto document = ParseFormula(source);
    if (!document.IsValid() || document.IsEmpty() || document.Source() != source) return 1;
    return document.Diagnostics().empty() ? 0 : 2;
}
