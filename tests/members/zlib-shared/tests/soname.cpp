// compat.zlib built shared carries the SONAME `libz.so.1`.
//
// A prebuilt library that needs `libz.so.1` is satisfied by the object already
// loaded under that name. Without the SONAME the project's copy is called
// `libcompat_zlib.so`, the loader finds `libz.so.1` elsewhere and loads it too, and
// the process holds two zlibs whose symbols collide (mcpp-index#270). So the
// test asks the loader for `libz.so.1` without loading anything, and requires
// that it names the very zlib this program calls.
#if defined(__linux__)

#include <zlib.h>

#include <dlfcn.h>

#include <cstdio>

int main() {
    int failures = 0;
    auto check = [&](bool held, const char* what) {
        if (!held) { std::printf("FAIL: %s\n", what); ++failures; }
    };

    check(zlibVersion() != nullptr, "zlibVersion answers");

    void* by_soname = dlopen("libz.so.1", RTLD_NOW | RTLD_NOLOAD);
    check(by_soname != nullptr, "libz.so.1 is already loaded under its SONAME");
    if (by_soname != nullptr) {
        check(dlsym(by_soname, "inflate") == dlsym(RTLD_DEFAULT, "inflate"),
              "the object named libz.so.1 is the one that provides inflate to this program");
        dlclose(by_soname);
    }
    return failures == 0 ? 0 : 1;
}

#else

int main() { return 0; }

#endif
