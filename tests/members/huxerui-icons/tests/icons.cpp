import std;
import huxerui.icons;

using namespace huxerui::icons;

int main() {
    const auto* icon = FindByName("square-user-round");
    if (icon != &square_user_round || !icon->bytecode || !icon->bytecode_size) return 1;
    if (AllIcons().size() != kLucideIconCount) return 2;
    return FindByName("not-a-real-icon") == nullptr ? 0 : 3;
}
