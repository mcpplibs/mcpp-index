-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.libsndfile -- libsndfile 1.2.2, reading and writing sampled sound files (LGPL-2.1-or-later).
--
-- FLAC, Ogg, Vorbis and Opus are compat.flac, compat.ogg, compat.vorbis and compat.opus. MPEG audio is off (lame and
-- mpg123 have no package). The codecs that upstream carries itself and that have no package either are built here:
-- GSM 6.10 (libgsm's, TU Berlin), G.72x (Sun) and ALAC (Apple, Apache-2.0). Upstream's shared library exports only
-- sf_* and hides the rest; here every other global name that does not start with psf_ is renamed sf_priv_<name>, so
-- that a static link cannot meet a libgsm or a program's own wav_open.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "libsndfile",
    description = "libsndfile: read and write WAV, AIFF, FLAC, Ogg and other sound files (static)",
    licenses    = { "LGPL-2.1-or-later", "Apache-2.0" },
    repo        = "https://github.com/libsndfile/libsndfile",
    type        = "package",

    xpm = {
        linux = {
            ["1.2.2"] = {
                url = {
                    GLOBAL = "https://github.com/libsndfile/libsndfile/releases/download/1.2.2/libsndfile-1.2.2.tar.xz",
                    CN     = "https://gitcode.com/mcpp-res/libsndfile/releases/download/1.2.2/libsndfile-1.2.2.tar.xz",
                },
                sha256 = "3799ca9924d3125038880367bf1468e53a1b7e3686a934f098b7e1d286cdb80e",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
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
        license_files        = { "*/COPYING", "*/src/GSM610/COPYRIGHT" },
        include_dirs         = { "*/include", "*/src", "mcpp_generated/sndfile" },
        private_include_dirs = { "*/src", "mcpp_generated/sndfile" },
        generated_files      = {
            ["mcpp_generated/sndfile/config.h"] = [==[
/* config.h of libsndfile 1.2.2, written for compat.libsndfile: what upstream's CMake build finds on a little
   endian 64-bit Linux, macOS or Windows, with FLAC, Ogg, Vorbis and Opus and without MPEG (lame, mpg123). */
#ifndef MWRAP_COMPAT_SNDFILE_CONFIG_H
#define MWRAP_COMPAT_SNDFILE_CONFIG_H

#if defined(__GNUC__)
#define COMPILER_IS_GCC 1
#endif
#define CPU_CLIPS_NEGATIVE 0
#define CPU_CLIPS_POSITIVE 0
#define CPU_IS_BIG_ENDIAN 0
#define CPU_IS_LITTLE_ENDIAN 1
#define WORDS_BIGENDIAN 0
#define ENABLE_EXPERIMENTAL_CODE 0
#define HAVE_EXTERNAL_XIPH_LIBS 1
#define HAVE_MPEG 0
#define HAVE_LRINT 1
#define HAVE_LRINTF 1
#define HAVE_STDINT_H 1
#define HAVE_STDBOOL_H 1
#define HAVE_STDLIB_H 1
#define HAVE_STRING_H 1
#define HAVE_SYS_TYPES_H 1
#define HAVE_INTTYPES_H 1
#define HAVE_GMTIME 1
#define HAVE_LOCALTIME 1
#define PACKAGE "libsndfile"
#define PACKAGE_NAME "libsndfile"
#define PACKAGE_VERSION "1.2.2"
#define VERSION "1.2.2"
#define SIZEOF_INT64_T 8

#if defined(_WIN32)
#include <stdint.h>
#define OS_IS_WIN32 1
#define USE_WINDOWS_API 1
#define HAVE_IO_H 1
#define HAVE_SSIZE_T 0
#define ssize_t intptr_t
#define SIZEOF_OFF_T 4
#define SIZEOF_WCHAR_T 2
#else
#define OS_IS_WIN32 0
#define USE_WINDOWS_API 0
#define HAVE_SSIZE_T 1
#define SIZEOF_OFF_T 8
#define SIZEOF_WCHAR_T 4
#define HAVE_UNISTD_H 1
#define HAVE_SYS_TIME_H 1
#define HAVE_SYS_WAIT_H 1
#define HAVE_GMTIME_R 1
#define HAVE_LOCALTIME_R 1
#define HAVE_GETTIMEOFDAY 1
#define HAVE_PIPE 1
#define HAVE_WAITPID 1
#define HAVE_FSYNC 1
#define HAVE_DECL_S_IRGRP 1
#define HAVE_LOCALE_H 1
#define HAVE_SETLOCALE 1
#if defined(__linux__)
#define HAVE_ENDIAN_H 1
#define HAVE_BYTESWAP_H 1
#endif
#endif

#endif
]==],
            -- compat.opus has its headers at the top of its include directory; libopus installs them under opus/.
            ["mcpp_generated/sndfile/opus/opus.h"] = "#include <opus.h>\n",
            ["mcpp_generated/sndfile/opus/opus_multistream.h"] = "#include <opus_multistream.h>\n",
        },
        cflags               = {
            "-DHAVE_CONFIG_H", "-DFLAC__NO_DLL",
            "-Dadpcm_decode=sf_priv_adpcm_decode",
            "-Dadpcm_encode=sf_priv_adpcm_encode",
            "-Daiff_caf_find_channel_layout_tag=sf_priv_aiff_caf_find_channel_layout_tag",
            "-Daiff_caf_of_channel_layout_tag=sf_priv_aiff_caf_of_channel_layout_tag",
            "-Daiff_ima_init=sf_priv_aiff_ima_init",
            "-Daiff_open=sf_priv_aiff_open",
            "-Dalac_decode=sf_priv_alac_decode",
            "-Dalac_decoder_init=sf_priv_alac_decoder_init",
            "-Dalac_encode=sf_priv_alac_encode",
            "-Dalac_encoder_init=sf_priv_alac_encoder_init",
            "-Dalac_get_desc_chunk_items=sf_priv_alac_get_desc_chunk_items",
            "-Dalac_get_magic_cookie=sf_priv_alac_get_magic_cookie",
            "-Dalac_get_magic_cookie_size=sf_priv_alac_get_magic_cookie_size",
            "-Dalac_get_source_format=sf_priv_alac_get_source_format",
            "-Dalac_init=sf_priv_alac_init",
            "-Dalac_set_fastmode=sf_priv_alac_set_fastmode",
            "-Dalaw_init=sf_priv_alaw_init",
            "-Dappend_snprintf=sf_priv_append_snprintf",
            "-Daudio_detect=sf_priv_audio_detect",
            "-Dau_open=sf_priv_au_open",
            "-Davr_open=sf_priv_avr_open",
            "-DBitBufferAdvance=sf_priv_BitBufferAdvance",
            "-DBitBufferByteAlign=sf_priv_BitBufferByteAlign",
            "-DBitBufferGetPosition=sf_priv_BitBufferGetPosition",
            "-DBitBufferInit=sf_priv_BitBufferInit",
            "-DBitBufferPeek=sf_priv_BitBufferPeek",
            "-DBitBufferPeekOne=sf_priv_BitBufferPeekOne",
            "-DBitBufferRead=sf_priv_BitBufferRead",
            "-DBitBufferReadOne=sf_priv_BitBufferReadOne",
            "-DBitBufferReadSmall=sf_priv_BitBufferReadSmall",
            "-DBitBufferReset=sf_priv_BitBufferReset",
            "-DBitBufferRewind=sf_priv_BitBufferRewind",
            "-DBitBufferUnpackBERSize=sf_priv_BitBufferUnpackBERSize",
            "-DBitBufferWrite=sf_priv_BitBufferWrite",
            "-Dbroadcast_var_alloc=sf_priv_broadcast_var_alloc",
            "-Dbroadcast_var_get=sf_priv_broadcast_var_get",
            "-Dbroadcast_var_set=sf_priv_broadcast_var_set",
            "-Dcaf_open=sf_priv_caf_open",
            "-Dcart_var_alloc=sf_priv_cart_var_alloc",
            "-Dcart_var_get=sf_priv_cart_var_get",
            "-Dcart_var_set=sf_priv_cart_var_set",
            "-Dcopy_coefs=sf_priv_copy_coefs",
            "-DcopyPredictorTo20=sf_priv_copyPredictorTo20",
            "-DcopyPredictorTo24=sf_priv_copyPredictorTo24",
            "-DcopyPredictorTo24Shift=sf_priv_copyPredictorTo24Shift",
            "-DcopyPredictorTo32=sf_priv_copyPredictorTo32",
            "-DcopyPredictorTo32Shift=sf_priv_copyPredictorTo32Shift",
            "-Ddither_init=sf_priv_dither_init",
            "-Ddouble64_be_read=sf_priv_double64_be_read",
            "-Ddouble64_be_write=sf_priv_double64_be_write",
            "-Ddouble64_init=sf_priv_double64_init",
            "-Ddouble64_le_read=sf_priv_double64_le_read",
            "-Ddouble64_le_write=sf_priv_double64_le_write",
            "-Ddwd_open=sf_priv_dwd_open",
            "-Ddwvw_init=sf_priv_dwvw_init",
            "-Ddyn_comp=sf_priv_dyn_comp",
            "-Ddyn_decomp=sf_priv_dyn_decomp",
            "-Dflac_init=sf_priv_flac_init",
            "-Dflac_open=sf_priv_flac_open",
            "-Dfloat32_be_read=sf_priv_float32_be_read",
            "-Dfloat32_be_write=sf_priv_float32_be_write",
            "-Dfloat32_init=sf_priv_float32_init",
            "-Dfloat32_le_read=sf_priv_float32_le_read",
            "-Dfloat32_le_write=sf_priv_float32_le_write",
            "-Dg721_decoder=sf_priv_g721_decoder",
            "-Dg721_encoder=sf_priv_g721_encoder",
            "-Dg723_16_decoder=sf_priv_g723_16_decoder",
            "-Dg723_16_encoder=sf_priv_g723_16_encoder",
            "-Dg723_24_decoder=sf_priv_g723_24_decoder",
            "-Dg723_24_encoder=sf_priv_g723_24_encoder",
            "-Dg723_40_decoder=sf_priv_g723_40_decoder",
            "-Dg723_40_encoder=sf_priv_g723_40_encoder",
            "-Dg72x_decode_block=sf_priv_g72x_decode_block",
            "-Dg72x_encode_block=sf_priv_g72x_encode_block",
            "-Dg72x_init=sf_priv_g72x_init",
            "-Dg72x_reader_init=sf_priv_g72x_reader_init",
            "-Dg72x_writer_init=sf_priv_g72x_writer_init",
            "-Dgsm610_init=sf_priv_gsm610_init",
            "-Dgsm_A=sf_priv_gsm_A",
            "-Dgsm_abs=sf_priv_gsm_abs",
            "-Dgsm_add=sf_priv_gsm_add",
            "-Dgsm_asl=sf_priv_gsm_asl",
            "-Dgsm_asr=sf_priv_gsm_asr",
            "-Dgsm_B=sf_priv_gsm_B",
            "-DGsm_Coder=sf_priv_Gsm_Coder",
            "-Dgsm_create=sf_priv_gsm_create",
            "-Dgsm_decode=sf_priv_gsm_decode",
            "-DGsm_Decoder=sf_priv_Gsm_Decoder",
            "-Dgsm_destroy=sf_priv_gsm_destroy",
            "-Dgsm_div=sf_priv_gsm_div",
            "-Dgsm_DLB=sf_priv_gsm_DLB",
            "-Dgsm_encode=sf_priv_gsm_encode",
            "-Dgsm_FAC=sf_priv_gsm_FAC",
            "-Dgsm_H=sf_priv_gsm_H",
            "-Dgsm_init=sf_priv_gsm_init",
            "-Dgsm_INVA=sf_priv_gsm_INVA",
            "-Dgsm_L_add=sf_priv_gsm_L_add",
            "-Dgsm_L_asl=sf_priv_gsm_L_asl",
            "-Dgsm_L_asr=sf_priv_gsm_L_asr",
            "-Dgsm_L_mult=sf_priv_gsm_L_mult",
            "-DGsm_Long_Term_Predictor=sf_priv_Gsm_Long_Term_Predictor",
            "-DGsm_Long_Term_Synthesis_Filtering=sf_priv_Gsm_Long_Term_Synthesis_Filtering",
            "-DGsm_LPC_Analysis=sf_priv_Gsm_LPC_Analysis",
            "-Dgsm_L_sub=sf_priv_gsm_L_sub",
            "-Dgsm_MAC=sf_priv_gsm_MAC",
            "-Dgsm_MIC=sf_priv_gsm_MIC",
            "-Dgsm_mult=sf_priv_gsm_mult",
            "-Dgsm_mult_r=sf_priv_gsm_mult_r",
            "-Dgsm_norm=sf_priv_gsm_norm",
            "-Dgsm_NRFAC=sf_priv_gsm_NRFAC",
            "-Dgsm_option=sf_priv_gsm_option",
            "-DGsm_Preprocess=sf_priv_Gsm_Preprocess",
            "-Dgsm_QLB=sf_priv_gsm_QLB",
            "-DGsm_RPE_Decoding=sf_priv_Gsm_RPE_Decoding",
            "-DGsm_RPE_Encoding=sf_priv_Gsm_RPE_Encoding",
            "-DGsm_Short_Term_Analysis_Filter=sf_priv_Gsm_Short_Term_Analysis_Filter",
            "-DGsm_Short_Term_Synthesis_Filter=sf_priv_Gsm_Short_Term_Synthesis_Filter",
            "-Dgsm_sub=sf_priv_gsm_sub",
            "-Dhtk_open=sf_priv_htk_open",
            "-Did3_lookup_v1_genre=sf_priv_id3_lookup_v1_genre",
            "-Did3_process_v2_genre=sf_priv_id3_process_v2_genre",
            "-Did3_skip=sf_priv_id3_skip",
            "-Dima_oki_adpcm_decode_block=sf_priv_ima_oki_adpcm_decode_block",
            "-Dima_oki_adpcm_encode_block=sf_priv_ima_oki_adpcm_encode_block",
            "-Dima_oki_adpcm_init=sf_priv_ima_oki_adpcm_init",
            "-Dinit_coefs=sf_priv_init_coefs",
            "-Dinterleave_init=sf_priv_interleave_init",
            "-Dircam_open=sf_priv_ircam_open",
            "-DkALACEncoderMagic=sf_priv_kALACEncoderMagic",
            "-DkDefaultMixBits=sf_priv_kDefaultMixBits",
            "-DkDefaultMixRes=sf_priv_kDefaultMixRes",
            "-DkDefaultNumUV=sf_priv_kDefaultNumUV",
            "-DkMaxBitDepth=sf_priv_kMaxBitDepth",
            "-DkMaxRes=sf_priv_kMaxRes",
            "-DkMaxSampleSize=sf_priv_kMaxSampleSize",
            "-DkMaxUV=sf_priv_kMaxUV",
            "-DkMinUV=sf_priv_kMinUV",
            "-Dmacos_guess_file_type=sf_priv_macos_guess_file_type",
            "-Dmat4_open=sf_priv_mat4_open",
            "-Dmat5_open=sf_priv_mat5_open",
            "-Dmix16=sf_priv_mix16",
            "-Dmix20=sf_priv_mix20",
            "-Dmix24=sf_priv_mix24",
            "-Dmix32=sf_priv_mix32",
            "-Dmpc2k_open=sf_priv_mpc2k_open",
            "-Dmpeg_decoder_init=sf_priv_mpeg_decoder_init",
            "-Dmpeg_init=sf_priv_mpeg_init",
            "-Dmpeg_l3_encoder_init=sf_priv_mpeg_l3_encoder_init",
            "-Dmpeg_open=sf_priv_mpeg_open",
            "-Dnist_open=sf_priv_nist_open",
            "-Dnms_adpcm_init=sf_priv_nms_adpcm_init",
            "-Dogg_open=sf_priv_ogg_open",
            "-Dogg_opus_open=sf_priv_ogg_opus_open",
            "-Dogg_pcm_open=sf_priv_ogg_pcm_open",
            "-Dogg_read_first_page=sf_priv_ogg_read_first_page",
            "-Dogg_speex_open=sf_priv_ogg_speex_open",
            "-Dogg_stream_next_page=sf_priv_ogg_stream_next_page",
            "-Dogg_stream_seek_page_search=sf_priv_ogg_stream_seek_page_search",
            "-Dogg_stream_unpack_page=sf_priv_ogg_stream_unpack_page",
            "-Dogg_sync_fseek=sf_priv_ogg_sync_fseek",
            "-Dogg_sync_ftell=sf_priv_ogg_sync_ftell",
            "-Dogg_sync_last_page_before=sf_priv_ogg_sync_last_page_before",
            "-Dogg_sync_next_page=sf_priv_ogg_sync_next_page",
            "-Dogg_vorbis_open=sf_priv_ogg_vorbis_open",
            "-Dogg_write_page=sf_priv_ogg_write_page",
            "-Dpaf_open=sf_priv_paf_open",
            "-Dpc_block=sf_priv_pc_block",
            "-Dpcm_init=sf_priv_pcm_init",
            "-Dpredictor_pole=sf_priv_predictor_pole",
            "-Dpredictor_zero=sf_priv_predictor_zero",
            "-Dprivate_init_state=sf_priv_private_init_state",
            "-Dpvf_open=sf_priv_pvf_open",
            "-Dquantize=sf_priv_quantize",
            "-Draw_open=sf_priv_raw_open",
            "-Dreconstruct=sf_priv_reconstruct",
            "-Drf64_open=sf_priv_rf64_open",
            "-Drx2_open=sf_priv_rx2_open",
            "-Ds_bitwidth_to_subformat=sf_priv_s_bitwidth_to_subformat",
            "-Dsd2_open=sf_priv_sd2_open",
            "-Dsds_open=sf_priv_sds_open",
            "-Dset_ag_params=sf_priv_set_ag_params",
            "-Dset_standard_ag_params=sf_priv_set_standard_ag_params",
            "-Dstep_size=sf_priv_step_size",
            "-Dstr_of_endianness=sf_priv_str_of_endianness",
            "-Dstr_of_major_format=sf_priv_str_of_major_format",
            "-Dstr_of_minor_format=sf_priv_str_of_minor_format",
            "-Dstr_of_open_mode=sf_priv_str_of_open_mode",
            "-Dsubformat_to_bytewidth=sf_priv_subformat_to_bytewidth",
            "-Dsvx_open=sf_priv_svx_open",
            "-Dtxw_open=sf_priv_txw_open",
            "-Du_bitwidth_to_subformat=sf_priv_u_bitwidth_to_subformat",
            "-Dulaw_init=sf_priv_ulaw_init",
            "-Dunmix16=sf_priv_unmix16",
            "-Dunmix20=sf_priv_unmix20",
            "-Dunmix24=sf_priv_unmix24",
            "-Dunmix32=sf_priv_unmix32",
            "-Dunpc_block=sf_priv_unpc_block",
            "-Dupdate=sf_priv_update",
            "-Dvoc_open=sf_priv_voc_open",
            "-Dvorbiscomment_read_tags=sf_priv_vorbiscomment_read_tags",
            "-Dvorbiscomment_write_tags=sf_priv_vorbiscomment_write_tags",
            "-Dvox_adpcm_init=sf_priv_vox_adpcm_init",
            "-Dw64_open=sf_priv_w64_open",
            "-Dwavlike_analyze=sf_priv_wavlike_analyze",
            "-Dwavlike_format_str=sf_priv_wavlike_format_str",
            "-Dwavlike_gen_channel_mask=sf_priv_wavlike_gen_channel_mask",
            "-Dwavlike_ima_init=sf_priv_wavlike_ima_init",
            "-Dwavlike_msadpcm_init=sf_priv_wavlike_msadpcm_init",
            "-Dwavlike_msadpcm_write_adapt_coeffs=sf_priv_wavlike_msadpcm_write_adapt_coeffs",
            "-Dwavlike_read_bext_chunk=sf_priv_wavlike_read_bext_chunk",
            "-Dwavlike_read_cart_chunk=sf_priv_wavlike_read_cart_chunk",
            "-Dwavlike_read_fmt_chunk=sf_priv_wavlike_read_fmt_chunk",
            "-Dwavlike_read_peak_chunk=sf_priv_wavlike_read_peak_chunk",
            "-Dwavlike_srate2blocksize=sf_priv_wavlike_srate2blocksize",
            "-Dwavlike_subchunk_parse=sf_priv_wavlike_subchunk_parse",
            "-Dwavlike_write_bext_chunk=sf_priv_wavlike_write_bext_chunk",
            "-Dwavlike_write_cart_chunk=sf_priv_wavlike_write_cart_chunk",
            "-Dwavlike_write_custom_chunks=sf_priv_wavlike_write_custom_chunks",
            "-Dwavlike_write_guid=sf_priv_wavlike_write_guid",
            "-Dwavlike_write_peak_chunk=sf_priv_wavlike_write_peak_chunk",
            "-Dwavlike_write_strings=sf_priv_wavlike_write_strings",
            "-Dwav_open=sf_priv_wav_open",
            "-Dwve_open=sf_priv_wve_open",
            "-Dxi_open=sf_priv_xi_open",
        },
        sources              = {
            "*/src/sndfile.c",
            "*/src/aiff.c",
            "*/src/au.c",
            "*/src/avr.c",
            "*/src/caf.c",
            "*/src/dwd.c",
            "*/src/flac.c",
            "*/src/g72x.c",
            "*/src/htk.c",
            "*/src/ircam.c",
            "*/src/macos.c",
            "*/src/mat4.c",
            "*/src/mat5.c",
            "*/src/nist.c",
            "*/src/paf.c",
            "*/src/pvf.c",
            "*/src/raw.c",
            "*/src/rx2.c",
            "*/src/sd2.c",
            "*/src/sds.c",
            "*/src/svx.c",
            "*/src/txw.c",
            "*/src/voc.c",
            "*/src/wve.c",
            "*/src/w64.c",
            "*/src/wavlike.c",
            "*/src/wav.c",
            "*/src/xi.c",
            "*/src/mpc2k.c",
            "*/src/rf64.c",
            "*/src/ogg.c",
            "*/src/ogg_vorbis.c",
            "*/src/ogg_speex.c",
            "*/src/ogg_pcm.c",
            "*/src/ogg_opus.c",
            "*/src/ogg_vcomment.c",
            "*/src/mpeg.c",
            "*/src/common.c",
            "*/src/file_io.c",
            "*/src/command.c",
            "*/src/pcm.c",
            "*/src/ulaw.c",
            "*/src/alaw.c",
            "*/src/float32.c",
            "*/src/double64.c",
            "*/src/ima_adpcm.c",
            "*/src/ms_adpcm.c",
            "*/src/gsm610.c",
            "*/src/dwvw.c",
            "*/src/vox_adpcm.c",
            "*/src/interleave.c",
            "*/src/strings.c",
            "*/src/dither.c",
            "*/src/cart.c",
            "*/src/broadcast.c",
            "*/src/audio_detect.c",
            "*/src/ima_oki_adpcm.c",
            "*/src/alac.c",
            "*/src/chunk.c",
            "*/src/chanmap.c",
            "*/src/windows.c",
            "*/src/id3.c",
            "*/src/nms_adpcm.c",
            "*/src/mpeg_decode.c",
            "*/src/mpeg_l3_encode.c",
            "*/src/GSM610/add.c",
            "*/src/GSM610/code.c",
            "*/src/GSM610/decode.c",
            "*/src/GSM610/gsm_create.c",
            "*/src/GSM610/gsm_decode.c",
            "*/src/GSM610/gsm_destroy.c",
            "*/src/GSM610/gsm_encode.c",
            "*/src/GSM610/gsm_option.c",
            "*/src/GSM610/long_term.c",
            "*/src/GSM610/lpc.c",
            "*/src/GSM610/preprocess.c",
            "*/src/GSM610/rpe.c",
            "*/src/GSM610/short_term.c",
            "*/src/GSM610/table.c",
            "*/src/G72x/g721.c",
            "*/src/G72x/g723_16.c",
            "*/src/G72x/g723_24.c",
            "*/src/G72x/g723_40.c",
            "*/src/G72x/g72x.c",
            "*/src/ALAC/ALACBitUtilities.c",
            "*/src/ALAC/ag_dec.c",
            "*/src/ALAC/ag_enc.c",
            "*/src/ALAC/dp_dec.c",
            "*/src/ALAC/dp_enc.c",
            "*/src/ALAC/matrix_dec.c",
            "*/src/ALAC/matrix_enc.c",
            "*/src/ALAC/alac_decoder.c",
            "*/src/ALAC/alac_encoder.c",
        },
        linux                = { cflags = { "-D_GNU_SOURCE", "-D_FILE_OFFSET_BITS=64" }, ldflags = { "-lm" } },
        windows              = { cflags = { "-D_CRT_SECURE_NO_WARNINGS" } },
        target_cfg           = { ['cfg(compiler = "msvc")'] = { cflags = { "/std:c17" } } },
        targets              = { sndfile = { kind = "lib" } },
        deps                 = {
            ["compat.flac"] = "^1.5.0", ["compat.ogg"] = "^1.3.6", ["compat.vorbis"] = "^1.3.7",
            ["compat.opus"] = "^1.6.1",
        },
    },
}
