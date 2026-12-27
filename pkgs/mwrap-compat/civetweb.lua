-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- CivetWeb, the embeddable HTTP server with its client functions, built from src/civetweb.c (the C library; the C++
-- wrapper CivetServer is not built) as upstream's CMakeLists builds it: files, CGI and IPv6, without Lua, Duktape, zlib
-- or HTTP/2. WebSockets are on, as distributions build it (upstream's CMake default is off), so that the websocket
-- functions of civetweb.h do what they say. The collection builds the one source through mwrap_civetweb.c, which chooses
-- TLS by the feature:
--
--   default         NO_SSL: no TLS; ports with `s` and use_ssl fail.
--   openssl         TLS by compat.openssl, linked (upstream's NO_SSL_DL), not the system's libssl opened at run time.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "civetweb",
    description = "CivetWeb: embeddable HTTP server and client with WebSockets; TLS by the openssl feature",
    licenses    = { "MIT" },
    repo        = "https://github.com/civetweb/civetweb",
    type        = "package",

    xpm = {
        linux = {
            ["1.16"] = {
                url = {
                    GLOBAL = "https://github.com/civetweb/civetweb/archive/refs/tags/v1.16.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/civetweb/releases/download/1.16/civetweb-1.16.tar.gz",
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
        language      = "c++23",
        import_std    = false,
        c_standard    = "gnu11",
        license_files = { "*/LICENSE.md" },
        include_dirs  = { "*/include" },
        generated_files = {
            ["mcpp_generated/mwrap_civetweb.c"] =
[[
/* compat.civetweb: src/civetweb.c with the TLS choice of the openssl feature. */
#if defined(MWRAP_CIVETWEB_OPENSSL)
#define NO_SSL_DL
#define OPENSSL_API_3_0
#else
#define NO_SSL
#endif
#include "../civetweb-1.16/src/civetweb.c"
]],
        },
        sources = { "mcpp_generated/mwrap_civetweb.c" },
        cflags  = { "-DUSE_IPV6", "-DUSE_WEBSOCKET" },
        features = {
            ["openssl"] = {
                defines = { "MWRAP_CIVETWEB_OPENSSL" },
                deps = { ["compat.openssl"] = "~3.5.9" },
            },
        },
        targets = { civetweb = { kind = "lib" } },
        deps    = {},
        linux = {
            cflags  = { "-pthread" },
            ldflags = { "-pthread" },
        },
        windows = {
            cflags = { "-D_CRT_SECURE_NO_WARNINGS" },
            -- By name: cl.exe's link.exe does not read `-l`.
            runtime = { libraries = { "ws2_32", "advapi32", "shell32", "user32", "comdlg32" } },
        },
        -- cl.exe ignores c_standard.
        target_cfg = {
            ['cfg(compiler = "msvc")'] = { cflags = { "/std:c17" } },
        },
    },
}
