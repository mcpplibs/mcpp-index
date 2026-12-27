-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- compat.c-blosc2 — C-Blosc2 3.10.1 (BSD-3-Clause), the static library of blosc/CMakeLists.txt with the built-in
-- codec and filter plugins. zlib, Zstandard and LZ4 are the compat packages, not copies. Left out: the ZFP codec
-- (zfp is not in the collection) and plugins/codecs/ndlz/xxhash.c (the plugin's own files inline xxHash with
-- XXH_INLINE_ALL, so that copy would only define xxHash's global names a second time).
--
-- SIMD follows upstream: on x86_64 the SSE2, SSSE3, AVX2 and AVX-512 files each get their own flag and are picked
-- at run time; on aarch64 the NEON files (not with cl.exe, for which upstream builds none).
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "c-blosc2",
    description = "C-Blosc2, a compressor of binary data in chunks with shuffle filters (static)",
    licenses    = { "BSD-3-Clause" },
    repo        = "https://github.com/Blosc/c-blosc2",
    type        = "package",

    xpm = {
        linux = {
            ["3.10.1"] = {
                url    = {
                    GLOBAL = "https://github.com/Blosc/c-blosc2/archive/refs/tags/v3.10.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/c-blosc2/releases/download/3.10.1/c-blosc2-3.10.1.tar.gz",
                },
                sha256 = "55af78db91041c73c464d9c21ff9691532bbdce2f6b67f81f224aef06806c27b",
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
        c_standard      = "c11",
        license_files   = { "*/LICENSE.txt", "*/LICENSES/BITSHUFFLE.txt", "*/LICENSES/FASTLZ.txt" },
        -- blosc/ is where the plugins find the library's internal headers, as with upstream's build.
        include_dirs    = { "*/include", "mcpp_generated/config", "*/blosc" },
        private_include_dirs = { "mcpp_generated/config", "*/blosc" },
        generated_files = {
            ["mcpp_generated/config/config.h"] = [==[
#ifndef _CONFIGURATION_HEADER_GUARD_H_
#define _CONFIGURATION_HEADER_GUARD_H_
#define HAVE_ZLIB 1
#define HAVE_ZSTD 1
#define HAVE_PLUGINS 1
#endif
]==],
            -- The library's internal functions have external linkage and names such as fastcopy, simd_load or
            -- frame_new; each gets the prefix blosc2_x_, so that no other library's name meets it. Every global
            -- the objects define that does not start with blosc or b2nd is here, except register_codecs,
            -- register_filters and register_tuners, which the public registry headers declare.
            ["mcpp_generated/config/mcpp_blosc2_names.h"] = [==[
#define append_frame_to_file blosc2_x_append_frame_to_file
#define array_new blosc2_x_array_new
#define array_without_schunk blosc2_x_array_without_schunk
#define bitshuffle blosc2_x_bitshuffle
#define bitunshuffle blosc2_x_bitunshuffle
#define blizz_choose_shuffle blosc2_x_blizz_choose_shuffle
#define blizz_compress blosc2_x_blizz_compress
#define blizz_decode_payload blosc2_x_blizz_decode_payload
#define blizz_decompress blosc2_x_blizz_decompress
#define blizz_skip_bitshuffle blosc2_x_blizz_skip_bitshuffle
#define bshuf_copy blosc2_x_bshuf_copy
#define bshuf_shuffle_bit_eightelem_AVX blosc2_x_bshuf_shuffle_bit_eightelem_AVX
#define bshuf_shuffle_bit_eightelem_AVX512 blosc2_x_bshuf_shuffle_bit_eightelem_AVX512
#define bshuf_shuffle_bit_eightelem_NEON blosc2_x_bshuf_shuffle_bit_eightelem_NEON
#define bshuf_shuffle_bit_eightelem_SSE blosc2_x_bshuf_shuffle_bit_eightelem_SSE
#define bshuf_shuffle_bit_eightelem_scal blosc2_x_bshuf_shuffle_bit_eightelem_scal
#define bshuf_trans_bit_byte_AVX blosc2_x_bshuf_trans_bit_byte_AVX
#define bshuf_trans_bit_byte_AVX512 blosc2_x_bshuf_trans_bit_byte_AVX512
#define bshuf_trans_bit_byte_NEON blosc2_x_bshuf_trans_bit_byte_NEON
#define bshuf_trans_bit_byte_SSE blosc2_x_bshuf_trans_bit_byte_SSE
#define bshuf_trans_bit_byte_remainder blosc2_x_bshuf_trans_bit_byte_remainder
#define bshuf_trans_bit_byte_scal blosc2_x_bshuf_trans_bit_byte_scal
#define bshuf_trans_bit_elem_AVX blosc2_x_bshuf_trans_bit_elem_AVX
#define bshuf_trans_bit_elem_AVX512 blosc2_x_bshuf_trans_bit_elem_AVX512
#define bshuf_trans_bit_elem_NEON blosc2_x_bshuf_trans_bit_elem_NEON
#define bshuf_trans_bit_elem_SSE blosc2_x_bshuf_trans_bit_elem_SSE
#define bshuf_trans_bit_elem_scal blosc2_x_bshuf_trans_bit_elem_scal
#define bshuf_trans_bitrow_eight blosc2_x_bshuf_trans_bitrow_eight
#define bshuf_trans_byte_bitrow_AVX blosc2_x_bshuf_trans_byte_bitrow_AVX
#define bshuf_trans_byte_bitrow_NEON blosc2_x_bshuf_trans_byte_bitrow_NEON
#define bshuf_trans_byte_bitrow_SSE blosc2_x_bshuf_trans_byte_bitrow_SSE
#define bshuf_trans_byte_bitrow_scal blosc2_x_bshuf_trans_byte_bitrow_scal
#define bshuf_trans_byte_elem_NEON blosc2_x_bshuf_trans_byte_elem_NEON
#define bshuf_trans_byte_elem_NEON_16 blosc2_x_bshuf_trans_byte_elem_NEON_16
#define bshuf_trans_byte_elem_NEON_32 blosc2_x_bshuf_trans_byte_elem_NEON_32
#define bshuf_trans_byte_elem_NEON_64 blosc2_x_bshuf_trans_byte_elem_NEON_64
#define bshuf_trans_byte_elem_SSE blosc2_x_bshuf_trans_byte_elem_SSE
#define bshuf_trans_byte_elem_SSE_16 blosc2_x_bshuf_trans_byte_elem_SSE_16
#define bshuf_trans_byte_elem_SSE_32 blosc2_x_bshuf_trans_byte_elem_SSE_32
#define bshuf_trans_byte_elem_SSE_64 blosc2_x_bshuf_trans_byte_elem_SSE_64
#define bshuf_trans_byte_elem_remainder blosc2_x_bshuf_trans_byte_elem_remainder
#define bshuf_trans_byte_elem_scal blosc2_x_bshuf_trans_byte_elem_scal
#define bshuf_trans_elem blosc2_x_bshuf_trans_elem
#define bshuf_untrans_bit_byte_SSE blosc2_x_bshuf_untrans_bit_byte_SSE
#define bshuf_untrans_bit_elem_AVX blosc2_x_bshuf_untrans_bit_elem_AVX
#define bshuf_untrans_bit_elem_AVX512 blosc2_x_bshuf_untrans_bit_elem_AVX512
#define bshuf_untrans_bit_elem_NEON blosc2_x_bshuf_untrans_bit_elem_NEON
#define bshuf_untrans_bit_elem_SSE blosc2_x_bshuf_untrans_bit_elem_SSE
#define bshuf_untrans_bit_elem_scal blosc2_x_bshuf_untrans_bit_elem_scal
#define build_filters blosc2_x_build_filters
#define bytedelta_backward blosc2_x_bytedelta_backward
#define bytedelta_backward_buggy blosc2_x_bytedelta_backward_buggy
#define bytedelta_forward blosc2_x_bytedelta_forward
#define bytedelta_forward_buggy blosc2_x_bytedelta_forward_buggy
#define compare_selection blosc2_x_compare_selection
#define copy_block_buffer_data blosc2_x_copy_block_buffer_data
#define copy_match blosc2_x_copy_match
#define delta_decoder blosc2_x_delta_decoder
#define delta_encoder blosc2_x_delta_encoder
#define do_nothing blosc2_x_do_nothing
#define extend_shape blosc2_x_extend_shape
#define fastcopy blosc2_x_fastcopy
#define fill_codec blosc2_x_fill_codec
#define fill_filter blosc2_x_fill_filter
#define fill_tuner blosc2_x_fill_tuner
#define frame_append_chunk blosc2_x_frame_append_chunk
#define frame_avoid_cframe_free blosc2_x_frame_avoid_cframe_free
#define frame_begin_updates blosc2_x_frame_begin_updates
#define frame_check_stale blosc2_x_frame_check_stale
#define frame_decompress_chunk blosc2_x_frame_decompress_chunk
#define frame_delete_chunk blosc2_x_frame_delete_chunk
#define frame_end_updates blosc2_x_frame_end_updates
#define frame_fill_alloc blosc2_x_frame_fill_alloc
#define frame_fill_from_schunk blosc2_x_frame_fill_from_schunk
#define frame_fill_special blosc2_x_frame_fill_special
#define frame_flush blosc2_x_frame_flush
#define frame_free blosc2_x_frame_free
#define frame_from_cframe blosc2_x_frame_from_cframe
#define frame_from_file_offset blosc2_x_frame_from_file_offset
#define frame_from_schunk blosc2_x_frame_from_schunk
#define frame_get_chunk blosc2_x_frame_get_chunk
#define frame_get_chunk_header blosc2_x_frame_get_chunk_header
#define frame_get_chunk_ranges blosc2_x_frame_get_chunk_ranges
#define frame_get_chunks_special blosc2_x_frame_get_chunks_special
#define frame_get_lazychunk blosc2_x_frame_get_lazychunk
#define frame_get_metalayers blosc2_x_frame_get_metalayers
#define frame_get_vlmetalayers blosc2_x_frame_get_vlmetalayers
#define frame_insert_chunk blosc2_x_frame_insert_chunk
#define frame_lock blosc2_x_frame_lock
#define frame_locking_requested blosc2_x_frame_locking_requested
#define frame_move_range blosc2_x_frame_move_range
#define frame_new blosc2_x_frame_new
#define frame_reader_acquire blosc2_x_frame_reader_acquire
#define frame_reader_invalidate blosc2_x_frame_reader_invalidate
#define frame_reader_release blosc2_x_frame_reader_release
#define frame_reader_revalidate blosc2_x_frame_reader_revalidate
#define frame_reorder_offsets blosc2_x_frame_reorder_offsets
#define frame_set_locking blosc2_x_frame_set_locking
#define frame_special_chunk blosc2_x_frame_special_chunk
#define frame_to_file blosc2_x_frame_to_file
#define frame_to_schunk blosc2_x_frame_to_schunk
#define frame_unlock blosc2_x_frame_unlock
#define frame_update_chunk blosc2_x_frame_update_chunk
#define frame_update_header blosc2_x_frame_update_header
#define frame_update_trailer blosc2_x_frame_update_trailer
#define frame_writer_acquire blosc2_x_frame_writer_acquire
#define frame_writer_close blosc2_x_frame_writer_close
#define frame_writer_release blosc2_x_frame_writer_release
#define free_thread_context blosc2_x_free_thread_context
#define g_codecs blosc2_x_g_codecs
#define g_ncodecs blosc2_x_g_ncodecs
#define g_ntuners blosc2_x_g_ntuners
#define g_tuners blosc2_x_g_tuners
#define get_coffset blosc2_x_get_coffset
#define get_coffsets blosc2_x_get_coffsets
#define get_header_info blosc2_x_get_header_info
#define get_match blosc2_x_get_match
#define get_new_storage blosc2_x_get_new_storage
#define get_set_slice blosc2_x_get_set_slice
#define get_trailer_offset blosc2_x_get_trailer_offset
#define int_trunc_backward blosc2_x_int_trunc_backward
#define int_trunc_forward blosc2_x_int_trunc_forward
#define is_bshuf_AVX blosc2_x_is_bshuf_AVX
#define is_bshuf_AVX512 blosc2_x_is_bshuf_AVX512
#define is_bshuf_SSE blosc2_x_is_bshuf_SSE
#define is_shuffle_avx2 blosc2_x_is_shuffle_avx2
#define is_shuffle_sse2 blosc2_x_is_shuffle_sse2
#define iter_block_copy blosc2_x_iter_block_copy
#define iter_block_maskout blosc2_x_iter_block_maskout
#define iter_chunk blosc2_x_iter_chunk
#define last_filter blosc2_x_last_filter
#define metalayer_flush blosc2_x_metalayer_flush
#define move_byte_mask_neon blosc2_x_move_byte_mask_neon
#define ndcell_backward blosc2_x_ndcell_backward
#define ndcell_forward blosc2_x_ndcell_forward
#define ndlz4_compress blosc2_x_ndlz4_compress
#define ndlz4_decompress blosc2_x_ndlz4_decompress
#define ndlz8_compress blosc2_x_ndlz8_compress
#define ndlz8_decompress blosc2_x_ndlz8_decompress
#define ndlz_compress blosc2_x_ndlz_compress
#define ndlz_decompress blosc2_x_ndlz_decompress
#define ndmean_backward blosc2_x_ndmean_backward
#define ndmean_forward blosc2_x_ndmean_forward
#define new_header_frame blosc2_x_new_header_frame
#define next_filter blosc2_x_next_filter
#define nf12_decode blosc2_x_nf12_decode
#define nf12_encode blosc2_x_nf12_encode
#define orthogonal_selection blosc2_x_orthogonal_selection
#define pipeline_backward blosc2_x_pipeline_backward
#define pipeline_forward blosc2_x_pipeline_forward
#define prefetch_applies blosc2_x_prefetch_applies
#define prefetch_batch_free blosc2_x_prefetch_batch_free
#define prefetch_batch_new blosc2_x_prefetch_batch_new
#define prefetch_batch_wait blosc2_x_prefetch_batch_wait
#define prefetch_destroy blosc2_x_prefetch_destroy
#define prefetch_open_hint blosc2_x_prefetch_open_hint
#define prefetch_set_populate blosc2_x_prefetch_set_populate
#define read_chunk_header blosc2_x_read_chunk_header
#define register_codec_private blosc2_x_register_codec_private
#define register_filter_private blosc2_x_register_filter_private
#define register_tuner_private blosc2_x_register_tuner_private
#define schunk_copy_as_stored blosc2_x_schunk_copy_as_stored
#define schunk_copy_vlmetalayers blosc2_x_schunk_copy_vlmetalayers
#define schunk_decompress_masked blosc2_x_schunk_decompress_masked
#define schunk_free_metalayers blosc2_x_schunk_free_metalayers
#define schunk_free_vlmetalayers blosc2_x_schunk_free_vlmetalayers
#define schunk_get_slice_nchunks blosc2_x_schunk_get_slice_nchunks
#define schunk_scratch_malloc blosc2_x_schunk_scratch_malloc
#define schunk_update_chunk_lent blosc2_x_schunk_update_chunk_lent
#define sframe_create_chunk blosc2_x_sframe_create_chunk
#define sframe_delete_chunk blosc2_x_sframe_delete_chunk
#define sframe_get_chunk blosc2_x_sframe_get_chunk
#define sframe_open_chunk blosc2_x_sframe_open_chunk
#define sframe_open_index blosc2_x_sframe_open_index
#define shrink_shape blosc2_x_shrink_shape
#define shuffle_avx2 blosc2_x_shuffle_avx2
#define shuffle_bytedelta_available blosc2_x_shuffle_bytedelta_available
#define shuffle_bytedelta_avx2_backward blosc2_x_shuffle_bytedelta_avx2_backward
#define shuffle_bytedelta_avx2_forward blosc2_x_shuffle_bytedelta_avx2_forward
#define shuffle_bytedelta_backward blosc2_x_shuffle_bytedelta_backward
#define shuffle_bytedelta_forward blosc2_x_shuffle_bytedelta_forward
#define shuffle_bytedelta_neon_backward blosc2_x_shuffle_bytedelta_neon_backward
#define shuffle_bytedelta_neon_forward blosc2_x_shuffle_bytedelta_neon_forward
#define shuffle_bytedelta_ssse3_backward blosc2_x_shuffle_bytedelta_ssse3_backward
#define shuffle_bytedelta_ssse3_forward blosc2_x_shuffle_bytedelta_ssse3_forward
#define shuffle_generic blosc2_x_shuffle_generic
#define shuffle_neon blosc2_x_shuffle_neon
#define shuffle_sse2 blosc2_x_shuffle_sse2
#define simd_add blosc2_x_simd_add
#define simd_concat blosc2_x_simd_concat
#define simd_duplane15 blosc2_x_simd_duplane15
#define simd_get_last blosc2_x_simd_get_last
#define simd_load blosc2_x_simd_load
#define simd_prefix_sum blosc2_x_simd_prefix_sum
#define simd_set1 blosc2_x_simd_set1
#define simd_store blosc2_x_simd_store
#define simd_sub blosc2_x_simd_sub
#define simd_zero blosc2_x_simd_zero
#define sort_offset blosc2_x_sort_offset
#define split_block blosc2_x_split_block
#define truncate_precision blosc2_x_truncate_precision
#define truncate_precision32 blosc2_x_truncate_precision32
#define truncate_precision64 blosc2_x_truncate_precision64
#define truncate_uint16 blosc2_x_truncate_uint16
#define truncate_uint32 blosc2_x_truncate_uint32
#define truncate_uint64 blosc2_x_truncate_uint64
#define truncate_uint8 blosc2_x_truncate_uint8
#define unshuffle_avx2 blosc2_x_unshuffle_avx2
#define unshuffle_generic blosc2_x_unshuffle_generic
#define unshuffle_neon blosc2_x_unshuffle_neon
#define unshuffle_sse2 blosc2_x_unshuffle_sse2
#define update_frame_len blosc2_x_update_frame_len
#define update_schunk_properties blosc2_x_update_schunk_properties
#define update_shape blosc2_x_update_shape
#define view_new blosc2_x_view_new
#define vlmetalayer_flush blosc2_x_vlmetalayer_flush
]==],
        },
        cflags          = { "-DUSING_CMAKE", "-DBUILD_STATIC", "-DBLOSC_FUSED_SHUFFLE_BYTEDELTA",
                            "-DSHUFFLE_BYTEDELTA_NEON_ENABLED" },
        sources         = {
            "*/blosc/blosc2.c",
            "*/blosc/blizz.c",
            "*/blosc/blizz-nf12.c",
            "*/blosc/bytedelta.c",
            "*/blosc/blosclz.c",
            "*/blosc/fastcopy.c",
            "*/blosc/schunk.c",
            "*/blosc/frame.c",
            "*/blosc/prefetch.c",
            "*/blosc/stune.c",
            "*/blosc/delta.c",
            "*/blosc/shuffle.c",
            "*/blosc/shuffle-generic.c",
            "*/blosc/bitshuffle-generic.c",
            "*/blosc/trunc-prec.c",
            "*/blosc/timestamp.c",
            "*/blosc/sframe.c",
            "*/blosc/directories.c",
            "*/blosc/blosc2-stdio.c",
            "*/blosc/b2nd.c",
            "*/blosc/b2nd_utils.c",
            "*/plugins/codecs/codecs-registry.c",
            "*/plugins/codecs/ndlz/ndlz.c",
            "*/plugins/codecs/ndlz/ndlz4x4.c",
            "*/plugins/codecs/ndlz/ndlz8x8.c",
            "*/plugins/filters/filters-registry.c",
            "*/plugins/filters/ndcell/ndcell.c",
            "*/plugins/filters/ndmean/ndmean.c",
            "*/plugins/filters/int_trunc/int_trunc.c",
            "*/plugins/tuners/tuners-registry.c",
        },
        targets         = { ["blosc2"] = { kind = "lib" } },
        deps            = {
            ["compat.lz4"]  = "^1.10.0",
            ["compat.zlib"] = "^1.3.2",
            ["compat.zstd"] = "^1.5.7",
        },
        linux           = {
            cflags  = { "-D_GNU_SOURCE", "-pthread" },
            ldflags = { "-pthread", "-ldl", "-lm" },
        },
        windows         = {
            sources = { "*/blosc/win32/threading.c" },
            cflags  = { "-D_CRT_SECURE_NO_WARNINGS" },
        },
        target_cfg      = {
            ['cfg(arch = "x86_64")'] = {
                cflags  = { "-DSHUFFLE_SSE2_ENABLED", "-DSHUFFLE_AVX2_ENABLED", "-DSHUFFLE_AVX512_ENABLED",
                            "-DSHUFFLE_BYTEDELTA_AVX2_ENABLED", "-DBLOSCLZ_AVX2_ENABLED" },
                sources = {
                    "*/blosc/shuffle-sse2.c",
                    "*/blosc/bitshuffle-sse2.c",
                    "*/blosc/shuffle-avx2.c",
                    "*/blosc/bitshuffle-avx2.c",
                    "*/blosc/shuffle-bytedelta-avx2.c",
                    "*/blosc/blosclz-avx2.c",
                    "*/blosc/bitshuffle-avx512.c",
                },
            },
            ['cfg(all(arch = "x86_64", not(compiler = "msvc")))'] = {
                -- cl.exe has no SSSE3 switch and upstream builds no SSSE3 pair with it.
                cflags  = { "-DSHUFFLE_BYTEDELTA_SSSE3_ENABLED", "-DHAVE_SSSE3=1" },
                sources = { "*/blosc/shuffle-bytedelta-ssse3.c" },
                flags   = {
                    { glob = "*/blosc/bytedelta.c", cflags = { "-mssse3" } },
                    { glob = "*/blosc/shuffle-bytedelta-ssse3.c", cflags = { "-mssse3" } },
                    { glob = "*/blosc/shuffle-avx2.c", cflags = { "-mavx2" } },
                    { glob = "*/blosc/bitshuffle-avx2.c", cflags = { "-mavx2" } },
                    { glob = "*/blosc/shuffle-bytedelta-avx2.c", cflags = { "-mavx2" } },
                    { glob = "*/blosc/blosclz-avx2.c", cflags = { "-mavx2" } },
                    { glob = "*/blosc/bitshuffle-avx512.c", cflags = { "-mavx512f", "-mavx512bw" } },
                },
            },
            ['cfg(all(arch = "x86_64", compiler = "msvc"))'] = {
                flags = {
                    { glob = "*/blosc/shuffle-avx2.c", cflags = { "/arch:AVX2" } },
                    { glob = "*/blosc/bitshuffle-avx2.c", cflags = { "/arch:AVX2" } },
                    { glob = "*/blosc/shuffle-bytedelta-avx2.c", cflags = { "/arch:AVX2" } },
                    { glob = "*/blosc/blosclz-avx2.c", cflags = { "/arch:AVX2" } },
                    { glob = "*/blosc/bitshuffle-avx512.c", cflags = { "/arch:AVX512" } },
                },
            },
            ['cfg(all(arch = "aarch64", not(compiler = "msvc")))'] = {
                cflags  = { "-DSHUFFLE_NEON_ENABLED", "-DBITSHUFFLE_NEON_ENABLED" },
                sources = { "*/blosc/shuffle-neon.c", "*/blosc/bitshuffle-neon.c" },
                flags   = {
                    { glob = "*/blosc/shuffle-neon.c", cflags = { "-flax-vector-conversions" } },
                    { glob = "*/blosc/bitshuffle-neon.c", cflags = { "-flax-vector-conversions" } },
                },
            },
            ['cfg(compiler = "msvc")'] = { cflags = { "/std:c17", "/FImcpp_blosc2_names.h" } },
            ['cfg(not(compiler = "msvc"))'] = { cflags = { "-include", "mcpp_blosc2_names.h" } },
        },
    },
}
