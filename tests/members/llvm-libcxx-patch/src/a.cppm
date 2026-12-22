// The two-module reproducer from openxlings/xim-pkgindex#2116: a module that
// imports a module importing std, includes a libc++ header textually in its
// global module fragment, and calls std::remove. Unpatched it makes Clang
// 23.1.3 loop while loading the declared redecl chain; with the project-side
// patch on llvm.libcxx (std/cstdio.inc's duplicate using std::remove removed)
// it compiles.
module;
#include <vector>

export module A;
import B;

export void a() {
    std::vector<int> v{1, 2, 3, 2};
    auto keep = std::remove(v.begin(), v.end(), 2);
    v.erase(keep, v.end());
}
