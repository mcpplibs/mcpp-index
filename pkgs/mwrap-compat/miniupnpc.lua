-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- MiniUPnPc, the UPnP IGD client of the MiniUPnP project, built as upstream's CMakeLists builds the static library: the
-- same source list and definitions, with miniupnpcstrings.h (which CMake configures) written here. Consumers see the
-- headers as they are installed, <miniupnpc/...>.
--
-- Each header of <miniupnpc/> first includes mwrap_prelude.h, for three things a consumer of the static library needs:
-- MINIUPNP_STATICLIB (without it Windows declares dllimport), C linkage for <igd_desc_parse.h> in C++, and
-- UNSIGNED_INTEGER in C++. Upstream picks that type by
-- __STDC_VERSION__, which C++ does not define, so a C++ unit would read struct PortMapping and the byte counters with
-- unsigned int where the library has unsigned long long.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "miniupnpc",
    description = "MiniUPnPc: UPnP Internet Gateway Device client (port mappings, external address)",
    licenses    = { "BSD-3-Clause" },
    repo        = "https://github.com/miniupnp/miniupnp",
    type        = "package",

    xpm = {
        linux = {
            ["2.3.5"] = {
                url = {
                    GLOBAL = "https://github.com/miniupnp/miniupnp/releases/download/miniupnpc_2_3_5/miniupnpc-2.3.5.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/miniupnpc/releases/download/2.3.5/miniupnpc-2.3.5.tar.gz",
                },
                sha256 = "b9a1e57233216c5f62572de6d628e73e910f50cdb71e9c0eb89b169ce154d256",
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
        c_standard    = "c11",
        license_files = { "*/LICENSE" },
        generated_files = {
            ["mcpp_generated/public/miniupnpc/mwrap_prelude.h"] =
[[
/* compat.miniupnpc: included first by every header of <miniupnpc/>. */
#ifndef MINIUPNP_STATICLIB
#define MINIUPNP_STATICLIB 1
#endif
#if defined(__cplusplus) && !defined(MINIUPNPCTYPES_H_INCLUDED)
#define MINIUPNPCTYPES_H_INCLUDED
#define UNSIGNED_INTEGER unsigned long long
#endif
/* <igd_desc_parse.h> has no extern "C" of its own: without this, C++ cannot link IGDstartelt, IGDendelt, IGDdata. */
#ifdef __cplusplus
extern "C" {
#include "../../../miniupnpc-2.3.5/include/igd_desc_parse.h"
}
#endif
]],
            ["mcpp_generated/public/miniupnpc/igd_desc_parse.h"] =
[[
#include "mwrap_prelude.h"
#include "../../../miniupnpc-2.3.5/include/igd_desc_parse.h"
]],
            ["mcpp_generated/public/miniupnpc/miniupnpc.h"] =
[[
#include "mwrap_prelude.h"
#include "../../../miniupnpc-2.3.5/include/miniupnpc.h"
]],
            ["mcpp_generated/public/miniupnpc/miniupnpc_declspec.h"] =
[[
#include "mwrap_prelude.h"
#include "../../../miniupnpc-2.3.5/include/miniupnpc_declspec.h"
]],
            ["mcpp_generated/public/miniupnpc/miniupnpctypes.h"] =
[[
#include "mwrap_prelude.h"
#include "../../../miniupnpc-2.3.5/include/miniupnpctypes.h"
]],
            ["mcpp_generated/public/miniupnpc/miniwget.h"] =
[[
#include "mwrap_prelude.h"
#include "../../../miniupnpc-2.3.5/include/miniwget.h"
]],
            ["mcpp_generated/public/miniupnpc/portlistingparse.h"] =
[[
#include "mwrap_prelude.h"
#include "../../../miniupnpc-2.3.5/include/portlistingparse.h"
]],
            ["mcpp_generated/public/miniupnpc/upnpcommands.h"] =
[[
#include "mwrap_prelude.h"
#include "../../../miniupnpc-2.3.5/include/upnpcommands.h"
]],
            ["mcpp_generated/public/miniupnpc/upnpdev.h"] =
[[
#include "mwrap_prelude.h"
#include "../../../miniupnpc-2.3.5/include/upnpdev.h"
]],
            ["mcpp_generated/public/miniupnpc/upnperrors.h"] =
[[
#include "mwrap_prelude.h"
#include "../../../miniupnpc-2.3.5/include/upnperrors.h"
]],
            ["mcpp_generated/public/miniupnpc/upnpreplyparse.h"] =
[[
#include "mwrap_prelude.h"
#include "../../../miniupnpc-2.3.5/include/upnpreplyparse.h"
]],
            ["mcpp_generated/private/miniupnpcstrings.h"] =
[[
/* miniupnpcstrings.h.cmake of 2.3.5, with what CMake would put in. */
#ifndef MINIUPNPCSTRINGS_H_INCLUDED
#define MINIUPNPCSTRINGS_H_INCLUDED

#if defined(_WIN32)
#define OS_STRING "Windows"
#elif defined(__APPLE__)
#define OS_STRING "Darwin"
#else
#define OS_STRING "Linux"
#endif
#define MINIUPNPC_VERSION_STRING "2.3.5"

/* according to "UPnP Device Architecture 1.1" */
#define UPNP_VERSION_MAJOR 1
#define UPNP_VERSION_MINOR 1
#define UPNP_VERSION_STRING "UPnP/1.1"

#endif
]],
        },
        -- A consumer sees <miniupnpc/...> alone: the other three directories are the library's own.
        include_dirs         = { "mcpp_generated/public", "mcpp_generated/private", "*/include", "*/src" },
        private_include_dirs = { "mcpp_generated/private", "*/include", "*/src" },
        sources = {
            "*/src/addr_is_reserved.c",
            "*/src/connecthostport.c",
            "*/src/igd_desc_parse.c",
            "*/src/minisoap.c",
            "*/src/minissdpc.c",
            "*/src/miniupnpc.c",
            "*/src/miniwget.c",
            "*/src/minixml.c",
            "*/src/portlistingparse.c",
            "*/src/receivedata.c",
            "*/src/upnpcommands.c",
            "*/src/upnpdev.c",
            "*/src/upnperrors.c",
            "*/src/upnpreplyparse.c",
        },
        cflags  = { "-DMINIUPNP_STATICLIB" },
        targets = { miniupnpc = { kind = "lib" } },
        deps    = {},
        linux = {
            cflags = { "-DMINIUPNPC_SET_SOCKET_TIMEOUT", "-DMINIUPNPC_GET_SRC_ADDR",
                       "-D_BSD_SOURCE", "-D_DEFAULT_SOURCE", "-D_XOPEN_SOURCE=600" },
        },
        macosx = {
            cflags = { "-DMINIUPNPC_SET_SOCKET_TIMEOUT", "-DMINIUPNPC_GET_SRC_ADDR",
                       "-D_BSD_SOURCE", "-D_DEFAULT_SOURCE", "-D_DARWIN_C_SOURCE" },
        },
        windows = {
            cflags = { "-D_WIN32_WINNT=0x0501", "-D_CRT_SECURE_NO_WARNINGS", "-D_WINSOCK_DEPRECATED_NO_WARNINGS" },
            -- By name: cl.exe's link.exe does not read `-l`.
            runtime = { libraries = { "ws2_32", "iphlpapi" } },
        },
        -- cl.exe ignores c_standard, and without /std:c17 it has no __STDC_VERSION__: UNSIGNED_INTEGER would be
        -- unsigned int in the library.
        target_cfg = {
            ['cfg(compiler = "msvc")'] = { cflags = { "/std:c17" } },
        },
    },
}
