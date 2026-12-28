// openlifa.openself: the kinds of subject, what a name looks like, and the vectors an implementation is held to.
import std;
import openself;
import openself.conformance;
import openself.vectors;

int main() {
    if (openself::version != "0.2") return 1;
    if (openself::subject("agent") != openself::Subject::agent || openself::subject("nobody")) return 2;
    if (!openself::is_name(std::string(64, 'a')) || openself::is_name(std::string(63, 'a')) || openself::is_name(std::string(64, 'g'))) return 3;
    if (std::ranges::none_of(openself::vectors, [](const auto& v) { return !v.expected.empty(); })) return 4;
    std::println("openself {}: {} vectors", openself::version, std::size(openself::vectors));
    return 0;
}
