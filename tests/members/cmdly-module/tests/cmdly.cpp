// skl.cmdly Form A assertion: import the umbrella module only and check the
// public surface — key constants, the decoder table, history navigation,
// completion, the std::formatter specialisations and std::expected results.
// No terminal is involved, so it runs headless on every platform.

import std.compat;
import skl.cmdly;

int main() {
    using namespace skl::cmdly;

    if (Key::Ctrl('c') != Key(static_cast<char>(3))) return 1;
    if (Key::ArrowUp.str() != "\x1b[A") return 2;
    if (std::format("{}", Key::Text("ab")) != "ab") return 3;

    KeyDecoder decoder;
    for (const unsigned char byte : std::string("\x1b[2~")) {
        decoder.feed(byte);
    }
    const auto decoded = decoder.nextKey();
    if (!decoded || *decoded != Key::Insert) return 4;

    MemoryHistory history;
    history.insert("first");
    history.insert("second");
    if (history.length() != 2U) return 5;
    if (history.next() != "second") return 6;
    if (history.next() != "first") return 7;
    if (!history.save().has_value()) return 8;

    Completion completion;
    completion.insert({"status", "start"});
    const auto matches = completion.search("st");
    if (!matches || matches->size() != 2U) return 9;
    if (matches->longest_common_prefix != "sta") return 10;

    if (Color::Red != Color(1)) return 11;
    if (TextStyle(Color::Red).str() != "\033[38;5;1m") return 12;

    return 0;
}
