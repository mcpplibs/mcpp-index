import std;
import huxerui.skeleton;

using namespace huxerui::skeleton;

int main() {
    const auto style = SkeletonStyle::Default();
    if (style.animation != SkeletonAnimation::Shimmer || style.shimmer_width <= 0) return 1;
    auto custom = style;
    custom.corner_radius += 2.0F;
    return custom != style && SkeletonStyle::Default() == style ? 0 : 2;
}
