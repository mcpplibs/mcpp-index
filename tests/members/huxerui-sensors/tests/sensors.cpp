import std;
import huxerui.sensors;

using namespace huxerui::sensors;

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
    const auto service = UseSensors();
    const auto invalid = service.Subscribe(Accelerometer, [](auto) {}, {.rate_hz = 0});
    if (invalid.Succeeded() || invalid.Error().code != SensorErrorCode::InvalidArgument) return 1;
    const auto heading = Heading.With({.reference = HeadingReference::TrueNorth});
    const auto empty = service.Subscribe(heading, {});
    return !empty.Succeeded() && empty.Error().code == SensorErrorCode::InvalidArgument ? 0 : 2;
}
