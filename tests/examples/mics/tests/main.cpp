import skl.mics;
#include <MICS.h>

int main() {
    const skl::mics::rt::TypeId a{1, 2};
    const skl::mics::rt::TypeId b{1, 2};
    if (!(a == b)) return 1;
    if (skl::mics::utils::cstr64("mics") == 0) return 2;
    const URefl::string_view view{"mics"};
    return view.size() == 4 ? 0 : 3;
}
