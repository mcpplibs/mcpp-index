#include "SKL/ABIX/CABI/CAPI.h"
import skl.abix;

int main() {
    skl::abix::model::TypeId id{};
    skl::abix::utils::Hash128 hash{};
    if (sizeof(id) != 16 || sizeof(hash) != 16) return 1;
    if (ABIX_C_API_VERSION != SKL_ABIX_VERSION_NUMBER(0, 1, 0)) return 2;
    return 0;
}
