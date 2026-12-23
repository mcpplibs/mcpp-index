-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.flecs — Flecs 4.2.0, an entity component system (MIT).
--
-- The sources are src/**, as upstream's CMakeLists.txt compiles them, with every addon (upstream's default).
-- flecs_STATIC is upstream's switch for a static library; it has to reach a consumer's units too (without it
-- <flecs.h> declares every function __declspec(dllimport) for an MSVC target), so it is the feature `staticlib`.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "flecs",
    description = "Flecs: an entity component system with queries, systems, scripting and a REST API (static)",
    licenses    = { "MIT" },
    repo        = "https://github.com/SanderMertens/flecs",
    type        = "package",

    xpm = {
        linux = {
            ["4.2.0"] = {
                url    = {
                    GLOBAL = "https://github.com/SanderMertens/flecs/archive/refs/tags/v4.2.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/flecs/releases/download/4.2.0/flecs-4.2.0.tar.gz",
                },
                sha256 = "4107b0a36aa25f80ddcd6f939451ccfe1bacafcccdd2695840a4a8c413d05b40",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language      = "c++23",
        import_std    = false,
        c_standard    = "gnu99",
        license_files = { "*/LICENSE" },
        include_dirs  = { "*/include" },
        sources       = { "*/src/**/*.c" },
        -- cl.exe gets no c_standard from mcpp.
        target_cfg    = { ['cfg(compiler = "msvc")'] = { cflags = { "/std:c17" } } },
        linux         = { ldflags = { "-lpthread", "-lm" } },
        macosx        = { ldflags = { "-lpthread" } },
        windows       = { runtime = { libraries = { "ws2_32", "wsock32", "dbghelp" } } },
        features      = {
            ["default"]   = { implies = { "staticlib" } },
            ["staticlib"] = { defines = { "flecs_STATIC" } },
        },
        targets       = { flecs = { kind = "lib" } },
        deps          = {},
    },
}
