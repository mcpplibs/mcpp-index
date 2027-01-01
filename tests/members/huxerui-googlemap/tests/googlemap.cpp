import std;
import huxerui.googlemap;

using namespace huxerui::googlemap;

int main() {
    const auto point = LatLng::Decode(huxerui::PlatformPayload::Object{
        {"latitude", 48.86}, {"longitude", 2.35}
    });
    if (point != LatLng{48.86, 2.35}) return 1;
    return IsSupported() ? 2 : 0;
}
