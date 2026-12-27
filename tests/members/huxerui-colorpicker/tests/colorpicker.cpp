import std;
import huxerui.colorpicker;

using namespace huxerui::colorpicker;

int main() {
    const auto color = ParseHex("#2c64ff");
    if (!color || FormatHex(*color) != "#2C64FF") return 1;
    if (ParseHex("#GG4040")) return 2;
    const auto roundtrip = ParseColor(FormatRgb(*color));
    return roundtrip && FormatHex(roundtrip->color) == "#2C64FF" ? 0 : 3;
}
