// openkal.plugin: a program that opens no plugin links, and is told which file could not be opened.
import std;
import openkal.plugin;
import probe;

int main() {
    try {
        openkal::plugin::open<probe::Probe>("no-such-plugin.okso");
    } catch (const std::runtime_error& error) {
        std::println("openkal.plugin: {}", error.what());
        return std::string_view(error.what()).contains("no-such-plugin") ? 0 : 1;
    }
    return 2;
}
