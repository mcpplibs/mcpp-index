import std;
import huxerui.css;

using namespace huxerui::css;

int main() {
    const Css rule("padding: 4px 8px; background: #336699;");
    const CssClass classes("card", "active");
    try {
        const CssClass invalid("two words");
    } catch (const std::invalid_argument&) {
        return 0;
    }
    return 1;
}
