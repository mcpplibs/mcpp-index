#include <SKL/EPCD/CABI/Category.h>
#include <SKL/EPCD/Macros.h>

import std.compat;
import skl.epcd;

#define TEST_ERROR_LIST(X) X(timeout, 1, "Operation timed out", ::skl::epcd::GenericCondition::timed_out)

EPCD_DEFINE_STATIC_DOMAIN(TestError, ::skl::epcd::make_user_domain(3, 0, 0), "TEST", TEST_ERROR_LIST);

using namespace skl::epcd;

int main() {
    const epcd_error c_record{0, 0};
    if (sizeof(c_record) != sizeof(Error)) return 1;

    constexpr Error error = make_error(TestError::timeout);
    static_assert(error.is_valid());
    static_assert(error.domain == make_user_domain(3, 0, 0));
    static_assert(is_user_domain(error.domain));
    static_assert(is_allocatable_domain(error.domain));
    static_assert(make_user_domain(1, 0, 0) == invalid_domain);

    const Status status{error};
    if (status.ok() || status.error() != error) return 2;

    const StaticCategory category{TestError_domain};
    if (!ErrorCategoryRef{category.provider()}.valid()) return 3;
    if (find_error(TestError::timeout) == nullptr) return 4;
    if (TestError_domain.error_count != 1) return 5;
    return 0;
}
