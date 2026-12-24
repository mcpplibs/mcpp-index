-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- ozz-animation: skeletal animation. One static library of upstream's targets ozz_base, ozz_animation,
-- ozz_animation_offline, ozz_geometry and ozz_options. The fbx and glTF converters and the samples are not built.
package = {
    spec = "1",
    namespace = "compat",
    name = "ozz-animation",
    description = "ozz-animation: skeletal animation runtime, offline builders and skinning (static)",
    licenses = { "MIT" },
    repo = "https://github.com/guillaumeblanc/ozz-animation",
    type = "package",

    xpm = {
        linux = {
            ["0.17.0"] = {
                url = "https://github.com/guillaumeblanc/ozz-animation/archive/refs/tags/0.17.0.tar.gz",
                sha256 = "22b4401c77a2be68acb0a8aa2e857f94dbaccfed3ab25e304a1ddea4c546e86b",
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language = "c++23",
        import_std = false,
        license_files = { "*/LICENSE.md" },
        -- include/ is upstream's public include directory; src/ holds the internal headers.
        include_dirs = { "*/include", "*/src" },
        private_include_dirs = { "*/src" },
        sources = {
            "*/src/base/memory/allocator.cc",
            "*/src/base/platform.cc",
            "*/src/base/log.cc",
            "*/src/base/containers/string_archive.cc",
            "*/src/base/encode/group_varint.cc",
            "*/src/base/io/archive.cc",
            "*/src/base/io/stream.cc",
            "*/src/base/maths/box.cc",
            "*/src/base/maths/simd_math.cc",
            "*/src/base/maths/math_archive.cc",
            "*/src/base/maths/soa_math_archive.cc",
            "*/src/base/maths/simd_math_archive.cc",
            "*/src/animation/runtime/animation.cc",
            "*/src/animation/runtime/animation_utils.cc",
            "*/src/animation/runtime/blending_job.cc",
            "*/src/animation/runtime/ik_aim_job.cc",
            "*/src/animation/runtime/ik_two_bone_job.cc",
            "*/src/animation/runtime/local_to_model_job.cc",
            "*/src/animation/runtime/motion_blending_job.cc",
            "*/src/animation/runtime/sampling_job.cc",
            "*/src/animation/runtime/skeleton.cc",
            "*/src/animation/runtime/skeleton_utils.cc",
            "*/src/animation/runtime/track.cc",
            "*/src/animation/runtime/track_sampling_job.cc",
            "*/src/animation/runtime/track_triggering_job.cc",
            "*/src/animation/offline/raw_animation.cc",
            "*/src/animation/offline/raw_animation_archive.cc",
            "*/src/animation/offline/raw_animation_utils.cc",
            "*/src/animation/offline/animation_builder.cc",
            "*/src/animation/offline/animation_optimizer.cc",
            "*/src/animation/offline/additive_animation_builder.cc",
            "*/src/animation/offline/motion_extractor.cc",
            "*/src/animation/offline/raw_skeleton.cc",
            "*/src/animation/offline/raw_skeleton_archive.cc",
            "*/src/animation/offline/skeleton_builder.cc",
            "*/src/animation/offline/raw_track.cc",
            "*/src/animation/offline/raw_track_utils.cc",
            "*/src/animation/offline/track_builder.cc",
            "*/src/animation/offline/track_optimizer.cc",
            "*/src/geometry/runtime/skinning_job.cc",
            "*/src/options/options.cc",
        },
        targets = { ["ozz-animation"] = { kind = "lib" } },
        deps = {},
        windows = {
            cxxflags = { "-D_CRT_SECURE_NO_WARNINGS" },
        },
    },
}
