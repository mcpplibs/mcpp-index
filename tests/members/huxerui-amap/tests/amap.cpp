import std;
import huxerui.amap;

using namespace huxerui::amap;

int main() {
    MapOptions options;
    options.camera.zoom = 20.0;
    Validate(options);
    options.camera.zoom = 21.0;
    try {
        Validate(options);
    } catch (const std::invalid_argument&) {
        return 0;
    }
    return 1;
}
