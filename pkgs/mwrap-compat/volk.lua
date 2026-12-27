-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- volk, the meta-loader of Vulkan, built as upstream's static library with no VK_USE_PLATFORM_* define: volk.c
-- over compat.vulkan-headers. It opens the system's Vulkan loader at run time, so nothing links libvulkan.
-- volk defines every Vulkan function name (vkCreateInstance, ...) as a global function pointer: a program that
-- uses it must not link the Vulkan loader (compat.vulkan) as well.
-- The version is the release that matches compat.vulkan-headers, not the newest one.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "volk",
    description = "volk 1.4.357.0, a meta-loader for Vulkan (static)",
    licenses    = { "MIT" },
    repo        = "https://github.com/zeux/volk",
    type        = "package",

    xpm = {
        linux = {
            ["1.4.357.0"] = {
                url = {
                    GLOBAL = "https://github.com/zeux/volk/archive/refs/tags/vulkan-sdk-1.4.357.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res-1/volk/releases/download/1.4.357.0/volk-1.4.357.0.tar.gz",
                },
                sha256 = "6400c7b23e24d17e4f04bac49b55b06c4e87677d33398e90344743ec73560ca6",
                -- 1: added CN mirror (gitcode mcpp-res-1); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language      = "c++23",
        import_std    = false,
        c_standard    = "c11",
        license_files = { "*/LICENSE.md" },
        include_dirs  = { "*" },
        sources       = { "*/volk.c" },
        linux         = { ldflags = { "-ldl" } },
        targets       = { volk = { kind = "lib" } },
        deps          = { ["compat.vulkan-headers"] = "1.4.357.0" },
    },
}
