// akj7.result module-package end-to-end assertion: the library is consumed by
// `import result;`, and the macros (which a module cannot export) come from
// the exported include directory.
//
// Every check increments `failures`; the process exits non-zero when a check
// does not hold, which is what makes this a test rather than a sample.
#include <coroutine>
#include <string>

import result;

#include <result/macros.hpp>

using result::Err;
using result::Ok;
using result::Result;

namespace {

Result<int, std::string> parse(const std::string& s) {
    if (s.empty()) {
        return Err(std::string("empty"));
    }
    return Ok(static_cast<int>(s.size()));
}

// RESULT_TRY_ASSIGN is the portable `?`: an Err returns early.
Result<int, std::string> twice(const std::string& s) {
    RESULT_TRY_ASSIGN(int n, parse(s));
    return Ok(2 * n);
}

result::Option<int> half(int x) {
    if (x % 2 != 0) {
        return result::None;
    }
    return result::Some(x / 2);
}

// co_await on an Option short-circuits on None (needs <coroutine> before the import).
result::Option<int> quarter(int x) {
    int h = co_await half(x);
    co_return co_await half(h);
}

} // namespace

int main() {
    int failures = 0;
    auto check = [&failures](bool ok) { if (!ok) { ++failures; } };

    check(twice("abc").is_ok());
    check(twice("abc").unwrap() == 6);
    check(twice("").is_err());
    check(twice("").unwrap_err() == "empty");

    check(parse("ab").map([](int n) { return n + 1; }).unwrap_or(0) == 3);
    check(parse("").map([](int n) { return n + 1; }).unwrap_or(0) == 0);
    check(parse("abcd").and_then([](int n) { return twice(std::string(static_cast<std::size_t>(n), 'x')); })
              .unwrap() == 8);

    check(quarter(8) == result::Some(2));
    check(quarter(6) == result::None);

#if defined(__cpp_lib_expected)
    // std::expected interop, both directions (C++23).
    auto e = twice("abc").to_expected();
    check(e.has_value() && *e == 6);
    auto back = result::from_expected(e);
    check(back.is_ok() && back.unwrap() == 6);
#endif

    return failures == 0 ? 0 : 1;
}
