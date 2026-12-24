-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- libyuv, YUV and RGB conversion, scaling and rotation with CPU dispatch. Upstream makes no releases: this is the
-- commit cb0dd29dd220 (2026-12-22, LIBYUV_VERSION 1997), from the GitHub mirror of chromium.googlesource.com,
-- whose archive of a commit is stable (googlesource's own differs on every download; the trees are the same).
-- The sources of source/, as upstream's CMakeLists builds them, without libjpeg (mjpeg_decoder.cc and
-- convert_jpeg.cc compile to nothing: MJPGToI420 and MJpegDecoder are not there) and without the AArch64 SVE and
-- SME kernels (upstream gives those files their own -march; LIBYUV_DISABLE_SVE and _SME turn them off).
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "libyuv",
    description = "libyuv YUV/RGB conversion and scaling (static)",
    licenses    = {"BSD-3-Clause"},
    repo        = "https://chromium.googlesource.com/libyuv/libyuv",
    type        = "package",

    xpm = {
        linux = {
            ["2026.12.22"] = {
                url    = {
                    GLOBAL = "https://github.com/lemenkov/libyuv/archive/cb0dd29dd2203c27fa91d87dadee38106deb2c6f.tar.gz",
                    CN = "https://gitcode.com/mcpp-res-1/libyuv/releases/download/2026.12.22/libyuv-2026.12.22.tar.gz",
                },
                sha256 = "5555295234c6657293dfd9e80a3f22655d3bbe17321f89c120600c29f2ba5d0a",
                -- 1: added CN mirror (gitcode mcpp-res-1); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language      = "c++23",
        import_std    = false,
        license_files = { "*/LICENSE", "*/PATENTS" },
        include_dirs  = { "*/include" },
        sources = {
            "*/source/compare.cc",
            "*/source/compare_common.cc",
            "*/source/compare_gcc.cc",
            "*/source/compare_hvx.cc",
            "*/source/compare_la.cc",
            "*/source/compare_neon.cc",
            "*/source/compare_neon64.cc",
            "*/source/compare_wasm.cc",
            "*/source/compare_win.cc",
            "*/source/convert.cc",
            "*/source/convert_argb.cc",
            "*/source/convert_from.cc",
            "*/source/convert_from_argb.cc",
            "*/source/convert_jpeg.cc",
            "*/source/convert_to_argb.cc",
            "*/source/convert_to_i420.cc",
            "*/source/cpu_id.cc",
            "*/source/mjpeg_decoder.cc",
            "*/source/mjpeg_validate.cc",
            "*/source/planar_functions.cc",
            "*/source/rotate.cc",
            "*/source/rotate_any.cc",
            "*/source/rotate_argb.cc",
            "*/source/rotate_common.cc",
            "*/source/rotate_gcc.cc",
            "*/source/rotate_hvx.cc",
            "*/source/rotate_la.cc",
            "*/source/rotate_neon.cc",
            "*/source/rotate_neon64.cc",
            "*/source/rotate_rvv.cc",
            "*/source/rotate_wasm.cc",
            "*/source/rotate_win.cc",
            "*/source/row_any.cc",
            "*/source/row_common.cc",
            "*/source/row_gcc.cc",
            "*/source/row_hvx.cc",
            "*/source/row_la.cc",
            "*/source/row_neon.cc",
            "*/source/row_neon64.cc",
            "*/source/row_rvv.cc",
            "*/source/row_wasm.cc",
            "*/source/row_win.cc",
            "*/source/scale.cc",
            "*/source/scale_any.cc",
            "*/source/scale_argb.cc",
            "*/source/scale_common.cc",
            "*/source/scale_gcc.cc",
            "*/source/scale_hvx.cc",
            "*/source/scale_la.cc",
            "*/source/scale_neon.cc",
            "*/source/scale_neon64.cc",
            "*/source/scale_rgb.cc",
            "*/source/scale_rvv.cc",
            "*/source/scale_uv.cc",
            "*/source/scale_wasm.cc",
            "*/source/scale_win.cc",
            "*/source/video_common.cc",
        },
        cxxflags = { "-DLIBYUV_DISABLE_SVE", "-DLIBYUV_DISABLE_SME" },
        targets = { ["yuv"] = { kind = "lib" } },
        deps    = {},
    },
}
