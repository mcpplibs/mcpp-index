import std;
import huxerui.location;

using namespace huxerui::location;

class HeadlessRuntime final : public huxerui::Runtime {
public:
    HeadlessRuntime() : Runtime([](std::function<void()>) {}) {
        InitializeApplication(huxerui::Application{
            []() -> huxerui::View { return huxerui::Text("Test"); },
            {.application_hooks = {Install}}});
    }
    ~HeadlessRuntime() override { Retire(); }
    void OnRuntimeStopped() override {}
};

int main() {
    HeadlessRuntime runtime;
    const auto service = UseLocation();
    const auto empty = service.Subscribe({});
    if (empty.Succeeded() || empty.Error().code != LocationErrorCode::InvalidArgument) return 1;
    const auto invalid = service.Subscribe([](LocationResult<LocationFix>) {},
        {.min_interval = std::chrono::milliseconds{-1}});
    return !invalid.Succeeded() && invalid.Error().code == LocationErrorCode::InvalidArgument ? 0 : 2;
}
