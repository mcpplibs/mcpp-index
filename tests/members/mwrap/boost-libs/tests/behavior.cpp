// The installed Boost wrapper through single modules: a header-only library,
// two compiled ones, and an exception of each kind caught by its type.
import std;
import mcpplibs.mwrap.boost.optional;
import mcpplibs.mwrap.boost.json;
import mcpplibs.mwrap.boost.filesystem;
import mcpplibs.mwrap.boost.version;

namespace macros = mcpplibs::mwrap::boost::macros;
static_assert(macros::BOOST_VERSION == 109200);

int main() {
    if (std::string_view(macros::BOOST_LIB_VERSION) != "1_92") return 1;

    boost::optional<int> value;
    if (value || value.value_or(7) != 7) return 2;
    bool caught = false;
    try { (void)value.value(); } catch (const boost::bad_optional_access&) { caught = true; }
    if (!caught) return 3;
    value = 42;
    if (*value != 42) return 4;

    const auto parsed = boost::json::parse(R"({"name":"boost","parts":[1,2,3]})");
    const auto& object = parsed.as_object();
    if (object.at("name").as_string() != "boost") return 5;
    if (object.at("parts").as_array().size() != 3) return 6;
    if (boost::json::parse(boost::json::serialize(parsed)) != parsed) return 7;

    const boost::filesystem::path path("a/b/file.txt");
    if (path.filename() != "file.txt" || path.extension() != ".txt") return 8;
    caught = false;
    try {
        (void)boost::filesystem::file_size("no-such-directory/no-such-file");
    } catch (const boost::filesystem::filesystem_error&) { caught = true; }
    if (!caught) return 9;
    std::println("boost {}: optional, json, filesystem", macros::BOOST_LIB_VERSION);
    return 0;
}
