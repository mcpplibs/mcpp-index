-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- compat.lame — LAME 4.1, the MP3 encoder libmp3lame (LGPL-2.0-or-later), with its SSE2, AVX2, AVX-512 and NEON
-- routines chosen at run time. Since LAME 4.1 decoding is libmpg123's work; this build has no libmpg123, as
-- upstream's configure builds without it: the hip_* functions exist and report failure (-1 or a null handle), and
-- lame_set_decode_on_the_fly refuses. The internal functions, which have no prefix of their own, are built as
-- lame_int_<name>.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "lame",
    description = "LAME MP3 encoder library libmp3lame (static)",
    licenses    = { "LGPL-2.0-or-later" },
    repo        = "https://lame.sourceforge.io",
    type        = "package",

    xpm = {
        linux = {
            ["4.1"] = {
                url    = {
                    GLOBAL = "https://downloads.sourceforge.net/project/lame/lame/4.1/lame-4.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res-1/lame/releases/download/4.1/lame-4.1.tar.gz",
                },
                sha256 = "9e429838b6f7d222c1c8b13aba22adf51a3dbb5e85ef835a1a9dc3d17967bb11",
                -- 1: added CN mirror (gitcode mcpp-res-1); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language             = "c++23",
        import_std           = false,
        c_standard           = "c11",
        license_files        = { "*/COPYING", "*/LICENSE" },
        -- include/ holds the public lame.h; the other directories are for the build alone.
        include_dirs         = { "*/include", "*/libmp3lame", "*", "mcpp_generated/private" },
        private_include_dirs = { "*/libmp3lame", "*", "mcpp_generated/private" },
        generated_files      = {
            ["mcpp_generated/private/config.h"] = [==[
/* Written by compat.lame: what upstream's configure (config.h.in) and configMS.h decide, by platform. */
#ifndef LAME_CONFIG_H_COMPAT
#define LAME_CONFIG_H_COMPAT

#define STDC_HEADERS 1
#define HAVE_ERRNO_H 1
#define HAVE_FCNTL_H 1
#define HAVE_LIMITS_H 1
#define HAVE_STDINT_H 1
#define HAVE_INTTYPES_H 1
#define HAVE_STRCHR 1
#define HAVE_MEMCPY 1
#define PROTOTYPES 1
#define PACKAGE "lame"
#define TAKEHIRO_IEEE754_HACK 0
#define LAME_LIBRARY_BUILD 1

typedef double ieee754_float64_t;
typedef float ieee754_float32_t;

#if defined(_MSC_VER) && defined(__clang__) && !defined(__GNUC__) && defined(_M_X64)
/* clang for the MSVC ABI has __builtin_cpu_supports, but its __cpu_model is in a compiler-rt library the link does not
   have: util.c's questions are answered from Windows (which knows the registers the system saves) and CPUID. */
#include <intrin.h>
#include <string.h>
__declspec(dllimport) int __stdcall IsProcessorFeaturePresent(unsigned long);
static __inline int lame_int_cpu_supports(const char *feature)
{
    int regs[4];
    if (strcmp(feature, "sse2") == 0) return 1;                                 /* the x86-64 baseline */
    if (strcmp(feature, "avx2") == 0) return IsProcessorFeaturePresent(40) != 0;
    if (IsProcessorFeaturePresent(41) == 0) return 0;                           /* AVX-512 */
    __cpuidex(regs, 7, 0);
    if (strcmp(feature, "avx512f") == 0) return (regs[1] >> 16) & 1;
    if (strcmp(feature, "avx512dq") == 0) return (regs[1] >> 17) & 1;
    if (strcmp(feature, "avx512bw") == 0) return (regs[1] >> 30) & 1;
    if (strcmp(feature, "avx512vl") == 0) return (regs[1] >> 31) & 1;
    return 0;
}
#define __builtin_cpu_supports(feature) lame_int_cpu_supports(feature)
#endif

/* The vector routines. Which of them runs is decided by a check of the CPU at run time. */
#if (defined(__i386__) || defined(__x86_64__) || defined(_M_IX86) || defined(_M_X64)) && !defined(_M_ARM64EC)
#define HAVE_SSE2_INTRINSICS 1
#define HAVE_AVX2_INTRINSICS 1
#define HAVE_AVX512_INTRINSICS 1
#define USE_FAST_LOG 1
#elif defined(__aarch64__)
#define HAVE_NEON_INTRINSICS 1
#endif

#endif
]==],
        },
        cflags               = {
            "-DHAVE_CONFIG_H",
            "-DABR_iteration_loop=lame_int_ABR_iteration_loop",
            "-Dadd_dummy_byte=lame_int_add_dummy_byte",
            "-DAddVbrFrame=lame_int_AddVbrFrame",
            "-Dadj43=lame_int_adj43",
            "-DAnalyzeSamples=lame_int_AnalyzeSamples",
            "-Dapply_preset=lame_int_apply_preset",
            "-DathAdjust=lame_int_athAdjust",
            "-DATHformula=lame_int_ATHformula",
            "-Dbest_huffman_divide=lame_int_best_huffman_divide",
            "-Dbest_scalefac_store=lame_int_best_scalefac_store",
            "-DBitrateIndex=lame_int_BitrateIndex",
            "-Dbits_in_range=lame_int_bits_in_range",
            "-Dcalc_noise=lame_int_calc_noise",
            "-Dcalc_sfb_noise_x34_sse2=lame_int_calc_sfb_noise_x34_sse2",
            "-Dcalc_xmin=lame_int_calc_xmin",
            "-DCBR_iteration_loop=lame_int_CBR_iteration_loop",
            "-Dcompute_flushbits=lame_int_compute_flushbits",
            "-Dcopy_buffer=lame_int_copy_buffer",
            "-Dcount_bit_esc_sse2=lame_int_count_bit_esc_sse2",
            "-Dcount_bit_noESC_from3_sse2=lame_int_count_bit_noESC_from3_sse2",
            "-Dcount_bits=lame_int_count_bits",
            "-DCRC_writeheader=lame_int_CRC_writeheader",
            "-Ddisable_FPE=lame_int_disable_FPE",
            "-Dfast_log2=lame_int_fast_log2",
            "-Dfft_long=lame_int_fft_long",
            "-Dfft_short=lame_int_fft_short",
            "-Dfht_SSE2=lame_int_fht_SSE2",
            "-Dfill_buffer=lame_int_fill_buffer",
            "-DFindNearestBitrate=lame_int_FindNearestBitrate",
            "-DfloorMP3Frequency=lame_int_floorMP3Frequency",
            "-Dflush_bitstream=lame_int_flush_bitstream",
            "-Dformat_bitstream=lame_int_format_bitstream",
            "-Dfreegfc=lame_int_freegfc",
            "-Dfree_id3tag=lame_int_free_id3tag",
            "-Dfree_init_state=lame_int_free_init_state",
            "-Dfreq2bark=lame_int_freq2bark",
            "-Dfull_bitrate_table=lame_int_full_bitrate_table",
            "-Dgetframebits=lame_int_getframebits",
            "-Dget_max_frame_buffer_size_by_constraint=lame_int_get_max_frame_buffer_size_by_constraint",
            "-DGetTitleGain=lame_int_GetTitleGain",
            "-Dhas_AVX2=lame_int_has_AVX2",
            "-Dhas_AVX512=lame_int_has_AVX512",
            "-Dhas_NEON=lame_int_has_NEON",
            "-Dhas_SSE2=lame_int_has_SSE2",
            "-Dht=lame_int_ht",
            "-Dhuffman_init=lame_int_huffman_init",
            "-Dinit_bit_stream_w=lame_int_init_bit_stream_w",
            "-Dinit_fft=lame_int_init_fft",
            "-DInitGainAnalysis=lame_int_InitGainAnalysis",
            "-Dinit_log_table=lame_int_init_log_table",
            "-DInitVbrTag=lame_int_InitVbrTag",
            "-Dinit_xrpow_core_init=lame_int_init_xrpow_core_init",
            "-Dinit_xrpow_core_sse=lame_int_init_xrpow_core_sse",
            "-Dipow20=lame_int_ipow20",
            "-Dis_lame_global_flags_valid=lame_int_is_lame_global_flags_valid",
            "-Dis_lame_internal_flags_valid=lame_int_is_lame_internal_flags_valid",
            "-DisResamplingNecessary=lame_int_isResamplingNecessary",
            "-Diteration_init=lame_int_iteration_init",
            "-Dix_max_avx2=lame_int_ix_max_avx2",
            "-Dix_max_sse2=lame_int_ix_max_sse2",
            "-DL3psycho_anal_vbr=lame_int_L3psycho_anal_vbr",
            "-Dlargetbl=lame_int_largetbl",
            "-Dmap2MP3Frequency=lame_int_map2MP3Frequency",
            "-Dmdct_sub48=lame_int_mdct_sub48",
            "-Dmpeg_header_word=lame_int_mpeg_header_word",
            "-DnearestBitrateFullIndex=lame_int_nearestBitrateFullIndex",
            "-Dnoquant_count_bits=lame_int_noquant_count_bits",
            "-Dnr_of_sfb_block=lame_int_nr_of_sfb_block",
            "-Don_pe=lame_int_on_pe",
            "-Dpow20=lame_int_pow20",
            "-Dpow43=lame_int_pow43",
            "-Dpreset_is_known=lame_int_preset_is_known",
            "-Dpretab=lame_int_pretab",
            "-Dpsymodel_init=lame_int_psymodel_init",
            "-DPutVbrTag=lame_int_PutVbrTag",
            "-Dquantize_lines_xrpow_avx2=lame_int_quantize_lines_xrpow_avx2",
            "-Dquantize_lines_xrpow_avx512=lame_int_quantize_lines_xrpow_avx512",
            "-Dquantize_lines_xrpow_sse2=lame_int_quantize_lines_xrpow_sse2",
            "-Dreduce_side=lame_int_reduce_side",
            "-Dresolve_huffman_table=lame_int_resolve_huffman_table",
            "-DResvAdjust=lame_int_ResvAdjust",
            "-DResvFrameBegin=lame_int_ResvFrameBegin",
            "-DResvFrameEnd=lame_int_ResvFrameEnd",
            "-DResvMaxBits=lame_int_ResvMaxBits",
            "-Dscale_bitcount=lame_int_scale_bitcount",
            "-Dscfsi_band=lame_int_scfsi_band",
            "-Dset_frame_pinfo=lame_int_set_frame_pinfo",
            "-DsfBandIndex=lame_int_sfBandIndex",
            "-Dslen1_tab=lame_int_slen1_tab",
            "-Dslen2_tab=lame_int_slen2_tab",
            "-DSmpFrqIndex=lame_int_SmpFrqIndex",
            "-Dt32l=lame_int_t32l",
            "-Dt33l=lame_int_t33l",
            "-Dtable23=lame_int_table23",
            "-Dtable56=lame_int_table56",
            "-DUpdateMusicCRC=lame_int_UpdateMusicCRC",
            "-DVBR_encode_frame=lame_int_VBR_encode_frame",
            "-DVBR_new_iteration_loop=lame_int_VBR_new_iteration_loop",
            "-DVBR_old_iteration_loop=lame_int_VBR_old_iteration_loop",
            "-Dvector_impl_available_list=lame_int_vector_impl_available_list",
            "-Dvector_impl_count=lame_int_vector_impl_count",
            "-Dvector_impl_display=lame_int_vector_impl_display",
            "-Dvector_implementation=lame_int_vector_implementation",
            "-Dvector_impl_from_name=lame_int_vector_impl_from_name",
            "-Dvector_impl_init=lame_int_vector_impl_init",
            "-Dvector_impl_known=lame_int_vector_impl_known",
            "-Dvector_impl_name=lame_int_vector_impl_name",
            "-Dvector_impl_name_at=lame_int_vector_impl_name_at",
            "-Dvector_impl_supported=lame_int_vector_impl_supported",
            "-Dcount_bit_esc_neon=lame_int_count_bit_esc_neon",
        },
        sources              = {
            "*/libmp3lame/VbrTag.c",
            "*/libmp3lame/bitstream.c",
            "*/libmp3lame/encoder.c",
            "*/libmp3lame/fft.c",
            "*/libmp3lame/gain_analysis.c",
            "*/libmp3lame/id3tag.c",
            "*/libmp3lame/lame.c",
            "*/libmp3lame/newmdct.c",
            "*/libmp3lame/presets.c",
            "*/libmp3lame/psymodel.c",
            "*/libmp3lame/quantize.c",
            "*/libmp3lame/quantize_pvt.c",
            "*/libmp3lame/reservoir.c",
            "*/libmp3lame/set_get.c",
            "*/libmp3lame/tables.c",
            "*/libmp3lame/takehiro.c",
            "*/libmp3lame/util.c",
            "*/libmp3lame/vbrquantize.c",
            "*/libmp3lame/version.c",
            "*/libmp3lame/mpglib_interface.c",
            "*/libmp3lame/vector/xmm_quantize_sub.c",
            "*/libmp3lame/vector/xmm_choose_table.c",
            "*/libmp3lame/vector/xmm_quantize_lines.c",
            "*/libmp3lame/vector/xmm_calc_sfb_noise.c",
            "*/libmp3lame/vector/avx2_choose_table.c",
            "*/libmp3lame/vector/avx2_quantize_lines.c",
            "*/libmp3lame/vector/avx512_quantize_lines.c",
            "*/libmp3lame/vector/neon_choose_table.c",
        },
        targets              = { mp3lame = { kind = "lib" } },
        target_cfg           = {
            -- lame_intrin.h names each routine's instruction set only under __GNUC__, which clang does not define for
            -- the MSVC ABI. cl.exe takes the intrinsics without a flag.
            ['cfg(all(windows, arch = "x86_64", not(compiler = "msvc")))'] = {
                flags = {
                    { glob = "*/libmp3lame/vector/avx2_*.c", cflags = { "-mavx2" } },
                    { glob = "*/libmp3lame/vector/avx512_*.c",
                      cflags = { "-mavx512f", "-mavx512vl", "-mavx512bw", "-mavx512dq" } },
                },
            },
        },
        linux                = {
            cflags  = { "-D_GNU_SOURCE" },
            ldflags = { "-lm" },
        },
        macosx               = {
            ldflags = { "-lm" },
        },
        windows              = {
            cflags = { "-D_CRT_SECURE_NO_WARNINGS", "-D_CRT_NONSTDC_NO_WARNINGS" },
        },
    },
}
