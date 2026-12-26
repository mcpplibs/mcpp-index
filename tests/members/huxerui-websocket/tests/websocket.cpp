import std;
import huxerui.websocket;

using namespace huxerui::websocket;

int main() {
    auto text = Message::Text("ready");
    if (!text.IsText() || text.TextView() != "ready" || text.Size() != 5) return 1;
    auto data = Message::Binary(huxerui::Bytes{std::byte{0}, std::byte{0xff}});
    if (!data.IsBinary() || data.Size() != 2 || data.BinaryView()[1] != std::byte{0xff}) return 2;
    const auto bytes = std::move(data).TakeBinary();
    return bytes.size() == 2 && bytes.front() == std::byte{0} ? 0 : 3;
}
