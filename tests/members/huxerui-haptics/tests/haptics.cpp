import std;
import huxerui.haptics;

using namespace huxerui::haptics;

int main() {
    if (Play(static_cast<Feedback>(-1)) != Result::InvalidArgument) return 1;
    return Play(Feedback::Selection) == Result::Skipped ? 0 : 2;
}
