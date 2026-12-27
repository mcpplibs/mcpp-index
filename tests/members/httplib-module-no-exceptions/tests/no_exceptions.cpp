// Feature `no-exceptions`: a client built from an invalid scheme is an invalid client, not a throw.
#include <string>

// After the includes: a standard header included after an import of a module that includes it clashes (GCC).
import httplib;

int main() {
    // Without CPPHTTPLIB_NO_EXCEPTIONS this constructor throws for an invalid scheme; the feature turns it into an
    // ordinary invalid result. The define was seen when the module was built, so it holds for every importer.
    httplib::Client invalid("ftp://127.0.0.1:1");
    if (invalid.is_valid()) return 1;

    httplib::Headers headers;
    const char *prohibited = httplib::detail::get_header_value(
        headers, "REMOTE_ADDR", "missing", 0);
    return prohibited != nullptr && prohibited[0] == '\0' ? 0 : 2;
}
