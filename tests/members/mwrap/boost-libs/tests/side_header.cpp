// Raw macros come from the side header, included before the first import; the
// umbrella re-exports the selected modules.
#include <mwrap/boost/macros.hpp>
#if BOOST_VERSION != 109200
#error "the side header does not provide Boost 1.92.0's BOOST_VERSION"
#endif
#define BOOST_LIBS_TEXT BOOST_LIB_VERSION "!"
constexpr int raw_version = BOOST_VERSION;
#undef BOOST_VERSION
import std;
import mcpplibs.mwrap.boost;

int main() {
    if (mcpplibs::mwrap::boost::macros::BOOST_VERSION != raw_version) return 1;
    if (std::string_view(BOOST_LIBS_TEXT) != "1_92!") return 2;
    const boost::optional<boost::json::value> value{boost::json::parse("[1]")};
    return value && value->as_array().size() == 1 ? 0 : 3;
}
