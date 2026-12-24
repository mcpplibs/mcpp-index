-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.uwebsockets — uWebSockets, a header-only C++ HTTP/WebSocket server.
-- A consumer writes `#include <App.h>`.
--
-- Shape B (header-only + anchor TU): the whole library is templates over
-- uSockets' C types, so the package is an include root, a trivial anchor so
-- there is a buildable lib target, and the dependency edge that actually
-- matters.
--
-- THE DEFINES. uWS's templates instantiate over `us_loop_t` and friends, so they
-- have to see the backend and TLS choice uSockets was compiled with: compat.usockets
-- gives consumers a forwarding <libusockets.h> that selects them. zlib is linked,
-- so per-message deflate is available and no consumer define is needed.
--
-- INCLUDE LAYOUT. Upstream keeps its headers flat in `src/` and includes them as
-- <App.h>. Distributions that install them under `uwebsockets/` (vcpkg does)
-- make consumers write `<uwebsockets/App.h>`; exposing `*/src` here is the
-- upstream spelling.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "uwebsockets",
    description = "uWebSockets: header-only HTTP/WebSocket server (libuv backend, permessage-deflate, no SSL)",
    licenses    = {"Apache-2.0"},
    repo        = "https://github.com/uNetworking/uWebSockets",
    type        = "package",

    xpm = {
        linux = {
            ["20.79.0"] = {
                url = {
                    GLOBAL = "https://github.com/uNetworking/uWebSockets/archive/refs/tags/v20.79.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/uwebsockets/releases/download/20.79.0/uwebsockets-20.79.0.tar.gz",
                },
                sha256 = "d255491a19c26b3f1593c686d4c07d7d2cebe1ba68d42caad87c068cfed0bf84",
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language     = "c++23",
        import_std   = false,
        c_standard   = "c11",
        include_dirs = { "*/src" },
        generated_files = {
            ["mcpp_generated/uws_anchor.c"] = "int mcpp_compat_uwebsockets_anchor(void) { return 0; }\n",
        },
        sources  = { "mcpp_generated/uws_anchor.c" },
        cxxflags = { "-DLIBUS_USE_LIBUV", "-DLIBUS_NO_SSL" },
        targets  = { ["uWebSockets"] = { kind = "lib" } },
        deps     = { ["compat.usockets"] = "0.8.8", ["compat.zlib"] = "^1.3.2" },
    },
}
