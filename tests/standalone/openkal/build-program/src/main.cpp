import std;
import mcpplibs.os;

int main() {
    const bool windows = mcpplibs::os::host() == mcpplibs::os::platform::windows;
    std::println("built on Windows: {}, runs on Windows: {}", BUILT_ON_WINDOWS == 1, windows);
}
