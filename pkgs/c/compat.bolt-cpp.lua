-- The commit after v0.1.4 includes the macOS file backend and the _WIN32 build guard.
package = {
    spec = "1",
    namespace = "compat",
    name = "bolt-cpp",
    description = "C++ embedded key-value database using the Bolt file format",
    licenses = { "MIT" },
    repo = "https://github.com/Xsoda/bolt-cpp",
    type = "package",
    xpm = {
        linux = {
            ["2026.11.27"] = {
                url = "https://github.com/Xsoda/bolt-cpp/archive/39b22494fdfda0b4c4c4cbeb0ae11fbfe39ef28d.tar.gz",
                sha256 = "0d2b60c9ee9e0db04eb1277333b9cc10dc5f18134f9b6bdb79c7953ce839979e",
            },
        },
        macosx = {
            ["2026.11.27"] = {
                url = "https://github.com/Xsoda/bolt-cpp/archive/39b22494fdfda0b4c4c4cbeb0ae11fbfe39ef28d.tar.gz",
                sha256 = "0d2b60c9ee9e0db04eb1277333b9cc10dc5f18134f9b6bdb79c7953ce839979e",
            },
        },
        windows = {
            ["2026.11.27"] = {
                url = "https://github.com/Xsoda/bolt-cpp/archive/39b22494fdfda0b4c4c4cbeb0ae11fbfe39ef28d.tar.gz",
                sha256 = "0d2b60c9ee9e0db04eb1277333b9cc10dc5f18134f9b6bdb79c7953ce839979e",
            },
        },
    },
    mcpp = {
        language = "c++23",
        import_std = false,
        include_dirs = { "mcpp_generated/include", "*/include", "*/include/bolt", "*/src" },
        generated_files = {
            ["mcpp_generated/include/bolt/bolt.hpp"] = "#pragma once\n#include <vector>\n#include <bolt.hpp>\n",
        },
        -- Some implementation headers also use std::vector on their own.
        cxxflags = { "-include", "vector" },
        windows = { cxxflags = { "-DUNICODE" } },
        sources = { "*/src/bolt.cpp", "*/src/impl/*.cpp" },
        license_files = { "*/LICENSE", "*/golang/pkg/bolt/LICENSE", "*/src/impl/fnv64.hpp" },
        deps = { ["compat.fmt"] = "12.2.1" },
        targets = { ["bolt-cpp"] = { kind = "lib" } },
    },
}
