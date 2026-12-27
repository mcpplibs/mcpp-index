-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.tinyobjloader — Single-header C++ Wavefront .obj/.mtl loader (MIT).
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "tinyobjloader",
    description = "Tiny but powerful Wavefront .obj and .mtl loader for C++",
    licenses    = { "MIT" },
    repo        = "https://github.com/tinyobjloader/tinyobjloader",
    type        = "package",

    xpm = {
        linux = {
            ["2.0.1"] = {
                url = {
                    GLOBAL = "https://github.com/tinyobjloader/tinyobjloader/archive/refs/tags/v2.0.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/tinyobjloader/releases/download/2.0.1/tinyobjloader-2.0.1.tar.gz",
                },
                sha256 = "ef3b16bf969698337a1107e2f1d16c7cf7c50d87b881ccf2721e02f1244fb116",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language      = "c++23",
        import_std    = false,
        license_files = { "*/LICENSE" },
        -- Consumers get tiny_obj_loader.h alone: the source tree also bundles mapbox/earcut.hpp,
        -- which compat.earcut provides under the same name.
        include_dirs         = { "mcpp_generated/public", "tinyobjloader-2.0.1" },
        private_include_dirs = { "tinyobjloader-2.0.1" },
        generated_files = {
            ["mcpp_generated/public/tiny_obj_loader.h"] = '#include "../../tinyobjloader-2.0.1/tiny_obj_loader.h"\n',
        },
        sources       = { "*/tiny_obj_loader.cc" },
        targets       = { tinyobjloader = { kind = "lib" } },
        deps          = {},
    },
}
