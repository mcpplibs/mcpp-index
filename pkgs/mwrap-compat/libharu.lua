-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.libharu — libHaru 2.4.6, writing PDF files (Zlib licence). The sources of src/CMakeLists.txt, with PNG
-- images (compat.libpng) and Deflate streams (compat.zlib) on, which hpdf_config.h records as upstream's CMake
-- does when it finds both. The sources are the tag archive: upstream publishes no release asset.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "libharu",
    description = "libHaru, a library that writes PDF files (static)",
    licenses    = { "Zlib" },
    repo        = "https://github.com/libharu/libharu",
    type        = "package",

    xpm = {
        linux = {
            ["2.4.6"] = {
                url    = {
                    GLOBAL = "https://github.com/libharu/libharu/archive/refs/tags/v2.4.6.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/libharu/releases/download/2.4.6/libharu-2.4.6.tar.gz",
                },
                sha256 = "ec8f327520d1d354ce58b5d2af75b64f380cddc522437c169463b39760921348",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language        = "c++23",
        import_std      = false,
        c_standard      = "c99",
        license_files   = { "*/LICENSE" },
        include_dirs    = { "*/include", "mcpp_generated/include" },
        generated_files = {
            ["mcpp_generated/include/hpdf_config.h"] = [==[
/* hpdf_config.h of compat.libharu (upstream generates it from include/hpdf_config.h.cmake). */
#define LIBHPDF_HAVE_LIBPNG
#define LIBHPDF_HAVE_ZLIB
/* #undef LIBHPDF_DEBUG */
/* #undef LIBHPDF_DEBUG_TRACE */
]==],
        },
        sources         = {
            "*/src/hpdf_3dmeasure.c",
            "*/src/hpdf_annotation.c",
            "*/src/hpdf_array.c",
            "*/src/hpdf_binary.c",
            "*/src/hpdf_boolean.c",
            "*/src/hpdf_catalog.c",
            "*/src/hpdf_destination.c",
            "*/src/hpdf_dict.c",
            "*/src/hpdf_direct.c",
            "*/src/hpdf_doc.c",
            "*/src/hpdf_doc_png.c",
            "*/src/hpdf_encoder.c",
            "*/src/hpdf_encoder_cns.c",
            "*/src/hpdf_encoder_cnt.c",
            "*/src/hpdf_encoder_jp.c",
            "*/src/hpdf_encoder_kr.c",
            "*/src/hpdf_encoder_utf.c",
            "*/src/hpdf_encrypt.c",
            "*/src/hpdf_encryptdict.c",
            "*/src/hpdf_error.c",
            "*/src/hpdf_exdata.c",
            "*/src/hpdf_ext_gstate.c",
            "*/src/hpdf_font.c",
            "*/src/hpdf_font_cid.c",
            "*/src/hpdf_font_tt.c",
            "*/src/hpdf_font_type1.c",
            "*/src/hpdf_fontdef.c",
            "*/src/hpdf_fontdef_base14.c",
            "*/src/hpdf_fontdef_cid.c",
            "*/src/hpdf_fontdef_cns.c",
            "*/src/hpdf_fontdef_cnt.c",
            "*/src/hpdf_fontdef_jp.c",
            "*/src/hpdf_fontdef_kr.c",
            "*/src/hpdf_fontdef_tt.c",
            "*/src/hpdf_fontdef_type1.c",
            "*/src/hpdf_gstate.c",
            "*/src/hpdf_image.c",
            "*/src/hpdf_image_ccitt.c",
            "*/src/hpdf_image_png.c",
            "*/src/hpdf_info.c",
            "*/src/hpdf_list.c",
            "*/src/hpdf_mmgr.c",
            "*/src/hpdf_name.c",
            "*/src/hpdf_namedict.c",
            "*/src/hpdf_null.c",
            "*/src/hpdf_number.c",
            "*/src/hpdf_objects.c",
            "*/src/hpdf_outline.c",
            "*/src/hpdf_page_label.c",
            "*/src/hpdf_page_operator.c",
            "*/src/hpdf_pages.c",
            "*/src/hpdf_pdfa.c",
            "*/src/hpdf_real.c",
            "*/src/hpdf_shading.c",
            "*/src/hpdf_streams.c",
            "*/src/hpdf_string.c",
            "*/src/hpdf_u3d.c",
            "*/src/hpdf_utils.c",
            "*/src/hpdf_xref.c",
        },
        linux           = {
            ldflags = { "-lm" },
        },
        windows         = {
            cflags = { "-D_CRT_SECURE_NO_WARNINGS", "-D_CRT_SECURE_NO_DEPRECATE" },
        },
        targets         = { hpdf = { kind = "lib" } },
        deps            = {
            ["compat.libpng"] = "^1.6.43",
            ["compat.zlib"]   = "^1.3.2",
        },
        -- mcpp does not pass c_standard to cl.exe.
        target_cfg      = { ["cfg(compiler = \"msvc\")"] = { cflags = { "/std:c17" } } },
    },
}
