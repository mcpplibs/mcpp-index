-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- MinHook, API hooking for Windows on x86 and x86_64: the library as upstream's CMakeLists builds it statically.
-- MinHook.h stops any other processor with #error, so there is no Windows on ARM64 build, and there is no Linux or
-- macOS section because the library is about the Windows loader, threads and page protection. Each of the two
-- disassemblers (hde32.c, hde64.c) is wrapped in its processor's condition, so both are listed.
--
-- Upstream's sources share their internals through external names as generic as FreeBuffer and g_hooks: in a static
-- program they would meet any other definition of those names, so they are given the prefix minhook_.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "minhook",
    description = "MinHook 1.3.4, x86 and x86_64 API hooking for Windows (static)",
    licenses    = { "BSD-2-Clause" },
    repo        = "https://github.com/TsudaKageyu/minhook",
    type        = "package",

    xpm = {
        windows = {
            ["1.3.4"] = {
                url = {
                    GLOBAL = "https://github.com/TsudaKageyu/minhook/archive/refs/tags/v1.3.4.tar.gz",
                    CN = "https://gitcode.com/mcpp-res-1/minhook/releases/download/1.3.4/minhook-1.3.4.tar.gz",
                },
                sha256 = "1aebeae4ca898330c507860acc2fca2eb335fe446a3a2b8444c3bf8b2660a14e",
                -- 1: added CN mirror (gitcode mcpp-res-1); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
    },

    -- Windows is the only platform this library exists for; the other two sections are absent rather than empty.
    platform_versions_diverge = true,

    mcpp = {
        language      = "c++23",
        import_std    = false,
        c_standard    = "c11",
        license_files = { "*/LICENSE.txt" },
        include_dirs  = { "*/include" },
        cflags        = {
            "-DInitializeBuffer=minhook_InitializeBuffer",
            "-DUninitializeBuffer=minhook_UninitializeBuffer",
            "-DAllocateBuffer=minhook_AllocateBuffer",
            "-DFreeBuffer=minhook_FreeBuffer",
            "-DIsExecutableAddress=minhook_IsExecutableAddress",
            "-DCreateTrampolineFunction=minhook_CreateTrampolineFunction",
            "-Dg_pMemoryBlocks=minhook_g_pMemoryBlocks",
            "-Dg_isLocked=minhook_g_isLocked",
            "-Dg_hHeap=minhook_g_hHeap",
            "-Dg_hooks=minhook_g_hooks",
        },
        sources       = {
            "*/src/buffer.c",
            "*/src/hook.c",
            "*/src/trampoline.c",
            "*/src/hde/hde32.c",
            "*/src/hde/hde64.c",
        },
        targets       = { ["minhook"] = { kind = "lib" } },
        deps          = {},
    },
}
