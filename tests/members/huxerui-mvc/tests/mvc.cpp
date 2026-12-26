import std;
import huxerui.mvc;

using namespace huxerui::mvc;

int main() {
    HxSignal<int> changed;
    int total = 0;
    {
        HxScopedConnection connection(changed.Connect([&](int n) { total += n; }));
        changed.Emit(7);
        if (total != 7 || changed.ListenerCount() != 1) return 1;
    }
    changed.Emit(5);
    return total == 7 && changed.ListenerCount() == 0 ? 0 : 2;
}
