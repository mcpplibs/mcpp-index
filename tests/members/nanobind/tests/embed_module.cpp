// compat.nanobind — expose a module to an embedded interpreter, then let Python
// exercise every advertised surface: a free function with named arguments, STL
// conversion, a class with a read-only property, and exception translation.
//
// The nanobind runtime (src/nb_combined.cpp) is compiled in src/nb_runtime.cpp,
// not here: NB_MODULE needs the headers only, exactly as a real extension does.
#include <nanobind/nanobind.h>
#include <nanobind/stl/string.h>
#include <nanobind/stl/vector.h>

#include <python_sdk.h>

#include <cstdio>
#include <stdexcept>
#include <string>
#include <vector>

namespace nb = nanobind;

namespace {

int add(int a, int b) { return a + b; }

std::string join_words(const std::vector<std::string>& words) {
    std::string result;
    for (const std::string& word : words) {
        if (!result.empty()) result += ' ';
        result += word;
    }
    return result;
}

class Counter {
public:
    explicit Counter(int start = 0) : value_(start) {}
    int inc(int amount) {
        value_ += amount;
        return value_;
    }
    int value() const { return value_; }

private:
    int value_;
};

void fail_on_negative(int x) {
    if (x < 0) throw std::runtime_error("negative value");
}

}  // namespace

NB_MODULE(nb_smoke, m) {
    m.doc() = "compat.nanobind smoke test";
    m.def("add", &add, nb::arg("a"), nb::arg("b"));
    m.def("join_words", &join_words, nb::arg("words"));
    nb::class_<Counter>(m, "Counter")
        .def(nb::init<int>(), nb::arg("start") = 0)
        .def("inc", &Counter::inc, nb::arg("amount"))
        .def_prop_ro("value", &Counter::value);
    m.def("fail_on_negative", &fail_on_negative, nb::arg("x"));
}

namespace {

constexpr const char* kScript = R"PYTHON(
import nb_smoke

assert nb_smoke.add(2, 3) == 5
assert nb_smoke.add(a=10, b=32) == 42
assert nb_smoke.join_words(["hello", "nanobind", "world"]) == "hello nanobind world"

counter = nb_smoke.Counter(10)
assert counter.value == 10
assert counter.inc(5) == 15
assert counter.value == 15

try:
    nb_smoke.fail_on_negative(-1)
except RuntimeError as error:
    assert "negative" in str(error), str(error)
else:
    raise AssertionError("expected RuntimeError")

print("nanobind OK")
)PYTHON";

}  // namespace

int main() {
    if (PyImport_AppendInittab("nb_smoke", &PyInit_nb_smoke) < 0) {
        std::fputs("PyImport_AppendInittab failed\n", stderr);
        return 1;
    }

    PyConfig config;
    PyConfig_InitPythonConfig(&config);
    PyStatus status = PyConfig_SetBytesString(&config, &config.home, MCPP_PYTHON_HOME);
    if (!PyStatus_Exception(status)) status = Py_InitializeFromConfig(&config);
    PyConfig_Clear(&config);
    if (PyStatus_Exception(status)) {
        std::fputs("Python initialization failed\n", stderr);
        return 1;
    }

    const int script = PyRun_SimpleString(kScript);
    const int finalized = Py_FinalizeEx();
    if (script != 0) {
        std::fputs("the embedded Python assertions failed\n", stderr);
        return 1;
    }
    if (finalized != 0) {
        std::fputs("Py_FinalizeEx reported live references\n", stderr);
        return 1;
    }
    return 0;
}
