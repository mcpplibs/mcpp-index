import std;
import huxerui.a2ui;

using namespace huxerui::a2ui;

int main() {
    const auto payload = JsonValue::Parse(R"({"surfaceId":"checkout","components":["title","total"]})");
    const auto* id = payload.Find("surfaceId");
    if (!id || !id->String() || *id->String() != "checkout") return 1;
    const auto* components = payload.Find("components");
    if (!components || !components->Elements() || components->Elements()->size() != 2) return 2;
    return JsonValue::Parse(payload.ToJson()) == payload ? 0 : 3;
}
