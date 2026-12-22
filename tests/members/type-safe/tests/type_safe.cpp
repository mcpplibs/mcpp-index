#include <type_safe/optional.hpp>
#include <type_safe/strong_typedef.hpp>

#include <cstdio>
#include <type_traits>

struct user_id : type_safe::strong_typedef<user_id, int> {
    using strong_typedef::strong_typedef;
};

int main() {
    bool ok = true;
    auto check = [&](bool condition, const char* what) {
        if (!condition) {
            std::printf("FAIL: %s\n", what);
            ok = false;
        }
    };

    static_assert(!std::is_convertible<user_id, int>::value,
                  "strong typedefs must not implicitly convert to their representation");

    const user_id id(42);
    check(type_safe::get(id) == 42, "strong typedef stores its underlying value");

    type_safe::optional<int> present = 42;
    type_safe::optional<int> empty;
    check(present.has_value() && present.value() == 42,
          "optional stores and exposes a value");
    check(!empty.has_value(), "optional defaults to the empty state");

    if (ok) {
        std::puts("type_safe OK");
    }
    return ok ? 0 : 1;
}
