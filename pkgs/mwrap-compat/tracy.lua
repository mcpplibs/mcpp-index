-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- The client of the Tracy frame profiler: upstream's one translation unit, public/TracyClient.cpp. As upstream,
-- it is inert unless TRACY_ENABLE is defined: without the `enable` feature every macro is empty, and the
-- program opens no socket and starts no thread. The feature turns the profiler on for the library and for
-- the program that depends on it. The profiler server (the viewer) is not part of the package.
package = {
    spec = "1",
    namespace = "compat",
    name = "tracy",
    description = "Tracy frame profiler client (static; inert unless the `enable` feature is on)",
    -- Tracy and its libbacktrace BSD-3-Clause; the bundled LZ4 and concurrent queue BSD-2-Clause; rpmalloc is in the
    -- public domain.
    licenses = { "BSD-3-Clause", "BSD-2-Clause" },
    repo = "https://github.com/wolfpld/tracy",
    type = "package",

    xpm = {
        linux = {
            ["0.15.1"] = {
                url = "https://github.com/wolfpld/tracy/archive/refs/tags/v0.15.1.tar.gz",
                sha256 = "a76f40ad734dcbf1f0fcb9b010b20be7aa61799ccd1f0cfd9204d741055625a4",
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language = "c++23",
        import_std = false,
        license_files = { "*/LICENSE", "*/public/libbacktrace/LICENSE" },
        -- Consumers include <tracy/...>, each through a header in mcpp_generated/include; public/ also holds the
        -- client's own sources and is private.
        include_dirs = { "mcpp_generated/include", "*/public" },
        private_include_dirs = { "*/public" },
        sources = { "*/public/TracyClient.cpp" },
        features = {
            -- TRACY_ENABLE is the consumer's too: the macros of <tracy/Tracy.hpp> are empty without it.
            ["enable"] = { defines = { "TRACY_ENABLE" } },
            -- Upstream's options of the same names, for an enabled client.
            ["on-demand"]      = { implies = { "enable" }, defines = { "TRACY_ON_DEMAND" } },
            ["only-localhost"] = { implies = { "enable" }, defines = { "TRACY_ONLY_LOCALHOST" } },
            ["no-broadcast"]   = { implies = { "enable" }, defines = { "TRACY_NO_BROADCAST" } },
        },
        generated_files = {
            ["mcpp_generated/include/tracy/Tracy.hpp"] = '#include "../../../tracy-0.15.1/public/tracy/Tracy.hpp"\n',
            ["mcpp_generated/include/tracy/TracyC.h"] = '#include "../../../tracy-0.15.1/public/tracy/TracyC.h"\n',
            ["mcpp_generated/include/tracy/TracyCUDA.hpp"] = '#include "../../../tracy-0.15.1/public/tracy/TracyCUDA.hpp"\n',
            ["mcpp_generated/include/tracy/TracyD3D11.hpp"] = '#include "../../../tracy-0.15.1/public/tracy/TracyD3D11.hpp"\n',
            ["mcpp_generated/include/tracy/TracyD3D12.hpp"] = '#include "../../../tracy-0.15.1/public/tracy/TracyD3D12.hpp"\n',
            ["mcpp_generated/include/tracy/TracyLua.hpp"] = '#include "../../../tracy-0.15.1/public/tracy/TracyLua.hpp"\n',
            ["mcpp_generated/include/tracy/TracyMetal.hmm"] = '#include "../../../tracy-0.15.1/public/tracy/TracyMetal.hmm"\n',
            ["mcpp_generated/include/tracy/TracyOpenCL.hpp"] = '#include "../../../tracy-0.15.1/public/tracy/TracyOpenCL.hpp"\n',
            ["mcpp_generated/include/tracy/TracyOpenGL.hpp"] = '#include "../../../tracy-0.15.1/public/tracy/TracyOpenGL.hpp"\n',
            ["mcpp_generated/include/tracy/TracyVulkan.hpp"] = '#include "../../../tracy-0.15.1/public/tracy/TracyVulkan.hpp"\n',
            ["mcpp_generated/include/tracy/TracyWebGPU.hpp"] = '#include "../../../tracy-0.15.1/public/tracy/TracyWebGPU.hpp"\n',
        },
        targets = { ["tracy"] = { kind = "lib" } },
        deps = {},
        linux = {
            cxxflags = { "-pthread" },
            ldflags  = { "-pthread", "-ldl" },
        },
        windows = {
            runtime = { libraries = { "ws2_32", "dbghelp", "secur32", "advapi32", "user32" } },
        },
    },
}
