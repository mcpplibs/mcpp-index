-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- compat.yara — libyara 4.6.0 (BSD-3-Clause), the static library of Makefile.am with configure's defaults: the
-- tests, pe, elf, math, time, console, string, hash and dotnet modules (cuckoo and magic need jansson and libmagic
-- and are off, as are macho and dex), process scanning, and OpenSSL (compat.openssl) for the hash module and the
-- pe module's Authenticode parser.
--
-- The library's internal globals that do not start with yr_ (the lexers, the modules' functions, the Authenticode
-- parser, TLSH) get the prefix yr_x_, so that no other library's name meets them.
--
-- include_dirs is upstream's libyara/include: <yara.h> and <yara/...> (the headers upstream installs, and beside
-- them the ones it does not). The functions of the API are declared with YR_API, which gives them C linkage.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "yara",
    description = "libyara, the pattern matcher for identifying and classifying files (static)",
    licenses    = { "BSD-3-Clause" },
    repo        = "https://github.com/VirusTotal/yara",
    type        = "package",

    xpm = {
        linux = {
            ["4.6.0"] = {
                url    = {
                    GLOBAL = "https://github.com/VirusTotal/yara/archive/refs/tags/v4.6.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/yara/releases/download/4.6.0/yara-4.6.0.tar.gz",
                },
                sha256 = "61ab80084e3f83e1b73a95057058e2ae1db5f87f291e32654e191d410297f0e5",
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
        c_standard      = "gnu11",
        license_files   = { "*/COPYING" },
        include_dirs    = { "*/libyara/include", "*/libyara", "mcpp_generated/config" },
        private_include_dirs = { "*/libyara", "mcpp_generated/config" },
        deps            = { ["compat.openssl"] = "~3.5.9" },
        generated_files = {
            ["mcpp_generated/config/mcpp_yara_names.h"] = [==[
/* What configure finds on each system, and the options of upstream's default build. */
#if defined(__linux__)
#include <features.h>
#endif
#define HAVE_STDBOOL_H 1
#define HAVE_SCAN_PROC_IMPL 1
#define HASH_MODULE 1
#define DOTNET_MODULE 1
#define HAVE_LIBCRYPTO 1
#define BUCKETS_128 1
#define CHECKSUM_1B 1
#if defined(_WIN32)
#define USE_WINDOWS_PROC 1
#define HAVE__MKGMTIME 1
#else
#define HAVE_TIMEGM 1
#define HAVE_CLOCK_GETTIME 1
#define HAVE_MEMMEM 1
#if defined(__APPLE__)
#define USE_MACH_PROC 1
#else
#define USE_LINUX_PROC 1
#endif
#endif
#if defined(_WIN32)
#define MCPP_YARA_OWN_STRINGS 1
#elif defined(__GLIBC__)
#if !__GLIBC_PREREQ(2, 38)
#define MCPP_YARA_OWN_STRINGS 1
#endif
#endif
#if !defined(MCPP_YARA_OWN_STRINGS)
#define HAVE_STRLCPY 1
#define HAVE_STRLCAT 1
#else
/* The C library has no strlcpy, strlcat or (cl.exe) memmem: mcpp_generated/yr_strings.c defines them under names
   of libyara's own, so that no other library's copy meets them. */
#include <stddef.h>
#define HAVE_STRLCPY 1
#define HAVE_STRLCAT 1
#define YR_OWN_STRINGS 1
#define strlcpy yr_x_strlcpy
#define strlcat yr_x_strlcat
#ifdef __cplusplus
extern "C" {
#endif
size_t yr_x_strlcpy(char* dst, const char* src, size_t size);
size_t yr_x_strlcat(char* dst, const char* src, size_t size);
#ifdef __cplusplus
}
#endif
#if defined(_WIN32)
#define HAVE_MEMMEM 1
#define memmem yr_x_memmem
#ifdef __cplusplus
extern "C" {
#endif
void* yr_x_memmem(const void* haystack, size_t haystack_size, const void* needle, size_t needle_size);
#ifdef __cplusplus
}
#endif
#endif
#endif
/* Internal globals without the library's prefix. */
#define AlgorithmIdentifier_free yr_x_AlgorithmIdentifier_free
#define AlgorithmIdentifier_it yr_x_AlgorithmIdentifier_it
#define AlgorithmIdentifier_new yr_x_AlgorithmIdentifier_new
#define ASN1_TIME_to_int64_t yr_x_ASN1_TIME_to_int64_t
#define attributes_copy yr_x_attributes_copy
#define authenticode_array_free yr_x_authenticode_array_free
#define authenticode_new yr_x_authenticode_new
#define bswap16 yr_x_bswap16
#define bswap32 yr_x_bswap32
#define byte_array_init yr_x_byte_array_init
#define byte_to_int32 yr_x_byte_to_int32
#define calculate_checksum yr_x_calculate_checksum
#define calculate_digest yr_x_calculate_digest
#define certificate_array_append yr_x_certificate_array_append
#define certificate_array_free yr_x_certificate_array_free
#define certificate_array_move yr_x_certificate_array_move
#define certificate_array_new yr_x_certificate_array_new
#define certificate_copy yr_x_certificate_copy
#define certificate_free yr_x_certificate_free
#define certificate_new yr_x_certificate_new
#define console__declarations yr_x_console__declarations
#define console__finalize yr_x_console__finalize
#define console__initialize yr_x_console__initialize
#define console__load yr_x_console__load
#define console__unload yr_x_console__unload
#define countersignature_array_free yr_x_countersignature_array_free
#define countersignature_array_insert yr_x_countersignature_array_insert
#define countersignature_array_move yr_x_countersignature_array_move
#define countersignature_free yr_x_countersignature_free
#define count_global yr_x_count_global
#define count_range yr_x_count_range
#define crc32_tab yr_x_crc32_tab
#define d2i_AlgorithmIdentifier yr_x_d2i_AlgorithmIdentifier
#define d2i_DigestInfo yr_x_d2i_DigestInfo
#define d2i_SpcAttributeTypeAndOptionalValue yr_x_d2i_SpcAttributeTypeAndOptionalValue
#define d2i_SpcIndirectDataContent yr_x_d2i_SpcIndirectDataContent
#define d2i_SpcLink yr_x_d2i_SpcLink
#define d2i_SpcPeImageData yr_x_d2i_SpcPeImageData
#define d2i_SpcSerializedObject yr_x_d2i_SpcSerializedObject
#define d2i_SpcSpOpusInfo yr_x_d2i_SpcSpOpusInfo
#define d2i_SpcString yr_x_d2i_SpcString
#define data_checksum32 yr_x_data_checksum32
#define data_crc32 yr_x_data_crc32
#define data_deviation yr_x_data_deviation
#define data_entropy yr_x_data_entropy
#define data_md5 yr_x_data_md5
#define data_mean yr_x_data_mean
#define data_monte_carlo_pi yr_x_data_monte_carlo_pi
#define data_serial_correlation yr_x_data_serial_correlation
#define data_sha1 yr_x_data_sha1
#define data_sha256 yr_x_data_sha256
#define delayed_import_rva yr_x_delayed_import_rva
#define delayed_import_rva_ordinal yr_x_delayed_import_rva_ordinal
#define DigestInfo_free yr_x_DigestInfo_free
#define DigestInfo_it yr_x_DigestInfo_it
#define DigestInfo_new yr_x_DigestInfo_new
#define dotnet__declarations yr_x_dotnet__declarations
#define dotnet__finalize yr_x_dotnet__finalize
#define dotnet__initialize yr_x_dotnet__initialize
#define dotnet__load yr_x_dotnet__load
#define dotnet_parse_blob_entry yr_x_dotnet_parse_blob_entry
#define dotnet_parse_com yr_x_dotnet_parse_com
#define dotnet_parse_guid yr_x_dotnet_parse_guid
#define dotnet_parse_stream_headers yr_x_dotnet_parse_stream_headers
#define dotnet_parse_tilde yr_x_dotnet_parse_tilde
#define dotnet_parse_tilde_2 yr_x_dotnet_parse_tilde_2
#define dotnet_parse_us yr_x_dotnet_parse_us
#define dotnet__unload yr_x_dotnet__unload
#define elf__declarations yr_x_elf__declarations
#define elf__finalize yr_x_elf__finalize
#define elf__initialize yr_x_elf__initialize
#define elf__load yr_x_elf__load
#define elf_rva_to_offset_32_be yr_x_elf_rva_to_offset_32_be
#define elf_rva_to_offset_32_le yr_x_elf_rva_to_offset_32_le
#define elf_rva_to_offset_64_be yr_x_elf_rva_to_offset_64_be
#define elf_rva_to_offset_64_le yr_x_elf_rva_to_offset_64_le
#define elf__unload yr_x_elf__unload
#define empty yr_x_empty
#define escaped_char_value yr_x_escaped_char_value
#define exception_handler_mutex yr_x_exception_handler_mutex
#define exception_handler_usecount yr_x_exception_handler_usecount
#define exports yr_x_exports
#define exports_index_name yr_x_exports_index_name
#define exports_index_ordinal yr_x_exports_index_ordinal
#define exports_index_regex yr_x_exports_index_regex
#define exports_ordinal yr_x_exports_ordinal
#define exports_regexp yr_x_exports_regexp
#define foobar yr_x_foobar
#define free_dlls yr_x_free_dlls
#define from_hex yr_x_from_hex
#define fsum_2 yr_x_fsum_2
#define fsum_3 yr_x_fsum_3
#define get_distribution yr_x_get_distribution
#define get_distribution_global yr_x_get_distribution_global
#define get_elf_class_data yr_x_get_elf_class_data
#define get_table_offset yr_x_get_table_offset
#define hash2 yr_x_hash2
#define hash__declarations yr_x_hash__declarations
#define hash__finalize yr_x_hash__finalize
#define hash__initialize yr_x_hash__initialize
#define hash__load yr_x_hash__load
#define hash__unload yr_x_hash__unload
#define h_distance yr_x_h_distance
#define hex_integer yr_x_hex_integer
#define hex_integer_msg yr_x_hex_integer_msg
#define hex_yyalloc yr_x_hex_yyalloc
#define hex_yy_create_buffer yr_x_hex_yy_create_buffer
#define hex_yy_delete_buffer yr_x_hex_yy_delete_buffer
#define hex_yyerror yr_x_hex_yyerror
#define hex_yyfatal yr_x_hex_yyfatal
#define hex_yy_flush_buffer yr_x_hex_yy_flush_buffer
#define hex_yyfree yr_x_hex_yyfree
#define hex_yyget_column yr_x_hex_yyget_column
#define hex_yyget_debug yr_x_hex_yyget_debug
#define hex_yyget_extra yr_x_hex_yyget_extra
#define hex_yyget_in yr_x_hex_yyget_in
#define hex_yyget_leng yr_x_hex_yyget_leng
#define hex_yyget_lineno yr_x_hex_yyget_lineno
#define hex_yyget_lval yr_x_hex_yyget_lval
#define hex_yyget_out yr_x_hex_yyget_out
#define hex_yyget_text yr_x_hex_yyget_text
#define hex_yylex yr_x_hex_yylex
#define hex_yylex_destroy yr_x_hex_yylex_destroy
#define hex_yylex_init yr_x_hex_yylex_init
#define hex_yylex_init_extra yr_x_hex_yylex_init_extra
#define hex_yyparse yr_x_hex_yyparse
#define hex_yypop_buffer_state yr_x_hex_yypop_buffer_state
#define hex_yypush_buffer_state yr_x_hex_yypush_buffer_state
#define hex_yyrealloc yr_x_hex_yyrealloc
#define hex_yyrestart yr_x_hex_yyrestart
#define hex_yy_scan_buffer yr_x_hex_yy_scan_buffer
#define hex_yy_scan_bytes yr_x_hex_yy_scan_bytes
#define hex_yy_scan_string yr_x_hex_yy_scan_string
#define hex_yyset_column yr_x_hex_yyset_column
#define hex_yyset_debug yr_x_hex_yyset_debug
#define hex_yyset_extra yr_x_hex_yyset_extra
#define hex_yyset_in yr_x_hex_yyset_in
#define hex_yyset_lineno yr_x_hex_yyset_lineno
#define hex_yyset_lval yr_x_hex_yyset_lval
#define hex_yyset_out yr_x_hex_yyset_out
#define hex_yy_switch_to_buffer yr_x_hex_yy_switch_to_buffer
#define i2d_AlgorithmIdentifier yr_x_i2d_AlgorithmIdentifier
#define i2d_DigestInfo yr_x_i2d_DigestInfo
#define i2d_SpcAttributeTypeAndOptionalValue yr_x_i2d_SpcAttributeTypeAndOptionalValue
#define i2d_SpcIndirectDataContent yr_x_i2d_SpcIndirectDataContent
#define i2d_SpcLink yr_x_i2d_SpcLink
#define i2d_SpcPeImageData yr_x_i2d_SpcPeImageData
#define i2d_SpcSerializedObject yr_x_i2d_SpcSerializedObject
#define i2d_SpcSpOpusInfo yr_x_i2d_SpcSpOpusInfo
#define i2d_SpcString yr_x_i2d_SpcString
#define imphash yr_x_imphash
#define import_md5 yr_x_import_md5
#define import_rva yr_x_import_rva
#define import_rva_ordinal yr_x_import_rva_ordinal
#define imports yr_x_imports
#define imports_dll yr_x_imports_dll
#define imports_ordinal yr_x_imports_ordinal
#define imports_regex yr_x_imports_regex
#define imports_standard yr_x_imports_standard
#define imports_standard_dll yr_x_imports_standard_dll
#define imports_standard_ordinal yr_x_imports_standard_ordinal
#define imports_standard_regex yr_x_imports_standard_regex
#define initialize_authenticode_parser yr_x_initialize_authenticode_parser
#define in_range yr_x_in_range
#define is_32bit yr_x_is_32bit
#define is_64bit yr_x_is_64bit
#define is_dll yr_x_is_dll
#define isum_2 yr_x_isum_2
#define isum_3 yr_x_isum_3
#define language yr_x_language
#define l_capturing yr_x_l_capturing
#define length yr_x_length
#define locale yr_x_locale
#define log_float yr_x_log_float
#define log_float_msg yr_x_log_float_msg
#define log_integer yr_x_log_integer
#define log_integer_msg yr_x_log_integer_msg
#define log_string yr_x_log_string
#define log_string_msg yr_x_log_string_msg
#define match yr_x_match
#define math__declarations yr_x_math__declarations
#define math__finalize yr_x_math__finalize
#define math__initialize yr_x_math__initialize
#define math__load yr_x_math__load
#define math__unload yr_x_math__unload
#define mod_diff yr_x_mod_diff
#define mode_global yr_x_mode_global
#define mode_range yr_x_mode_range
#define ms_countersig_impl_free yr_x_ms_countersig_impl_free
#define ms_countersig_impl_get_certs_cms_ yr_x_ms_countersig_impl_get_certs_cms_
#define ms_countersig_impl_get_certs_pkcs7_ yr_x_ms_countersig_impl_get_certs_pkcs7_
#define ms_countersig_impl_get_signers_cms_ yr_x_ms_countersig_impl_get_signers_cms_
#define ms_countersig_impl_get_signers_pkcs7_ yr_x_ms_countersig_impl_get_signers_pkcs7_
#define ms_countersig_impl_get_ts_tst_info_cms_ yr_x_ms_countersig_impl_get_ts_tst_info_cms_
#define ms_countersig_impl_get_ts_tst_info_pkcs7_ yr_x_ms_countersig_impl_get_ts_tst_info_pkcs7_
#define ms_countersig_impl_new yr_x_ms_countersig_impl_new
#define ms_countersig_impl_verify_digest_cms_ yr_x_ms_countersig_impl_verify_digest_cms_
#define ms_countersig_impl_verify_digest_pkcs7_ yr_x_ms_countersig_impl_verify_digest_pkcs7_
#define ms_countersig_impl_verify_signature_finish_cms_ yr_x_ms_countersig_impl_verify_signature_finish_cms_
#define ms_countersig_impl_verify_signature_finish_pkcs7_ yr_x_ms_countersig_impl_verify_signature_finish_pkcs7_
#define ms_countersig_impl_verify_signature_init_cms_ yr_x_ms_countersig_impl_verify_signature_init_cms_
#define ms_countersig_impl_verify_signature_init_pkcs7_ yr_x_ms_countersig_impl_verify_signature_init_pkcs7_
#define ms_countersig_new yr_x_ms_countersig_new
#define now yr_x_now
#define old_sigbus_exception_handler yr_x_old_sigbus_exception_handler
#define old_sigsegv_exception_handler yr_x_old_sigsegv_exception_handler
#define ord_lookup yr_x_ord_lookup
#define parse_authenticode yr_x_parse_authenticode
#define parse_elf_header_32_be yr_x_parse_elf_header_32_be
#define parse_elf_header_32_le yr_x_parse_elf_header_32_le
#define parse_elf_header_64_be yr_x_parse_elf_header_64_be
#define parse_elf_header_64_le yr_x_parse_elf_header_64_le
#define parse_signer_chain yr_x_parse_signer_chain
#define parse_x509_certificates yr_x_parse_x509_certificates
#define pe__declarations yr_x_pe__declarations
#define pe__finalize yr_x_pe__finalize
#define pe_get_directory_entry yr_x_pe_get_directory_entry
#define pe_get_dotnet_string yr_x_pe_get_dotnet_string
#define pe_get_header yr_x_pe_get_header
#define pe_get_section_full_name yr_x_pe_get_section_full_name
#define pe_imports yr_x_pe_imports
#define pe_imports_dll yr_x_pe_imports_dll
#define pe_imports_ordinal yr_x_pe_imports_ordinal
#define pe_imports_regexp yr_x_pe_imports_regexp
#define pe__initialize yr_x_pe__initialize
#define pe_is_termination_delay_import_entry yr_x_pe_is_termination_delay_import_entry
#define pe__load yr_x_pe__load
#define pe_normalize_delay_import_value yr_x_pe_normalize_delay_import_value
#define pe_parse_delay_import_dll_name yr_x_pe_parse_delay_import_dll_name
#define pe_parse_delay_import_pointer yr_x_pe_parse_delay_import_pointer
#define percentage_global yr_x_percentage_global
#define percentage_range yr_x_percentage_range
#define pe_rva_to_offset yr_x_pe_rva_to_offset
#define pe_set_imports yr_x_pe_set_imports
#define pe__unload yr_x_pe__unload
#define pkcs9_countersig_new yr_x_pkcs9_countersig_new
#define _process_authenticode yr_x__process_authenticode
#define read_escaped_char yr_x_read_escaped_char
#define read_int16_t_big_endian yr_x_read_int16_t_big_endian
#define read_int16_t_little_endian yr_x_read_int16_t_little_endian
#define read_int32_t_big_endian yr_x_read_int32_t_big_endian
#define read_int32_t_little_endian yr_x_read_int32_t_little_endian
#define read_int8_t_big_endian yr_x_read_int8_t_big_endian
#define read_int8_t_little_endian yr_x_read_int8_t_little_endian
#define read_uint16_t_big_endian yr_x_read_uint16_t_big_endian
#define read_uint16_t_little_endian yr_x_read_uint16_t_little_endian
#define read_uint32_t_big_endian yr_x_read_uint32_t_big_endian
#define read_uint32_t_little_endian yr_x_read_uint32_t_little_endian
#define read_uint8_t_big_endian yr_x_read_uint8_t_big_endian
#define read_uint8_t_little_endian yr_x_read_uint8_t_little_endian
#define re_yyalloc yr_x_re_yyalloc
#define re_yy_create_buffer yr_x_re_yy_create_buffer
#define re_yy_delete_buffer yr_x_re_yy_delete_buffer
#define re_yyerror yr_x_re_yyerror
#define re_yyfatal yr_x_re_yyfatal
#define re_yy_flush_buffer yr_x_re_yy_flush_buffer
#define re_yyfree yr_x_re_yyfree
#define re_yyget_column yr_x_re_yyget_column
#define re_yyget_debug yr_x_re_yyget_debug
#define re_yyget_extra yr_x_re_yyget_extra
#define re_yyget_in yr_x_re_yyget_in
#define re_yyget_leng yr_x_re_yyget_leng
#define re_yyget_lineno yr_x_re_yyget_lineno
#define re_yyget_lval yr_x_re_yyget_lval
#define re_yyget_out yr_x_re_yyget_out
#define re_yyget_text yr_x_re_yyget_text
#define re_yylex yr_x_re_yylex
#define re_yylex_destroy yr_x_re_yylex_destroy
#define re_yylex_init yr_x_re_yylex_init
#define re_yylex_init_extra yr_x_re_yylex_init_extra
#define re_yyparse yr_x_re_yyparse
#define re_yypop_buffer_state yr_x_re_yypop_buffer_state
#define re_yypush_buffer_state yr_x_re_yypush_buffer_state
#define re_yyrealloc yr_x_re_yyrealloc
#define re_yyrestart yr_x_re_yyrestart
#define re_yy_scan_buffer yr_x_re_yy_scan_buffer
#define re_yy_scan_bytes yr_x_re_yy_scan_bytes
#define re_yy_scan_string yr_x_re_yy_scan_string
#define re_yyset_column yr_x_re_yyset_column
#define re_yyset_debug yr_x_re_yyset_debug
#define re_yyset_extra yr_x_re_yyset_extra
#define re_yyset_in yr_x_re_yyset_in
#define re_yyset_lineno yr_x_re_yyset_lineno
#define re_yyset_lval yr_x_re_yyset_lval
#define re_yyset_out yr_x_re_yyset_out
#define re_yy_switch_to_buffer yr_x_re_yy_switch_to_buffer
#define re_yywarning yr_x_re_yywarning
#define rich_toolid yr_x_rich_toolid
#define rich_toolid_version yr_x_rich_toolid_version
#define rich_version yr_x_rich_version
#define rich_version_toolid yr_x_rich_version_toolid
#define rva_to_offset yr_x_rva_to_offset
#define section_index_addr yr_x_section_index_addr
#define section_index_name yr_x_section_index_name
#define SpcAttributeTypeAndOptionalValue_free yr_x_SpcAttributeTypeAndOptionalValue_free
#define SpcAttributeTypeAndOptionalValue_it yr_x_SpcAttributeTypeAndOptionalValue_it
#define SpcAttributeTypeAndOptionalValue_new yr_x_SpcAttributeTypeAndOptionalValue_new
#define SpcIndirectDataContent_free yr_x_SpcIndirectDataContent_free
#define SpcIndirectDataContent_it yr_x_SpcIndirectDataContent_it
#define SpcIndirectDataContent_new yr_x_SpcIndirectDataContent_new
#define SpcLink_free yr_x_SpcLink_free
#define SpcLink_it yr_x_SpcLink_it
#define SpcLink_new yr_x_SpcLink_new
#define SpcPeImageData_free yr_x_SpcPeImageData_free
#define SpcPeImageData_it yr_x_SpcPeImageData_it
#define SpcPeImageData_new yr_x_SpcPeImageData_new
#define SpcSerializedObject_free yr_x_SpcSerializedObject_free
#define SpcSerializedObject_it yr_x_SpcSerializedObject_it
#define SpcSerializedObject_new yr_x_SpcSerializedObject_new
#define SpcSpOpusInfo_free yr_x_SpcSpOpusInfo_free
#define SpcSpOpusInfo_it yr_x_SpcSpOpusInfo_it
#define SpcSpOpusInfo_new yr_x_SpcSpOpusInfo_new
#define SpcString_free yr_x_SpcString_free
#define SpcString_it yr_x_SpcString_it
#define SpcString_new yr_x_SpcString_new
#define ss_compare yr_x_ss_compare
#define ss_contains yr_x_ss_contains
#define ss_convert_to_wide yr_x_ss_convert_to_wide
#define ss_dup yr_x_ss_dup
#define ss_endswith yr_x_ss_endswith
#define ss_icompare yr_x_ss_icompare
#define ss_icontains yr_x_ss_icontains
#define ss_iendswith yr_x_ss_iendswith
#define ss_istartswith yr_x_ss_istartswith
#define ss_new yr_x_ss_new
#define ss_startswith yr_x_ss_startswith
#define sstr_appendf yr_x_sstr_appendf
#define sstr_free yr_x_sstr_free
#define sstr_move yr_x_sstr_move
#define sstr_new yr_x_sstr_new
#define sstr_newf yr_x_sstr_newf
#define strcmp_w yr_x_strcmp_w
#define string_checksum32 yr_x_string_checksum32
#define string_crc32 yr_x_string_crc32
#define string__declarations yr_x_string__declarations
#define string_deviation yr_x_string_deviation
#define string_entropy yr_x_string_entropy
#define string__finalize yr_x_string__finalize
#define string__initialize yr_x_string__initialize
#define string_length yr_x_string_length
#define string__load yr_x_string__load
#define string_md5 yr_x_string_md5
#define string_mean yr_x_string_mean
#define string_monte_carlo_pi yr_x_string_monte_carlo_pi
#define string_serial_correlation yr_x_string_serial_correlation
#define string_sha1 yr_x_string_sha1
#define string_sha256 yr_x_string_sha256
#define string_to_int yr_x_string_to_int
#define string__unload yr_x_string__unload
#define strlcpy_w yr_x_strlcpy_w
#define strnlen_w yr_x_strnlen_w
#define swap_byte yr_x_swap_byte
#define telfhash yr_x_telfhash
#define tests__declarations yr_x_tests__declarations
#define tests__finalize yr_x_tests__finalize
#define tests__initialize yr_x_tests__initialize
#define tests__load yr_x_tests__load
#define tests__unload yr_x_tests__unload
#define time__declarations yr_x_time__declarations
#define time__finalize yr_x_time__finalize
#define time__initialize yr_x_time__initialize
#define time__load yr_x_time__load
#define time__unload yr_x_time__unload
#define tlsh_final yr_x_tlsh_final
#define tlsh_free yr_x_tlsh_free
#define tlsh_get_hash yr_x_tlsh_get_hash
#define tlsh_impl_bucket_value yr_x_tlsh_impl_bucket_value
#define tlsh_impl_checksum yr_x_tlsh_impl_checksum
#define tlsh_impl_compare yr_x_tlsh_impl_compare
#define tlsh_impl_final yr_x_tlsh_impl_final
#define tlsh_impl_free yr_x_tlsh_impl_free
#define tlsh_impl_from_tlsh_str yr_x_tlsh_impl_from_tlsh_str
#define tlsh_impl_hash yr_x_tlsh_impl_hash
#define tlsh_impl_histogram_count yr_x_tlsh_impl_histogram_count
#define tlsh_impl_is_valid yr_x_tlsh_impl_is_valid
#define tlsh_impl_lvalue yr_x_tlsh_impl_lvalue
#define tlsh_impl_new yr_x_tlsh_impl_new
#define tlsh_impl_q1ratio yr_x_tlsh_impl_q1ratio
#define tlsh_impl_q2ratio yr_x_tlsh_impl_q2ratio
#define tlsh_impl_reset yr_x_tlsh_impl_reset
#define tlsh_impl_total_diff yr_x_tlsh_impl_total_diff
#define tlsh_impl_update yr_x_tlsh_impl_update
#define tlsh_new yr_x_tlsh_new
#define tlsh_reset yr_x_tlsh_reset
#define tlsh_update yr_x_tlsh_update
#define to_hex yr_x_to_hex
#define to_int yr_x_to_int
#define to_int_base yr_x_to_int_base
#define to_number yr_x_to_number
#define topval yr_x_topval
#define to_string yr_x_to_string
#define to_string_base yr_x_to_string_base
#define valid_on yr_x_valid_on
#define xtoi yr_x_xtoi
#define yara_yyalloc yr_x_yara_yyalloc
#define yara_yy_create_buffer yr_x_yara_yy_create_buffer
#define yara_yy_delete_buffer yr_x_yara_yy_delete_buffer
#define yara_yyerror yr_x_yara_yyerror
#define yara_yyfatal yr_x_yara_yyfatal
#define yara_yy_flush_buffer yr_x_yara_yy_flush_buffer
#define yara_yyfree yr_x_yara_yyfree
#define yara_yyget_column yr_x_yara_yyget_column
#define yara_yyget_debug yr_x_yara_yyget_debug
#define yara_yyget_extra yr_x_yara_yyget_extra
#define yara_yyget_in yr_x_yara_yyget_in
#define yara_yyget_leng yr_x_yara_yyget_leng
#define yara_yyget_lineno yr_x_yara_yyget_lineno
#define yara_yyget_lval yr_x_yara_yyget_lval
#define yara_yyget_out yr_x_yara_yyget_out
#define yara_yyget_text yr_x_yara_yyget_text
#define yara_yylex yr_x_yara_yylex
#define yara_yylex_destroy yr_x_yara_yylex_destroy
#define yara_yylex_init yr_x_yara_yylex_init
#define yara_yylex_init_extra yr_x_yara_yylex_init_extra
#define yara_yyparse yr_x_yara_yyparse
#define yara_yypop_buffer_state yr_x_yara_yypop_buffer_state
#define yara_yypush_buffer_state yr_x_yara_yypush_buffer_state
#define yara_yyrealloc yr_x_yara_yyrealloc
#define yara_yyrestart yr_x_yara_yyrestart
#define yara_yy_scan_buffer yr_x_yara_yy_scan_buffer
#define yara_yy_scan_bytes yr_x_yara_yy_scan_bytes
#define yara_yy_scan_string yr_x_yara_yy_scan_string
#define yara_yyset_column yr_x_yara_yyset_column
#define yara_yyset_debug yr_x_yara_yyset_debug
#define yara_yyset_extra yr_x_yara_yyset_extra
#define yara_yyset_in yr_x_yara_yyset_in
#define yara_yyset_lineno yr_x_yara_yyset_lineno
#define yara_yyset_lval yr_x_yara_yyset_lval
#define yara_yyset_out yr_x_yara_yyset_out
#define yara_yy_switch_to_buffer yr_x_yara_yy_switch_to_buffer
#define yara_yywarning yr_x_yara_yywarning
]==],
            ["mcpp_generated/yr_strings.c"] = [==[
/* strlcpy and strlcat (from OpenBSD, as libyara/strutils.c has them) and memmem, where the C library lacks
   them. SPDX-License-Identifier: BSD-3-Clause */
#include <string.h>
#ifdef YR_OWN_STRINGS
size_t yr_x_strlcpy(char* dst, const char* src, size_t size)
{
  const size_t length = strlen(src);
  if (size != 0)
  {
    const size_t copied = length < size ? length : size - 1;
    memcpy(dst, src, copied);
    dst[copied] = '\0';
  }
  return length;
}

size_t yr_x_strlcat(char* dst, const char* src, size_t size)
{
  size_t used = 0;
  while (used < size && dst[used] != '\0') used++;
  if (used == size) return size + strlen(src);
  return used + yr_x_strlcpy(dst + used, src, size - used);
}
#if defined(_WIN32)
void* yr_x_memmem(const void* haystack, size_t haystack_size, const void* needle, size_t needle_size)
{
  const char* at = (const char*) haystack;
  if (haystack == NULL || needle == NULL || needle_size == 0 || haystack_size < needle_size) return NULL;
  for (size_t i = 0; i <= haystack_size - needle_size; i++)
    if (memcmp(at + i, needle, needle_size) == 0) return (void*) (at + i);
  return NULL;
}
#endif
#else
typedef int yr_x_no_strings;
#endif
]==],
            ["mcpp_generated/yr_math.c"] = [==[
/* The math module, whose functions min and max are called exactly that: its module functions get a prefix. */
#include <yara/modules.h>
#undef define_function
#define define_function(func) \
  int yr_x_math_##func(YR_VALUE* __args, YR_SCAN_CONTEXT* __context, YR_OBJECT_FUNCTION* __function_obj)
#undef declare_function
#define declare_function(name, args_fmt, ret_fmt, func)                                   \
  {                                                                                       \
    YR_OBJECT* function;                                                                  \
    FAIL_ON_ERROR(yr_object_function_create(                                              \
        name, args_fmt, ret_fmt, yr_x_math_##func, stack[stack_top], &function));         \
  }
#include "../yara-4.6.0/libyara/modules/math/math.c"
]==],
        },
        sources         = {
            "*/libyara/ahocorasick.c",
            "*/libyara/arena.c",
            "*/libyara/atoms.c",
            "*/libyara/base64.c",
            "*/libyara/bitmask.c",
            "*/libyara/compiler.c",
            "*/libyara/endian.c",
            "*/libyara/exec.c",
            "*/libyara/exefiles.c",
            "*/libyara/filemap.c",
            "*/libyara/grammar.c",
            "*/libyara/hash.c",
            "*/libyara/hex_grammar.c",
            "*/libyara/hex_lexer.c",
            "*/libyara/lexer.c",
            "*/libyara/libyara.c",
            "*/libyara/mem.c",
            "*/libyara/modules.c",
            "*/libyara/notebook.c",
            "*/libyara/object.c",
            "*/libyara/parser.c",
            "*/libyara/proc.c",
            "*/libyara/re.c",
            "*/libyara/re_grammar.c",
            "*/libyara/re_lexer.c",
            "*/libyara/rules.c",
            "*/libyara/scan.c",
            "*/libyara/scanner.c",
            "*/libyara/simple_str.c",
            "*/libyara/sizedstr.c",
            "*/libyara/stack.c",
            "*/libyara/stopwatch.c",
            "*/libyara/stream.c",
            "*/libyara/strutils.c",
            "*/libyara/threading.c",
            "*/libyara/modules/tests/tests.c",
            "*/libyara/modules/elf/elf.c",
            "*/libyara/modules/time/time.c",
            "*/libyara/modules/pe/pe.c",
            "*/libyara/modules/pe/pe_utils.c",
            "*/libyara/modules/console/console.c",
            "*/libyara/modules/string/string.c",
            "*/libyara/modules/hash/hash.c",
            "*/libyara/modules/dotnet/dotnet.c",
            "mcpp_generated/yr_math.c",
            "*/libyara/modules/pe/authenticode-parser/authenticode.c",
            "*/libyara/modules/pe/authenticode-parser/certificate.c",
            "*/libyara/modules/pe/authenticode-parser/helper.c",
            "*/libyara/modules/pe/authenticode-parser/countersignature.c",
            "*/libyara/modules/pe/authenticode-parser/structs.c",
            "*/libyara/tlshc/tlsh.c",
            "*/libyara/tlshc/tlsh_impl.c",
            "*/libyara/tlshc/tlsh_util.c",
            "mcpp_generated/yr_strings.c",
        },
        targets         = { yara = { kind = "lib" } },
        linux           = {
            sources = { "*/libyara/proc/linux.c" },
            cflags  = { "-D_GNU_SOURCE" },
            ldflags = { "-lm", "-lpthread" },
        },
        macosx          = { sources = { "*/libyara/proc/mach.c" } },
        windows         = {
            sources = { "*/libyara/proc/windows.c" },
            cflags  = { "-D_CRT_SECURE_NO_WARNINGS" },
            runtime = { libraries = { "advapi32" } },
        },
        target_cfg      = {
            ['cfg(compiler = "msvc")'] = { cflags = { "/std:c17", "/FImcpp_yara_names.h" } },
            ['cfg(not(compiler = "msvc"))'] = { cflags = { "-include", "mcpp_yara_names.h" } },
        },
    },
}
