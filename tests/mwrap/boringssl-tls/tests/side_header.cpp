// Raw macros come from the side header included BEFORE the first import.
#include <mwrap/boringssl/macros.hpp>
constexpr int raw_tls13 = TLS1_3_VERSION;
#undef TLS1_3_VERSION

import std;
import mcpplibs.mwrap.boringssl;

int main() {
    if (mcpplibs::mwrap::boringssl::macros::TLS1_3_VERSION != raw_tls13) return 1;
    return 0;
}
