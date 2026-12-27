-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.hiredis — hiredis 1.2.0, minimal C client for Redis.
--
-- Shape A (C-source compat), same as compat.cjson / compat.zlib: the seven
-- .c files upstream's own CMake compiles into libhiredis, listed verbatim.
-- ssl.c (hiredis_ssl, needs OpenSSL) and test.c stay out.
--
-- INCLUDE LAYOUT. Upstream's INSTALL layout is `<includedir>/hiredis/hiredis.h`
-- and redis-plus-plus's sources spell `#include <hiredis/hiredis.h>`, but the
-- release tarball keeps every header FLAT at the root. mcpp include_dirs are
-- plain globs with no rename, so this package ships two thin wrapper headers
-- through generated_files that re-include the real flat headers with the
-- ANGLE-bracket form (which skips the wrapper's own directory):
--   mcpp_generated/include/hiredis/hiredis.h -> #include <hiredis.h>
--   mcpp_generated/include/hiredis/async.h   -> #include <async.h>
-- Same trick as compat.opengl's mcpp_generated/include/GL/gl.h and
-- compat.glx-headers' mcpp_generated/include/X11/Xpoll.h. The real headers'
-- internal `#include "read.h"` etc. are relative, so they resolve next to the
-- real file inside the wrap dir.
--
-- VERSION. 1.2.0 is the classic, widely-shipped release (Debian 12 / Ubuntu
-- 24.04 stable carry 1.2.0; it was vcpkg's long-standing default). Every
-- hiredis 1.x release shares this exact source list and layout. The one thing
-- in the mcpp block that depends on the version is the public headers'
-- forwarding path (see mcpp_generated/public): a new version needs its xpm row
-- AND its directory named there.
--
-- No CN mirror yet: `url` is a plain string (upstream GitHub release only),
-- the documented fallback when there is no mcpp-res write access
-- (docs/cn-mirror.md; precedent: compat.spdlog).
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "hiredis",
    description = "Minimalistic C client for Redis (static, upstream 7-TU source build)",
    licenses    = {"BSD-3-Clause"},
    repo        = "https://github.com/redis/hiredis",
    type        = "package",

    xpm = {
        linux = {
            ["1.2.0"] = {
                url    = {
                    GLOBAL = "https://github.com/redis/hiredis/archive/refs/tags/v1.2.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/hiredis/releases/download/1.2.0/hiredis-1.2.0.tar.gz",
                },
                sha256 = "82ad632d31ee05da13b537c124f819eb88e18851d9cb0c30ae0552084811588c",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                -- 2: the public headers forward into this version's own directory (1.2.0 and
                --    1.5.0 did not compile: they named 1.5.1's); sha256 unchanged.
                revision = 2,
            },
            ["1.5.0"] = {
                url = {
                    GLOBAL = "https://github.com/redis/hiredis/archive/refs/tags/v1.5.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/hiredis/releases/download/1.5.0/hiredis-1.5.0.tar.gz",
                },
                sha256 = "eec7ef8641d221e144a58d5ef8d733c8c75c7fd487097a233aacb4fa33981cfb",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                -- 2: the public headers forward into this version's own directory (1.2.0 and
                --    1.5.0 did not compile: they named 1.5.1's); sha256 unchanged.
                revision = 2,
            },
            ["1.5.1"] = {
                url    = {
                    GLOBAL = "https://github.com/redis/hiredis/archive/refs/tags/v1.5.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/hiredis/releases/download/1.5.1/hiredis-1.5.1.tar.gz",
                },
                sha256 = "f5ec19151c0f4f15ca018c22b17b6f6739a672a4fc0c085b692aef69a154ebef",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                -- 2: the public headers forward into this version's own directory (1.2.0 and
                --    1.5.0 did not compile: they named 1.5.1's); sha256 unchanged.
                revision = 2,
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language     = "c++23",
        import_std   = false,
        c_standard   = "c99",   -- hiredis requires C99

        -- `*` is the wrap-dir root (where the flat headers live; consumers and
        -- the wrappers below resolve `<hiredis.h>` through it), and
        -- `mcpp_generated/include` carries the `hiredis/`-prefixed wrappers.
        -- Consumers see the public headers alone (mcpp_generated/public); the other directories are the build's own.
        include_dirs         = { "mcpp_generated/public", "*", "mcpp_generated/include" },
        private_include_dirs = { "*" },

        -- One wrapper per upstream TU preserves the original seven-source
        -- build while bounding discovery to this generated directory.
        -- hiredis 1.5 ships a .claude documentation symlink that Windows
        -- cannot traverse; walking the whole archive stops before its C files.
        -- No upstream file, installed metadata or archive is rewritten.
        sources = { "mcpp_generated/src/*.c" },

        targets = { ["hiredis"] = { kind = "lib" } },
        deps    = {},

        -- Thin `hiredis/`-prefixed wrappers over the flat tarball headers, so
        -- consumers write `#include <hiredis/hiredis.h>` exactly like
        -- upstream's installed layout. Angle brackets are deliberate: they
        -- skip the wrapper's own directory and land on the real headers via
        -- the `*` include dir (the flat `"..."` form would self-include).
        generated_files = {
            -- The public headers forward into the archive's wrapper directory,
            -- `hiredis-<version>`, and one mcpp block serves every version: each
            -- header asks which of the listed versions is unpacked. A new xpm
            -- row adds its directory to these chains, or it does not build
            -- (mcpp-index: tests/standalone/versions/compat.hiredis).
            ["mcpp_generated/public/hiredis.h"] = [==[
#if __has_include("../../hiredis-1.5.1/hiredis.h")
#include "../../hiredis-1.5.1/hiredis.h"
#elif __has_include("../../hiredis-1.5.0/hiredis.h")
#include "../../hiredis-1.5.0/hiredis.h"
#else
#include "../../hiredis-1.2.0/hiredis.h"
#endif
]==],
            ["mcpp_generated/public/async.h"] = [==[
#if __has_include("../../hiredis-1.5.1/async.h")
#include "../../hiredis-1.5.1/async.h"
#elif __has_include("../../hiredis-1.5.0/async.h")
#include "../../hiredis-1.5.0/async.h"
#else
#include "../../hiredis-1.2.0/async.h"
#endif
]==],
            ["mcpp_generated/public/read.h"] = [==[
#if __has_include("../../hiredis-1.5.1/read.h")
#include "../../hiredis-1.5.1/read.h"
#elif __has_include("../../hiredis-1.5.0/read.h")
#include "../../hiredis-1.5.0/read.h"
#else
#include "../../hiredis-1.2.0/read.h"
#endif
]==],
            ["mcpp_generated/public/sds.h"] = [==[
#if __has_include("../../hiredis-1.5.1/sds.h")
#include "../../hiredis-1.5.1/sds.h"
#elif __has_include("../../hiredis-1.5.0/sds.h")
#include "../../hiredis-1.5.0/sds.h"
#else
#include "../../hiredis-1.2.0/sds.h"
#endif
]==],
            ["mcpp_generated/public/alloc.h"] = [==[
#if __has_include("../../hiredis-1.5.1/alloc.h")
#include "../../hiredis-1.5.1/alloc.h"
#elif __has_include("../../hiredis-1.5.0/alloc.h")
#include "../../hiredis-1.5.0/alloc.h"
#else
#include "../../hiredis-1.2.0/alloc.h"
#endif
]==],
            ["mcpp_generated/public/adapters/ae.h"] = [==[
#if __has_include("../../../hiredis-1.5.1/adapters/ae.h")
#include "../../../hiredis-1.5.1/adapters/ae.h"
#elif __has_include("../../../hiredis-1.5.0/adapters/ae.h")
#include "../../../hiredis-1.5.0/adapters/ae.h"
#else
#include "../../../hiredis-1.2.0/adapters/ae.h"
#endif
]==],
            ["mcpp_generated/public/adapters/glib.h"] = [==[
#if __has_include("../../../hiredis-1.5.1/adapters/glib.h")
#include "../../../hiredis-1.5.1/adapters/glib.h"
#elif __has_include("../../../hiredis-1.5.0/adapters/glib.h")
#include "../../../hiredis-1.5.0/adapters/glib.h"
#else
#include "../../../hiredis-1.2.0/adapters/glib.h"
#endif
]==],
            ["mcpp_generated/public/adapters/ivykis.h"] = [==[
#if __has_include("../../../hiredis-1.5.1/adapters/ivykis.h")
#include "../../../hiredis-1.5.1/adapters/ivykis.h"
#elif __has_include("../../../hiredis-1.5.0/adapters/ivykis.h")
#include "../../../hiredis-1.5.0/adapters/ivykis.h"
#else
#include "../../../hiredis-1.2.0/adapters/ivykis.h"
#endif
]==],
            ["mcpp_generated/public/adapters/libev.h"] = [==[
#if __has_include("../../../hiredis-1.5.1/adapters/libev.h")
#include "../../../hiredis-1.5.1/adapters/libev.h"
#elif __has_include("../../../hiredis-1.5.0/adapters/libev.h")
#include "../../../hiredis-1.5.0/adapters/libev.h"
#else
#include "../../../hiredis-1.2.0/adapters/libev.h"
#endif
]==],
            ["mcpp_generated/public/adapters/libevent.h"] = [==[
#if __has_include("../../../hiredis-1.5.1/adapters/libevent.h")
#include "../../../hiredis-1.5.1/adapters/libevent.h"
#elif __has_include("../../../hiredis-1.5.0/adapters/libevent.h")
#include "../../../hiredis-1.5.0/adapters/libevent.h"
#else
#include "../../../hiredis-1.2.0/adapters/libevent.h"
#endif
]==],
            ["mcpp_generated/public/adapters/libhv.h"] = [==[
#if __has_include("../../../hiredis-1.5.1/adapters/libhv.h")
#include "../../../hiredis-1.5.1/adapters/libhv.h"
#elif __has_include("../../../hiredis-1.5.0/adapters/libhv.h")
#include "../../../hiredis-1.5.0/adapters/libhv.h"
#else
#include "../../../hiredis-1.2.0/adapters/libhv.h"
#endif
]==],
            ["mcpp_generated/public/adapters/libsdevent.h"] = [==[
#if __has_include("../../../hiredis-1.5.1/adapters/libsdevent.h")
#include "../../../hiredis-1.5.1/adapters/libsdevent.h"
#elif __has_include("../../../hiredis-1.5.0/adapters/libsdevent.h")
#include "../../../hiredis-1.5.0/adapters/libsdevent.h"
#else
#include "../../../hiredis-1.2.0/adapters/libsdevent.h"
#endif
]==],
            ["mcpp_generated/public/adapters/libuv.h"] = [==[
#if __has_include("../../../hiredis-1.5.1/adapters/libuv.h")
#include "../../../hiredis-1.5.1/adapters/libuv.h"
#elif __has_include("../../../hiredis-1.5.0/adapters/libuv.h")
#include "../../../hiredis-1.5.0/adapters/libuv.h"
#else
#include "../../../hiredis-1.2.0/adapters/libuv.h"
#endif
]==],
            ["mcpp_generated/public/adapters/macosx.h"] = [==[
#if __has_include("../../../hiredis-1.5.1/adapters/macosx.h")
#include "../../../hiredis-1.5.1/adapters/macosx.h"
#elif __has_include("../../../hiredis-1.5.0/adapters/macosx.h")
#include "../../../hiredis-1.5.0/adapters/macosx.h"
#else
#include "../../../hiredis-1.2.0/adapters/macosx.h"
#endif
]==],
            ["mcpp_generated/public/adapters/poll.h"] = [==[
#if __has_include("../../../hiredis-1.5.1/adapters/poll.h")
#include "../../../hiredis-1.5.1/adapters/poll.h"
#elif __has_include("../../../hiredis-1.5.0/adapters/poll.h")
#include "../../../hiredis-1.5.0/adapters/poll.h"
#else
#include "../../../hiredis-1.2.0/adapters/poll.h"
#endif
]==],
            ["mcpp_generated/public/adapters/qt.h"] = [==[
#if __has_include("../../../hiredis-1.5.1/adapters/qt.h")
#include "../../../hiredis-1.5.1/adapters/qt.h"
#elif __has_include("../../../hiredis-1.5.0/adapters/qt.h")
#include "../../../hiredis-1.5.0/adapters/qt.h"
#else
#include "../../../hiredis-1.2.0/adapters/qt.h"
#endif
]==],
            ["mcpp_generated/public/adapters/redismoduleapi.h"] = [==[
#if __has_include("../../../hiredis-1.5.1/adapters/redismoduleapi.h")
#include "../../../hiredis-1.5.1/adapters/redismoduleapi.h"
#elif __has_include("../../../hiredis-1.5.0/adapters/redismoduleapi.h")
#include "../../../hiredis-1.5.0/adapters/redismoduleapi.h"
#else
#include "../../../hiredis-1.2.0/adapters/redismoduleapi.h"
#endif
]==],
            ["mcpp_generated/src/alloc.c"]      = "#include <alloc.c>\n",
            ["mcpp_generated/src/async.c"]      = "#include <async.c>\n",
            ["mcpp_generated/src/hiredis.c"]    = "#include <hiredis.c>\n",
            ["mcpp_generated/src/net.c"]        = "#include <net.c>\n",
            ["mcpp_generated/src/read.c"]       = "#include <read.c>\n",
            ["mcpp_generated/src/sds.c"]        = "#include <sds.c>\n",
            ["mcpp_generated/src/sockcompat.c"] = "#include <sockcompat.c>\n",
            ["mcpp_generated/include/hiredis/hiredis.h"] = "#pragma once\n#include <hiredis.h>\n",
            ["mcpp_generated/include/hiredis/async.h"]   = "#pragma once\n#include <async.h>\n",
            -- redis-plus-plus's async build (event_loop.cpp) includes
            -- <hiredis/adapters/libuv.h>; the real header uses relative
            -- "../hiredis.h" / "../async.h", which resolve next to it in the
            -- wrap dir. Same thin-wrapper trick as the two above.
            ["mcpp_generated/include/hiredis/adapters/libuv.h"] = "#pragma once\n#include <adapters/libuv.h>\n",
        },

        windows = {
            -- Upstream CMake adds these on WIN32 (same pattern as compat.c-ares).
            cflags  = { "-D_CRT_SECURE_NO_WARNINGS", "-DWIN32_LEAN_AND_MEAN" },
            runtime = { libraries = { "ws2_32", "crypt32" } },   -- propagated to consumers
        },
    },
}
