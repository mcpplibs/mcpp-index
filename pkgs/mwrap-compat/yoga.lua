-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- Yoga, the flexbox layout engine: every source under yoga/, as upstream's yoga/CMakeLists.txt compiles them into
-- its static library. The public interface is C, the implementation C++20. Upstream's CMake also defines DEBUG in a
-- debug configuration and passes -fno-rtti; no source reads DEBUG, and neither is needed.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "yoga",
    description = "Yoga 3.2.1, an embeddable flexbox layout engine with a C interface (static)",
    licenses    = { "MIT" },
    repo        = "https://github.com/facebook/yoga",
    type        = "package",

    xpm = {
        linux = {
            ["3.2.1"] = {
                url = {
                    GLOBAL = "https://github.com/facebook/yoga/archive/refs/tags/v3.2.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res-1/yoga/releases/download/3.2.1/yoga-3.2.1.tar.gz",
                },
                sha256 = "86b399ac31fd820d8ffa823c3fae31bb690b6fc45301b2a8a966c09b5a088b55",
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
        license_files = { "*/LICENSE" },
        -- Consumers get upstream's public headers only: the build's directory is private and each public
        -- header is forwarded.
        generated_files = {
            ["mcpp_generated/public/yoga/Yoga.h"] =
                '#include "../../../yoga-3.2.1/yoga/Yoga.h"\n',
            ["mcpp_generated/public/yoga/YGConfig.h"] =
                '#include "../../../yoga-3.2.1/yoga/YGConfig.h"\n',
            ["mcpp_generated/public/yoga/YGEnums.h"] =
                '#include "../../../yoga-3.2.1/yoga/YGEnums.h"\n',
            ["mcpp_generated/public/yoga/YGMacros.h"] =
                '#include "../../../yoga-3.2.1/yoga/YGMacros.h"\n',
            ["mcpp_generated/public/yoga/YGNode.h"] =
                '#include "../../../yoga-3.2.1/yoga/YGNode.h"\n',
            ["mcpp_generated/public/yoga/YGNodeLayout.h"] =
                '#include "../../../yoga-3.2.1/yoga/YGNodeLayout.h"\n',
            ["mcpp_generated/public/yoga/YGNodeStyle.h"] =
                '#include "../../../yoga-3.2.1/yoga/YGNodeStyle.h"\n',
            ["mcpp_generated/public/yoga/YGPixelGrid.h"] =
                '#include "../../../yoga-3.2.1/yoga/YGPixelGrid.h"\n',
            ["mcpp_generated/public/yoga/YGValue.h"] =
                '#include "../../../yoga-3.2.1/yoga/YGValue.h"\n',
        },
        include_dirs         = { "mcpp_generated/public", "*" },
        private_include_dirs = { "*" },
        sources       = { "*/yoga/**/*.cpp" },
        targets       = { yoga = { kind = "lib" } },
        deps          = {},
    },
}
