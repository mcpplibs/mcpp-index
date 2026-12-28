// openlifa.opensal: a message is written and read back, and one cut short is no message.
import std;
import opensal.conformance.surface;
import opensal.surface;

int main() {
    using namespace opensal::surface;
    const auto bytes = encode(Open{.surface = 1, .title = "a window", .name = "it", .width = 640, .height = 480});
    const auto read = decode(bytes);
    if (!read) return 1;
    const auto* open = std::get_if<Open>(&*read);
    if (!open || open->title != "a window" || open->width != 640) return 2;
    if (decode(std::span(bytes).first(bytes.size() - 1))) return 3;
    std::println("opensal: {} bytes read back", bytes.size());
    return 0;
}
