import std;
import huxerui.push;

using namespace huxerui::push;

int main() {
    PushProviderHost host;
    if (host.IsAttached()) return 1;
    int calls = 0;
    auto outcome = BackgroundFetchOutcome::NewData;
    host.NotifyMessageReceived({}, [&](BackgroundFetchOutcome result) {
        outcome = result;
        ++calls;
    });
    return calls == 1 && outcome == BackgroundFetchOutcome::NoData ? 0 : 2;
}
