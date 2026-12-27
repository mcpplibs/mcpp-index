-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- CivetServer, civetweb's C++ wrapper (src/CivetServer.cpp of the civetweb release), over compat.civetweb, which
-- builds the C library without it. Consumers include <CivetServer.h>, which compat.civetweb shows.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "civetweb-cpp",
    description = "CivetServer: the C++ wrapper of CivetWeb (static)",
    licenses    = { "MIT" },
    repo        = "https://github.com/civetweb/civetweb",
    type        = "package",

    xpm = {
        linux = {
            ["1.16"] = {
                url = {
                    GLOBAL = "https://github.com/civetweb/civetweb/archive/refs/tags/v1.16.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/civetweb-cpp/releases/download/1.16/civetweb-cpp-1.16.tar.gz",
                },
                sha256 = "f0e471c1bf4e7804a6cfb41ea9d13e7d623b2bcc7bc1e2a4dd54951a24d60285",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language             = "c++23",
        import_std           = false,
        license_files        = { "*/LICENSE.md" },
        -- No include_dirs of its own: <CivetServer.h> is in compat.civetweb's */include.
        sources              = { "*/src/CivetServer.cpp" },
        cxxflags             = { "-DUSE_WEBSOCKET", "-DUSE_IPV6" },
        deps = { ["compat.civetweb"] = "1.16" },
    },
}
