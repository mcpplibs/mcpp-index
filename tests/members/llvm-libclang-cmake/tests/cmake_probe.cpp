// Consumes the library installed by the CMake subproject (built via the
// deps-cmake build plugin) and asserts the kit versions and module name.
#if defined(__linux__) || defined(__APPLE__)
#include "llvm_cmake_probe.hpp"

#include <cstdio>
#include <string>

int main() {
    const std::string got = llvm_cmake_probe::describe();
    if (got != "LLVM 23.1 / Clang 23.1 / module cmake_probe") {
        std::fprintf(stderr, "unexpected CMake probe result: %s\n", got.c_str());
        return 1;
    }
    std::puts("llvm-libclang-cmake: CMake subproject linked and ran");
    return 0;
}
#else
int main() { return 0; }
#endif
