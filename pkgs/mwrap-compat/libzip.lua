-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.libzip — libzip 1.12.1 (BSD-3-Clause): reading, creating and changing ZIP archives. The sources are those
-- of upstream's lib/CMakeLists.txt. zipconf.h, config.h and zip_err_str.c, which upstream's CMake writes, are fixed
-- here (zip_err_str.c by the same transformation of the comments of zip.h and zipint.h; write it again when the
-- version moves). Compression: deflate (compat.zlib), bzip2, xz/LZMA and Zstandard. PKWARE encryption is built in;
-- WinZip AES uses CommonCrypto on macOS and the Windows CNG on Windows, and on Linux needs the `openssl` feature
-- (compat.openssl), without which zip_file_set_encryption answers ZIP_ER_ENCRNOTSUPP for AES.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "libzip",
    description = "libzip, reading and writing ZIP archives (static)",
    licenses    = { "BSD-3-Clause" },
    repo        = "https://github.com/nih-at/libzip",
    type        = "package",

    xpm = {
        linux = {
            ["1.12.1"] = {
                url    = "https://github.com/nih-at/libzip/releases/download/v1.12.1/libzip-1.12.1.tar.xz",
                sha256 = "c40062022a1963c80573d48f6070792297cecd7c6bffe3aefcac0d8b9bee8913",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language             = "c++23",
        import_std           = false,
        c_standard           = "c11",
        license_files        = { "*/LICENSE" },
        -- config.h is for the sources alone.
        -- Consumers see the public headers alone (mcpp_generated/public); the other directories are the build's own.
        include_dirs         = { "mcpp_generated/public", "*/lib", "mcpp_generated/include", "mcpp_generated/config" },
        private_include_dirs = { "*/lib", "mcpp_generated/config" },
        generated_files      = {
            ["mcpp_generated/public/zip.h"] = '#include "../../libzip-1.12.1/lib/zip.h"\n',
            ["mcpp_generated/include/zipconf.h"] = [==[
#ifndef _HAD_ZIPCONF_H
#define _HAD_ZIPCONF_H

/* zipconf.h of libzip 1.12.1, as compat.libzip writes it (upstream's CMake writes it from the build). */

#define LIBZIP_VERSION "1.12.1"
#define LIBZIP_VERSION_MAJOR 1
#define LIBZIP_VERSION_MINOR 12
#define LIBZIP_VERSION_MICRO 1

#define ZIP_STATIC

#include <stdint.h>

typedef int8_t zip_int8_t;
typedef uint8_t zip_uint8_t;
typedef int16_t zip_int16_t;
typedef uint16_t zip_uint16_t;
typedef int32_t zip_int32_t;
typedef uint32_t zip_uint32_t;
typedef int64_t zip_int64_t;
typedef uint64_t zip_uint64_t;

#define ZIP_INT8_MIN	 (-ZIP_INT8_MAX-1)
#define ZIP_INT8_MAX	 0x7f
#define ZIP_UINT8_MAX	 0xff

#define ZIP_INT16_MIN	 (-ZIP_INT16_MAX-1)
#define ZIP_INT16_MAX	 0x7fff
#define ZIP_UINT16_MAX	 0xffff

#define ZIP_INT32_MIN	 (-ZIP_INT32_MAX-1L)
#define ZIP_INT32_MAX	 0x7fffffffL
#define ZIP_UINT32_MAX	 0xffffffffLU

#define ZIP_INT64_MIN	 (-ZIP_INT64_MAX-1LL)
#define ZIP_INT64_MAX	 0x7fffffffffffffffLL
#define ZIP_UINT64_MAX	 0xffffffffffffffffULL

#endif /* zipconf.h */
]==],
            ["mcpp_generated/config/config.h"] = [==[
#ifndef HAD_CONFIG_H
#define HAD_CONFIG_H
#include "zipconf.h"

#define ENABLE_FDOPEN 1
#define HAVE_LIBBZ2 1
#define HAVE_LIBLZMA 1
#define HAVE_LIBZSTD 1
#define LZMA_WINDOW_LIMIT UINT64_MAX
#define HAVE_STDBOOL_H 1
#if defined(_WIN64) || defined(__LP64__)
#define SIZEOF_SIZE_T 8
#else
#define SIZEOF_SIZE_T 4
#endif

#if defined(_WIN32)
#define HAVE__CLOSE 1
#define HAVE__DUP 1
#define HAVE__FDOPEN 1
#define HAVE__FILENO 1
#define HAVE__FSEEKI64 1
#define HAVE__FSTAT64 1
#define HAVE__FTELLI64 1
#define HAVE__SETMODE 1
#define HAVE__STAT64 1
#define HAVE__SNPRINTF_S 1
#define HAVE__SNWPRINTF_S 1
#define HAVE__STRDUP 1
#define HAVE__STRICMP 1
#define HAVE__STRTOI64 1
#define HAVE__STRTOUI64 1
#define HAVE__UNLINK 1
#define HAVE_FILENO 1
#define HAVE_GETSECURITYINFO 1
#define HAVE_LOCALTIME_S 1
#define HAVE_MEMCPY_S 1
#define HAVE_SETMODE 1
#define HAVE_SNPRINTF 1
#define HAVE_STRDUP 1
#define HAVE_STRERROR_S 1
#define HAVE_STRICMP 1
#define HAVE_STRNCPY_S 1
#define HAVE_STRTOLL 1
#define HAVE_STRTOULL 1
#define SIZEOF_OFF_T 4
#else
#define HAVE_UNISTD_H 1
#define HAVE_STRINGS_H 1
#define HAVE_DIRENT_H 1
#define HAVE_FCHMOD 1
#define HAVE_FILENO 1
#define HAVE_FSEEKO 1
#define HAVE_FTELLO 1
#define HAVE_LOCALTIME_R 1
#define HAVE_MKSTEMP 1
#define HAVE_SNPRINTF 1
#define HAVE_STRCASECMP 1
#define HAVE_STRDUP 1
#define HAVE_STRTOLL 1
#define HAVE_STRTOULL 1
#define HAVE_STRUCT_TM_TM_ZONE 1
#define SIZEOF_OFF_T 8
#if defined(__APPLE__)
#define HAVE_ARC4RANDOM 1
#define HAVE_CLONEFILE 1
#define HAVE_GETPROGNAME 1
#else
#define HAVE_EXPLICIT_BZERO 1
#endif
#endif

/* The AES backend (WinZip AES entries): OpenSSL with the openssl feature, else the platform's own, which Linux has not. */
#if defined(MCPP_LIBZIP_OPENSSL)
#define HAVE_OPENSSL 1
#define HAVE_CRYPTO 1
#elif defined(__APPLE__)
#define HAVE_COMMONCRYPTO 1
#define HAVE_CRYPTO 1
#elif defined(_WIN32)
#define HAVE_WINDOWS_CRYPTO 1
#define HAVE_CRYPTO 1
#endif

#define PACKAGE "libzip"
#define VERSION "1.12.1"

#endif /* HAD_CONFIG_H */
]==],
            ["mcpp_generated/zip_err_str.c"] = [==[
/* The error strings of libzip 1.12.1: written from zip.h and zipint.h as upstream's CMake writes them. */
#include "zipint.h"

#define L ZIP_ET_LIBZIP
#define N ZIP_ET_NONE
#define S ZIP_ET_SYS
#define Z ZIP_ET_ZLIB

#define E ZIP_DETAIL_ET_ENTRY
#define G ZIP_DETAIL_ET_GLOBAL

const struct _zip_err_info _zip_err_str[] = {
    { N, "No error" },
    { N, "Multi-disk zip archives not supported" },
    { S, "Renaming temporary file failed" },
    { S, "Closing zip archive failed" },
    { S, "Seek error" },
    { S, "Read error" },
    { S, "Write error" },
    { N, "CRC error" },
    { N, "Containing zip archive was closed" },
    { N, "No such file" },
    { N, "File already exists" },
    { S, "Can't open file" },
    { S, "Failure to create temporary file" },
    { Z, "Zlib error" },
    { N, "Malloc failure" },
    { N, "Entry has been changed" },
    { N, "Compression method not supported" },
    { N, "Premature end of file" },
    { N, "Invalid argument" },
    { N, "Not a zip archive" },
    { N, "Internal error" },
    { L, "Zip archive inconsistent" },
    { S, "Can't remove file" },
    { N, "Entry has been deleted" },
    { N, "Encryption method not supported" },
    { N, "Read-only archive" },
    { N, "No password provided" },
    { N, "Wrong password provided" },
    { N, "Operation not supported" },
    { N, "Resource still in use" },
    { S, "Tell error" },
    { N, "Compressed data invalid" },
    { N, "Operation cancelled" },
    { N, "Unexpected length of data" },
    { N, "Not allowed in torrentzip" },
    { N, "Possibly truncated or corrupted zip archive" },
    { N, "Extra fields too large" },
};

const int _zip_err_str_count = sizeof(_zip_err_str)/sizeof(_zip_err_str[0]);

const struct _zip_err_info _zip_err_details[] = {
    { G, "no detail" },
    { G, "central directory overlaps EOCD, or there is space between them" },
    { G, "archive comment length incorrect" },
    { G, "central directory length invalid" },
    { E, "central header invalid" },
    { G, "central directory count of entries is incorrect" },
    { E, "local and central headers do not match" },
    { G, "wrong EOCD length" },
    { G, "EOCD64 overlaps EOCD, or there is space between them" },
    { G, "EOCD64 magic incorrect" },
    { G, "EOCD64 and EOCD do not match" },
    { G, "invalid value in central directory" },
    { E, "variable size fields overflow header" },
    { E, "invalid UTF-8 in filename" },
    { E, "invalid UTF-8 in comment" },
    { E, "invalid Zip64 extra field" },
    { E, "invalid WinZip AES extra field" },
    { E, "garbage at end of extra fields" },
    { E, "extra field length is invalid" },
    { E, "file length in header doesn't match actual file length" },
    { E, "compressed and uncompressed sizes don't match for stored file" },
    { E, "local header and data descriptor do not match" },
    { G, "EOCD64 and EOCD64 locator do not match" },
    { E, "UTF-8 filename is ASCII and doesn't match filename" },
    { E, "UTF-8 comment is ASCII and doesn't match comment" },
    { G, "garbage at end of compressed data" },
    { E, "NUL byte in file name" },
    { E, "missing Zip64 extra field" },
};

const int _zip_err_details_count = sizeof(_zip_err_details)/sizeof(_zip_err_details[0]);
]==],
            ["mcpp_generated/mcpp_zip_crypto.c"] = [==[
#include "config.h"
#if defined(HAVE_OPENSSL)
#include "zip_crypto_openssl.c"
#elif defined(HAVE_COMMONCRYPTO)
#include "zip_crypto_commoncrypto.c"
#elif defined(HAVE_WINDOWS_CRYPTO)
#include "zip_crypto_win.c"
#else
typedef int mcpp_libzip_no_crypto;
#endif
]==],
            ["mcpp_generated/mcpp_zip_winzip_aes.c"] = [==[
#include "config.h"
#if defined(HAVE_CRYPTO)
#include "zip_winzip_aes.c"
#else
typedef int mcpp_no_zip_winzip_aes;
#endif
]==],
            ["mcpp_generated/mcpp_zip_source_winzip_aes_decode.c"] = [==[
#include "config.h"
#if defined(HAVE_CRYPTO)
#include "zip_source_winzip_aes_decode.c"
#else
typedef int mcpp_no_zip_source_winzip_aes_decode;
#endif
]==],
            ["mcpp_generated/mcpp_zip_source_winzip_aes_encode.c"] = [==[
#include "config.h"
#if defined(HAVE_CRYPTO)
#include "zip_source_winzip_aes_encode.c"
#else
typedef int mcpp_no_zip_source_winzip_aes_encode;
#endif
]==],
        },
        sources              = {
            "*/lib/siphash.c",
            "*/lib/zip_add.c",
            "*/lib/zip_add_dir.c",
            "*/lib/zip_add_entry.c",
            "*/lib/zip_algorithm_bzip2.c",
            "*/lib/zip_algorithm_deflate.c",
            "*/lib/zip_algorithm_xz.c",
            "*/lib/zip_algorithm_zstd.c",
            "*/lib/zip_buffer.c",
            "*/lib/zip_close.c",
            "*/lib/zip_crypto.c",
            "*/lib/zip_delete.c",
            "*/lib/zip_dir_add.c",
            "*/lib/zip_dirent.c",
            "*/lib/zip_discard.c",
            "*/lib/zip_entry.c",
            "*/lib/zip_error.c",
            "*/lib/zip_error_clear.c",
            "*/lib/zip_error_get.c",
            "*/lib/zip_error_get_sys_type.c",
            "*/lib/zip_error_strerror.c",
            "*/lib/zip_error_to_str.c",
            "*/lib/zip_extra_field.c",
            "*/lib/zip_extra_field_api.c",
            "*/lib/zip_fclose.c",
            "*/lib/zip_fdopen.c",
            "*/lib/zip_file_add.c",
            "*/lib/zip_file_error_clear.c",
            "*/lib/zip_file_error_get.c",
            "*/lib/zip_file_get_comment.c",
            "*/lib/zip_file_get_external_attributes.c",
            "*/lib/zip_file_get_offset.c",
            "*/lib/zip_file_rename.c",
            "*/lib/zip_file_replace.c",
            "*/lib/zip_file_set_comment.c",
            "*/lib/zip_file_set_encryption.c",
            "*/lib/zip_file_set_external_attributes.c",
            "*/lib/zip_file_set_mtime.c",
            "*/lib/zip_file_strerror.c",
            "*/lib/zip_fopen.c",
            "*/lib/zip_fopen_encrypted.c",
            "*/lib/zip_fopen_index.c",
            "*/lib/zip_fopen_index_encrypted.c",
            "*/lib/zip_fread.c",
            "*/lib/zip_fseek.c",
            "*/lib/zip_ftell.c",
            "*/lib/zip_get_archive_comment.c",
            "*/lib/zip_get_archive_flag.c",
            "*/lib/zip_get_encryption_implementation.c",
            "*/lib/zip_get_file_comment.c",
            "*/lib/zip_get_name.c",
            "*/lib/zip_get_num_entries.c",
            "*/lib/zip_get_num_files.c",
            "*/lib/zip_hash.c",
            "*/lib/zip_io_util.c",
            "*/lib/zip_libzip_version.c",
            "*/lib/zip_memdup.c",
            "*/lib/zip_name_locate.c",
            "*/lib/zip_new.c",
            "*/lib/zip_open.c",
            "*/lib/zip_pkware.c",
            "*/lib/zip_progress.c",
            "*/lib/zip_realloc.c",
            "*/lib/zip_rename.c",
            "*/lib/zip_replace.c",
            "*/lib/zip_set_archive_comment.c",
            "*/lib/zip_set_archive_flag.c",
            "*/lib/zip_set_default_password.c",
            "*/lib/zip_set_file_comment.c",
            "*/lib/zip_set_file_compression.c",
            "*/lib/zip_set_name.c",
            "*/lib/zip_source_accept_empty.c",
            "*/lib/zip_source_at_eof.c",
            "*/lib/zip_source_begin_write.c",
            "*/lib/zip_source_begin_write_cloning.c",
            "*/lib/zip_source_buffer.c",
            "*/lib/zip_source_call.c",
            "*/lib/zip_source_close.c",
            "*/lib/zip_source_commit_write.c",
            "*/lib/zip_source_compress.c",
            "*/lib/zip_source_crc.c",
            "*/lib/zip_source_error.c",
            "*/lib/zip_source_file_common.c",
            "*/lib/zip_source_file_stdio.c",
            "*/lib/zip_source_free.c",
            "*/lib/zip_source_function.c",
            "*/lib/zip_source_get_dostime.c",
            "*/lib/zip_source_get_file_attributes.c",
            "*/lib/zip_source_is_deleted.c",
            "*/lib/zip_source_layered.c",
            "*/lib/zip_source_open.c",
            "*/lib/zip_source_pass_to_lower_layer.c",
            "*/lib/zip_source_pkware_decode.c",
            "*/lib/zip_source_pkware_encode.c",
            "*/lib/zip_source_read.c",
            "*/lib/zip_source_remove.c",
            "*/lib/zip_source_rollback_write.c",
            "*/lib/zip_source_seek.c",
            "*/lib/zip_source_seek_write.c",
            "*/lib/zip_source_stat.c",
            "*/lib/zip_source_supports.c",
            "*/lib/zip_source_tell.c",
            "*/lib/zip_source_tell_write.c",
            "*/lib/zip_source_window.c",
            "*/lib/zip_source_write.c",
            "*/lib/zip_source_zip.c",
            "*/lib/zip_source_zip_new.c",
            "*/lib/zip_stat.c",
            "*/lib/zip_stat_index.c",
            "*/lib/zip_stat_init.c",
            "*/lib/zip_strerror.c",
            "*/lib/zip_string.c",
            "*/lib/zip_unchange.c",
            "*/lib/zip_unchange_all.c",
            "*/lib/zip_unchange_archive.c",
            "*/lib/zip_unchange_data.c",
            "*/lib/zip_utf-8.c",
            "mcpp_generated/zip_err_str.c",
            "mcpp_generated/mcpp_zip_crypto.c",
            "mcpp_generated/mcpp_zip_winzip_aes.c",
            "mcpp_generated/mcpp_zip_source_winzip_aes_decode.c",
            "mcpp_generated/mcpp_zip_source_winzip_aes_encode.c",
        },
        features             = {
            ["openssl"] = {
                defines = { "MCPP_LIBZIP_OPENSSL" },
                deps    = { ["compat.openssl"] = "~3.5.9" },
            },
        },
        targets = { zip = { kind = "lib" } },
        deps    = {
            ["compat.zlib"]  = "^1.3.2",
            ["compat.bzip2"] = "1.0.8",
            ["compat.xz"]    = "^5.8.3",
            ["compat.zstd"]  = "^1.5.7",
        },
        linux = {
            sources = {
                "*/lib/zip_source_file_stdio_named.c",
                "*/lib/zip_random_unix.c",
            },
            cflags  = { "-D_GNU_SOURCE" },
        },
        macosx = {
            sources = {
                "*/lib/zip_source_file_stdio_named.c",
                "*/lib/zip_random_unix.c",
            },
        },
        windows = {
            sources = {
                "*/lib/zip_source_file_win32.c",
                "*/lib/zip_source_file_win32_named.c",
                "*/lib/zip_source_file_win32_utf16.c",
                "*/lib/zip_source_file_win32_utf8.c",
                "*/lib/zip_source_file_win32_ansi.c",
                "*/lib/zip_random_win32.c",
            },
            cflags  = { "-DWIN32_LEAN_AND_MEAN", "-D_CRT_SECURE_NO_WARNINGS", "-D_CRT_NONSTDC_NO_DEPRECATE" },
            runtime = { libraries = { "advapi32", "bcrypt" } },
        },
    },
}
