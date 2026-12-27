import std;
import huxerui.liquidglass;

using namespace huxerui::liquidglass;

int main() {
    const auto filter = MakeFilter(Options{.blur_sigma = 3.0F, .highlight = 0.5F});
    try {
        (void)MakeFilter(Options{.highlight = 1.5F});
    } catch (const std::invalid_argument&) {
        return 0;
    }
    return 1;
}
