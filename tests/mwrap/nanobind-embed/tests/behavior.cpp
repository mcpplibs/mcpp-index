#include <mwrap/nanobind/macros.hpp>
#include <python_sdk.h>

import std;
import mcpplibs.mtest;
import mcpplibs.mwrap.nanobind;
import mcpplibs.mwrap.nanobind.stl;
import mcpplibs.mwrap.nanobind.ndarray;

using namespace mcpplibs::mtest;
namespace nb = nanobind;

namespace {

struct Point {
    double x = 0, y = 0;
    double norm() const { return std::sqrt(x * x + y * y); }
};

std::string join_words(const std::vector<std::string>& words) {
    std::string result;
    for (const std::string& word : words) {
        if (!result.empty()) result += ' ';
        result += word;
    }
    return result;
}

void fail_negative(int value) {
    if (value < 0) throw nb::value_error("negative value");
}

}  // namespace

NB_MODULE(nanobind_embed, m) {
    m.doc() = "nanobind-embed: the immutable nanobind wrapper";
    m.def("add", [](int a, int b) { return a + b; }, nb::arg("a"), nb::arg("b"));
    m.def("join_words", &join_words, nb::arg("words"));
    m.def("fail_negative", &fail_negative, nb::arg("value"));
    m.def("array_sum", [](nb::ndarray<const float, nb::ndim<1>> values) {
        double total = 0;
        for (std::size_t i = 0; i < values.shape(0); ++i) total += values(i);
        return total;
    }, nb::arg("values"));
    nb::class_<Point>(m, "Point")
        .def(nb::init<double, double>(), nb::arg("x") = 0, nb::arg("y") = 0)
        .def_rw("x", &Point::x)
        .def_rw("y", &Point::y)
        .def("norm", &Point::norm);
}

UTest behavior{"behavior", [] {
    expect(fatal(PyImport_AppendInittab("nanobind_embed", PyInit_nanobind_embed) == 0))
        << "PyImport_AppendInittab failed";

    PyConfig config;
    PyConfig_InitPythonConfig(&config);
    PyStatus status = PyConfig_SetBytesString(&config, &config.home, MCPP_PYTHON_HOME);
    if (!PyStatus_Exception(status)) {
        config.parse_argv = 0;
        config.install_signal_handlers = 0;
        status = Py_InitializeFromConfig(&config);
    }
    PyConfig_Clear(&config);
    expect(fatal(!PyStatus_Exception(status))) << (status.err_msg ? status.err_msg : "unknown PyStatus");

    struct Guard {
        ~Guard() {
            if (Py_IsInitialized()) Py_Finalize();
        }
    } guard;

    "module, functions and stl casters"_test = [] {
        expect(eq(PyRun_SimpleString(
                      "import nanobind_embed as b\n"
                      "assert b.add(2, 3) == 5\n"
                      "assert b.add(a=10, b=32) == 42\n"
                      "assert b.join_words(['hello', 'nanobind', 'world']) == 'hello nanobind world'\n"),
                  0));
    };

    "classes and exceptions"_test = [] {
        expect(eq(PyRun_SimpleString(
                      "import nanobind_embed as b\n"
                      "p = b.Point(3, 4)\n"
                      "assert p.x == 3 and p.y == 4\n"
                      "assert abs(p.norm() - 5.0) < 1e-12\n"
                      "p.x = 6\n"
                      "assert p.x == 6\n"
                      "try:\n"
                      "    b.fail_negative(-1)\n"
                      "except ValueError as error:\n"
                      "    assert str(error) == 'negative value'\n"
                      "else:\n"
                      "    raise AssertionError('expected ValueError')\n"
                      "b.fail_negative(1)\n"),
                  0));
    };

    "ndarray through the buffer protocol"_test = [] {
        expect(eq(PyRun_SimpleString(
                      "import array\n"
                      "import nanobind_embed as b\n"
                      "values = array.array('f', [1.0, 2.0, 3.0])\n"
                      "assert abs(b.array_sum(values) - 6.0) < 1e-12\n"),
                  0));
    };
}};
