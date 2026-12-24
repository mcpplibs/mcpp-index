-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- SPIRV-Cross: SPIR-V reflection and translation to GLSL, HLSL, MSL and C++, with the C interface. One static
-- library of upstream's targets core, glsl, cpp, reflect, msl, hlsl, util and c (all enabled by default).
-- The version is upstream's Vulkan SDK tag. spvc_get_commit_revision_and_timestamp returns an empty string:
-- upstream writes that from the git checkout.
package = {
    spec = "1",
    namespace = "compat",
    name = "spirv-cross",
    description = "SPIRV-Cross: SPIR-V reflection and translation to GLSL, HLSL and MSL (static)",
    -- The sources are "Apache-2.0 OR MIT", the Khronos SPIR-V headers in the tree MIT.
    licenses = { "Apache-2.0", "MIT" },
    repo = "https://github.com/KhronosGroup/SPIRV-Cross",
    type = "package",

    xpm = {
        linux = {
            ["1.4.370.0"] = {
                url = "https://github.com/KhronosGroup/SPIRV-Cross/archive/refs/tags/vulkan-sdk-1.4.370.0.tar.gz",
                sha256 = "b18cbcbc564ba21853e2d77956de949157cf70cf50928a7f97a5287e70494093",
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language = "c++23",
        import_std = false,
        license_files = { "*/LICENSE", "*/LICENSES/MIT.txt" },
        -- Consumers get the headers upstream installs, as <spirv_cross/...> (its install directory), each through a
        -- header in mcpp_generated/public. The sources lie beside those headers in the root: it stays private.
        include_dirs = { "mcpp_generated/public", "*" },
        private_include_dirs = { "*" },
        sources = {
            "*/spirv_cfg.cpp",
            "*/spirv_cpp.cpp",
            "*/spirv_cross.cpp",
            "*/spirv_cross_c.cpp",
            "*/spirv_cross_parsed_ir.cpp",
            "*/spirv_cross_util.cpp",
            "*/spirv_glsl.cpp",
            "*/spirv_hlsl.cpp",
            "*/spirv_msl.cpp",
            "*/spirv_parser.cpp",
            "*/spirv_reflect.cpp",
        },
        cxxflags = {
            "-DSPIRV_CROSS_C_API_GLSL=1",
            "-DSPIRV_CROSS_C_API_HLSL=1",
            "-DSPIRV_CROSS_C_API_MSL=1",
            "-DSPIRV_CROSS_C_API_CPP=1",
            "-DSPIRV_CROSS_C_API_REFLECT=1",
        },
        generated_files = {
            ["mcpp_generated/public/spirv_cross/GLSL.std.450.h"] = '#include "../../../SPIRV-Cross-vulkan-sdk-1.4.370.0/GLSL.std.450.h"\n',
            ["mcpp_generated/public/spirv_cross/spirv.h"] = '#include "../../../SPIRV-Cross-vulkan-sdk-1.4.370.0/spirv.h"\n',
            ["mcpp_generated/public/spirv_cross/spirv.hpp"] = '#include "../../../SPIRV-Cross-vulkan-sdk-1.4.370.0/spirv.hpp"\n',
            ["mcpp_generated/public/spirv_cross/spirv_cfg.hpp"] = '#include "../../../SPIRV-Cross-vulkan-sdk-1.4.370.0/spirv_cfg.hpp"\n',
            ["mcpp_generated/public/spirv_cross/spirv_common.hpp"] = '#include "../../../SPIRV-Cross-vulkan-sdk-1.4.370.0/spirv_common.hpp"\n',
            ["mcpp_generated/public/spirv_cross/spirv_cpp.hpp"] = '#include "../../../SPIRV-Cross-vulkan-sdk-1.4.370.0/spirv_cpp.hpp"\n',
            ["mcpp_generated/public/spirv_cross/spirv_cross.hpp"] = '#include "../../../SPIRV-Cross-vulkan-sdk-1.4.370.0/spirv_cross.hpp"\n',
            ["mcpp_generated/public/spirv_cross/spirv_cross_c.h"] = '#include "../../../SPIRV-Cross-vulkan-sdk-1.4.370.0/spirv_cross_c.h"\n',
            ["mcpp_generated/public/spirv_cross/spirv_cross_containers.hpp"] = '#include "../../../SPIRV-Cross-vulkan-sdk-1.4.370.0/spirv_cross_containers.hpp"\n',
            ["mcpp_generated/public/spirv_cross/spirv_cross_error_handling.hpp"] = '#include "../../../SPIRV-Cross-vulkan-sdk-1.4.370.0/spirv_cross_error_handling.hpp"\n',
            ["mcpp_generated/public/spirv_cross/spirv_cross_parsed_ir.hpp"] = '#include "../../../SPIRV-Cross-vulkan-sdk-1.4.370.0/spirv_cross_parsed_ir.hpp"\n',
            ["mcpp_generated/public/spirv_cross/spirv_cross_util.hpp"] = '#include "../../../SPIRV-Cross-vulkan-sdk-1.4.370.0/spirv_cross_util.hpp"\n',
            ["mcpp_generated/public/spirv_cross/spirv_glsl.hpp"] = '#include "../../../SPIRV-Cross-vulkan-sdk-1.4.370.0/spirv_glsl.hpp"\n',
            ["mcpp_generated/public/spirv_cross/spirv_hlsl.hpp"] = '#include "../../../SPIRV-Cross-vulkan-sdk-1.4.370.0/spirv_hlsl.hpp"\n',
            ["mcpp_generated/public/spirv_cross/spirv_msl.hpp"] = '#include "../../../SPIRV-Cross-vulkan-sdk-1.4.370.0/spirv_msl.hpp"\n',
            ["mcpp_generated/public/spirv_cross/spirv_parser.hpp"] = '#include "../../../SPIRV-Cross-vulkan-sdk-1.4.370.0/spirv_parser.hpp"\n',
            ["mcpp_generated/public/spirv_cross/spirv_reflect.hpp"] = '#include "../../../SPIRV-Cross-vulkan-sdk-1.4.370.0/spirv_reflect.hpp"\n',
        },
        targets = { ["spirv-cross"] = { kind = "lib" } },
        deps = {},
    },
}
