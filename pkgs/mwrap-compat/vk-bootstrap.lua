-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- vk-bootstrap (Vulkan instance, device and swapchain setup), built as upstream's static library over
-- compat.vulkan-headers. It opens the system's Vulkan loader at run time (or takes the caller's
-- vkGetInstanceProcAddr), so nothing links libvulkan.
-- The version is the release that matches compat.vulkan-headers.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "vk-bootstrap",
    description = "vk-bootstrap 1.4.357, Vulkan setup without the boilerplate (static)",
    licenses    = { "MIT" },
    repo        = "https://github.com/charles-lunarg/vk-bootstrap",
    type        = "package",

    xpm = {
        linux = {
            ["1.4.357"] = {
                url = {
                    GLOBAL = "https://github.com/charles-lunarg/vk-bootstrap/archive/refs/tags/v1.4.357.tar.gz",
                    CN = "https://gitcode.com/mcpp-res-1/vk-bootstrap/releases/download/1.4.357/vk-bootstrap-1.4.357.tar.gz",
                },
                sha256 = "a2067ce34a27af8cce382d8a6b3e57ed88da7b63d9b7fc1f5a25286d60cd5b03",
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
        license_files = { "*/LICENSE.txt" },
        -- Consumers get upstream's public headers only: the build's directory is private and each public
        -- header is forwarded.
        generated_files = {
            ["mcpp_generated/public/VkBootstrap.h"] =
                '#include "../../vk-bootstrap-1.4.357/src/VkBootstrap.h"\n',
            ["mcpp_generated/public/VkBootstrapDispatch.h"] =
                '#include "../../vk-bootstrap-1.4.357/src/VkBootstrapDispatch.h"\n',
            ["mcpp_generated/public/VkBootstrapFeatureChain.h"] =
                '#include "../../vk-bootstrap-1.4.357/src/VkBootstrapFeatureChain.h"\n',
            ["mcpp_generated/public/VkBootstrapFeatureChain.inl"] =
                '#include "../../vk-bootstrap-1.4.357/src/VkBootstrapFeatureChain.inl"\n',
        },
        include_dirs         = { "mcpp_generated/public", "*/src" },
        private_include_dirs = { "*/src" },
        sources       = { "*/src/VkBootstrap.cpp" },
        linux         = { ldflags = { "-ldl" } },
        targets       = { ["vk-bootstrap"] = { kind = "lib" } },
        deps          = { ["compat.vulkan-headers"] = "1.4.357.0" },
    },
}
