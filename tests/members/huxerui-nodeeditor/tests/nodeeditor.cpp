import std;
import huxerui.nodeeditor;

using namespace huxerui::nodeeditor;

int main() {
    const huxerui::Rect nodes[]{{-10, 5, 20, 15}, {5, -5, 35, 10}};
    const auto bounds = ComputeUnionBounds(nodes);
    if (!bounds || bounds->x != -10 || bounds->y != -5) return 1;
    if (bounds->width != 50 || bounds->height != 25) return 2;
    return ComputeUnionBounds(std::span<const huxerui::Rect>{}) ? 3 : 0;
}
