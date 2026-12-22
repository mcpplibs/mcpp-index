#include <beman/execution.hpp>
#include <beman/stop_token.hpp>
import std;

namespace ex = beman::execution;

int main() {
    bool ok = true;
    auto check = [&](bool condition, const char* message) {
        if (!condition) {
            std::cerr << "FAIL: " << message << '\n';
            ok = false;
        }
    };
    auto value = ex::sync_wait(ex::just(20) | ex::then([](int n) { return n * 2 + 2; }));
    check(value.has_value() && std::get<0>(*value) == 42, "just/then transforms a value");
    auto joined = ex::sync_wait(ex::when_all(ex::just(17), ex::just(25)));
    check(joined.has_value() && std::get<0>(*joined) + std::get<1>(*joined) == 42,
          "when_all delivers both values");
    bool ran = false;
    auto stopped = ex::sync_wait(ex::just_stopped()
                                | ex::then([&] { ran = true; })
                                | ex::let_stopped([] { return ex::just(-1); }));
    check(stopped.has_value() && std::get<0>(*stopped) == -1 && !ran,
          "stopped completion skips then and reaches let_stopped");
    bool caught = false;
    try {
        (void)ex::sync_wait(ex::just(0) | ex::then([](int) -> int {
            throw std::runtime_error("execution test");
        }));
    } catch (const std::runtime_error& error) {
        caught = std::string_view(error.what()) == "execution test";
    }
    check(caught, "error completion rethrows the original exception");
    ex::inplace_stop_source source;
    int callbacks = 0;
    {
        ex::inplace_stop_callback callback(source.get_token(), [&] { ++callbacks; });
        check(!source.stop_requested(), "stop source initially not requested");
        check(source.request_stop(), "first stop request succeeds");
        check(!source.request_stop(), "second stop request does not repeat");
        check(source.get_token().stop_requested() && callbacks == 1, "stop callback runs once");
    }
    auto main_thread = std::this_thread::get_id();
    auto scheduled = ex::sync_wait(ex::schedule(ex::get_parallel_scheduler())
                                  | ex::then([] { return std::this_thread::get_id(); }));
    check(scheduled.has_value() && std::get<0>(*scheduled) != main_thread,
          "default parallel scheduler executes on a worker");
    if (ok) std::cout << "beman.execution 0.3.0 OK\n";
    return ok ? 0 : 1;
}
