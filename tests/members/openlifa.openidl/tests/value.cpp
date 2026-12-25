// openlifa.openidl: the bytes of a value are read back to the value, and bytes cut short are refused.
import std;
import openidl;

int main() {
    using Value = std::map<std::string, std::vector<std::int32_t>>;
    const Value given{ {"primes", {2, 3, 5}}, {"none", {}} };
    openidl::Writer out;
    out.put(given);
    const std::string bytes = out.bytes();

    openidl::Reader in{ bytes };
    if (in.get<Value>() != given) return 1;
    in.finish();

    openidl::Reader cut{ std::string_view(bytes).substr(0, bytes.size() - 1) };
    try {
        cut.get<Value>();
        return 2;
    } catch (const openidl::Malformed&) {
    }
    std::println("openidl: {} bytes read back", bytes.size());
    return 0;
}
