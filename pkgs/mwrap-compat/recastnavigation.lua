-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- Recast 和 Detour 随基础包编译，其他组件按需开启。
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "recastnavigation",
    description = "Recast Navigation — navmesh generation (Recast) and runtime pathfinding (Detour); optional crowd simulation, tile cache and debug draw",
    licenses    = {"Zlib"},
    repo        = "https://github.com/recastnavigation/recastnavigation",
    type        = "package",

    xpm = {
        linux = {
            ["1.6.0"] = {
                url    = {
                    GLOBAL = "https://github.com/recastnavigation/recastnavigation/archive/refs/tags/v1.6.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/recastnavigation/releases/download/1.6.0/recastnavigation-1.6.0.tar.gz",
                },
                sha256 = "d48ca0121962fa0639502c0f56c4e3ae72f98e55d88727225444f500775c0074",
                revision = 1,
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language     = "c++23",
        import_std   = false,
        include_dirs = {
            "*/Recast/Include",
            "*/Detour/Include",
            "*/DetourCrowd/Include",
            "*/DetourTileCache/Include",
            "*/DebugUtils/Include",
            "mcpp_generated",
        },
        -- 转发头支持上游安装后的 <recastnavigation/...> 写法。
        generated_files = {
            ["mcpp_generated/recastnavigation/Recast.h"]        = "#pragma once\n#include <Recast.h>\n",
            ["mcpp_generated/recastnavigation/RecastAlloc.h"]   = "#pragma once\n#include <RecastAlloc.h>\n",
            ["mcpp_generated/recastnavigation/RecastAssert.h"]  = "#pragma once\n#include <RecastAssert.h>\n",

            ["mcpp_generated/recastnavigation/DetourAlloc.h"]           = "#pragma once\n#include <DetourAlloc.h>\n",
            ["mcpp_generated/recastnavigation/DetourAssert.h"]          = "#pragma once\n#include <DetourAssert.h>\n",
            ["mcpp_generated/recastnavigation/DetourCommon.h"]          = "#pragma once\n#include <DetourCommon.h>\n",
            ["mcpp_generated/recastnavigation/DetourMath.h"]            = "#pragma once\n#include <DetourMath.h>\n",
            ["mcpp_generated/recastnavigation/DetourNavMesh.h"]         = "#pragma once\n#include <DetourNavMesh.h>\n",
            ["mcpp_generated/recastnavigation/DetourNavMeshBuilder.h"]  = "#pragma once\n#include <DetourNavMeshBuilder.h>\n",
            ["mcpp_generated/recastnavigation/DetourNavMeshQuery.h"]    = "#pragma once\n#include <DetourNavMeshQuery.h>\n",
            ["mcpp_generated/recastnavigation/DetourNode.h"]            = "#pragma once\n#include <DetourNode.h>\n",
            ["mcpp_generated/recastnavigation/DetourStatus.h"]          = "#pragma once\n#include <DetourStatus.h>\n",

            ["mcpp_generated/recastnavigation/DetourCrowd.h"]            = "#pragma once\n#include <DetourCrowd.h>\n",
            ["mcpp_generated/recastnavigation/DetourLocalBoundary.h"]    = "#pragma once\n#include <DetourLocalBoundary.h>\n",
            ["mcpp_generated/recastnavigation/DetourObstacleAvoidance.h"] = "#pragma once\n#include <DetourObstacleAvoidance.h>\n",
            ["mcpp_generated/recastnavigation/DetourPathCorridor.h"]     = "#pragma once\n#include <DetourPathCorridor.h>\n",
            ["mcpp_generated/recastnavigation/DetourPathQueue.h"]        = "#pragma once\n#include <DetourPathQueue.h>\n",
            ["mcpp_generated/recastnavigation/DetourProximityGrid.h"]    = "#pragma once\n#include <DetourProximityGrid.h>\n",

            ["mcpp_generated/recastnavigation/DetourTileCache.h"]         = "#pragma once\n#include <DetourTileCache.h>\n",
            ["mcpp_generated/recastnavigation/DetourTileCacheBuilder.h"]  = "#pragma once\n#include <DetourTileCacheBuilder.h>\n",

            ["mcpp_generated/recastnavigation/DebugDraw.h"]        = "#pragma once\n#include <DebugDraw.h>\n",
            ["mcpp_generated/recastnavigation/DetourDebugDraw.h"]  = "#pragma once\n#include <DetourDebugDraw.h>\n",
            ["mcpp_generated/recastnavigation/RecastDebugDraw.h"]  = "#pragma once\n#include <RecastDebugDraw.h>\n",
            ["mcpp_generated/recastnavigation/RecastDump.h"]       = "#pragma once\n#include <RecastDump.h>\n",

            ["mcpp_generated/recastnavigation/version.h"] = [==[
#pragma once

/* Define to the library version */
#define RECASTNAV_VERSION "1.6.0"
#define RECASTNAV_VERSION_NUM 1,6,0,0
]==],
        },
        sources      = {
            "*/Recast/Source/*.cpp",
            "*/Detour/Source/*.cpp",
        },
        targets      = { ["recastnavigation"] = { kind = "lib" } },
        features     = {
            ["crowd"]      = { sources = { "*/DetourCrowd/Source/*.cpp" } },
            ["tilecache"]  = { sources = { "*/DetourTileCache/Source/*.cpp" } },
            -- DetourDebugDraw.cpp 使用瓦片缓存。
            ["debug-utils"] = {
                implies = { "tilecache" },
                sources = { "*/DebugUtils/Source/*.cpp" },
            },
        },
        deps         = { },
        linux   = { ldflags = { "-lm" } },
        macosx  = { ldflags = { "-lm" } },
    },
}
