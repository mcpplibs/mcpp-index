import std;
import huxerui.tour;

using namespace huxerui::tour;

int main() {
    const TourTarget anchor("settings");
    if (anchor != TourTarget("settings") || anchor == TourTarget("help")) return 1;
    const TourTarget region("settings", huxerui::Rect{1, 2, 3, 4});
    return anchor != region ? 0 : 2;
}
