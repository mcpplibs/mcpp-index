import std;
import huxerui.baidumap;

using namespace huxerui::baidumap;

int main() {
    MapOptions options;
    options.camera.center = {90.0, 180.0};
    Validate(options);
    options.camera.center.latitude = 91.0;
    try {
        Validate(options);
    } catch (const std::invalid_argument&) {
        return 0;
    }
    return 1;
}
