import skl.mics;
#include <MICS.h>

struct MicsProbe {
    int x = 1;
};

SKL_RFS_CLASS(MicsProbe)
SKL_RFS_PROPERTY(x)
SKL_RFS_CLASS()

int main() {
    const skl::mics::rt::TypeId a{1, 2};
    const skl::mics::rt::TypeId b{1, 2};
    if (!(a == b)) return 1;
    if (skl::mics::utils::cstr64("mics") == 0) return 2;
    MicsProbe probe;
    return probe.x == 1 ? 0 : 3;
}
