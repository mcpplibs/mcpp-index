-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.libmagic -- libmagic of file 5.48, naming a file's type from its content (BSD-2-Clause).
--
-- Looks inside compressed data with compat.zlib, compat.bzip2, compat.xz and compat.zstd. Every global name that does
-- not start with magic_ is renamed magic_priv_<name> (upstream's shared library hides them: file_printf, swap4).
--
-- The magic database: libmagic reads a directory of magic source files as well as a compiled magic.mgc, and nothing
-- compiles one here. So the package deploys upstream's magic/Magdir beside the program, as magic.d/, and a program
-- passes that directory to magic_load(). magic_load(NULL) keeps upstream's meaning: $MAGIC, else the system's path,
-- which works only where the system's file has the same database version.
--
-- Linux and macOS: libmagic needs POSIX <regex.h>, and upstream builds Windows with MinGW and libgnurx only.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "libmagic",
    description = "libmagic: determine a file's type from its content, with its magic database (static)",
    licenses    = { "BSD-2-Clause" },
    repo        = "https://github.com/file/file",
    type        = "package",

    -- The MacPorts mirror of upstream's release: the same bytes as
    -- astron.com/pub/file/file-5.48.tar.gz, which is often unreachable.
    xpm = {
        linux = {
            ["5.48"] = {
                url = {
                    GLOBAL = "https://distfiles.macports.org/file/file-5.48.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/libmagic/releases/download/5.48/libmagic-5.48.tar.gz",
                },
                sha256 = "ed14656883b23a364b4057c05595d93252da9bc473d30106519519d0da141283",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx  = { ref = "linux" },
    },

    mcpp = {
        language             = "c++23",
        import_std           = false,
        c_standard           = "c11",
        license_files        = { "*/COPYING" },
        include_dirs         = { "mcpp_generated/include", "mcpp_generated/config", "*/src" },
        private_include_dirs = { "mcpp_generated/config", "*/src" },
        generated_files      = {
            ["mcpp_generated/config/config.h"] = [==[
/* config.h of file 5.48, written for compat.libmagic: what upstream's configure finds on Linux and on macOS,
   with zlib, bzip2, xz and zstd. */
#ifndef MWRAP_COMPAT_LIBMAGIC_CONFIG_H
#define MWRAP_COMPAT_LIBMAGIC_CONFIG_H

#define PACKAGE "file"
#define PACKAGE_NAME "file"
#define PACKAGE_VERSION "5.48"
#define VERSION "5.48"
/* The default database of magic_load(NULL): where the system's own file keeps it. */
#if defined(__APPLE__)
#define MAGIC "/usr/share/file/magic"
#else
#define MAGIC "/usr/share/misc/magic"
#endif
#define HAVE_ASPRINTF 1
#define HAVE_ASCTIME_R 1
#define HAVE_CTIME_R 1
#define HAVE_DAYLIGHT 1
#define HAVE_DECL_DAYLIGHT 1
#define HAVE_DECL_TZNAME 1
#define HAVE_DLFCN_H 1
#define HAVE_DPRINTF 1
#define HAVE_ERR_H 1
#define HAVE_FCNTL_H 1
#define HAVE_FORK 1
#define HAVE_FREELOCALE 1
#define HAVE_FSEEKO 1
#define HAVE_GETLINE 1
#define HAVE_GETOPT_H 1
#define HAVE_GETOPT_LONG 1
#define HAVE_GETPAGESIZE 1
#define HAVE_GMTIME_R 1
#define HAVE_INTPTR_T 1
#define HAVE_INTTYPES_H 1
#define HAVE_LIMITS_H 1
#define HAVE_LOCALTIME_R 1
#define HAVE_MBRTOWC 1
#define HAVE_MBSTATE_T 1
#define HAVE_MEMMEM 1
#define HAVE_MKSTEMP 1
#define HAVE_MMAP 1
#define HAVE_NEWLOCALE 1
#define HAVE_POSIX_SPAWNP 1
#define HAVE_PREAD 1
#define HAVE_SIG_T 1
#define HAVE_SPAWN_H 1
#define HAVE_STDINT_H 1
#define HAVE_STDIO_H 1
#define HAVE_STDLIB_H 1
#define HAVE_STRCASESTR 1
#define HAVE_STRINGS_H 1
#define HAVE_STRING_H 1
#define HAVE_STRNDUP 1
#define HAVE_STRTOF 1
#define HAVE_STRUCT_OPTION 1
#define HAVE_STRUCT_STAT_ST_RDEV 1
#define HAVE_STRUCT_TM_TM_GMTOFF 1
#define HAVE_STRUCT_TM_TM_ZONE 1
#define HAVE_SYS_IOCTL_H 1
#define HAVE_SYS_MMAN_H 1
#define HAVE_SYS_PARAM_H 1
#define HAVE_SYS_STAT_H 1
#define HAVE_SYS_TIME_H 1
#define HAVE_SYS_TYPES_H 1
#define HAVE_SYS_WAIT_H 1
#define HAVE_TM_ISDST 1
#define HAVE_TM_ZONE 1
#define HAVE_TZNAME 1
#define HAVE_UINTPTR_T 1
#define HAVE_UNISTD_H 1
#define HAVE_USELOCALE 1
#define HAVE_UTIME 1
#define HAVE_UTIMES 1
#define HAVE_UTIME_H 1
#define HAVE_VASPRINTF 1
#define HAVE_VFORK 1
#define HAVE_VISIBILITY 1
#define HAVE_WCHAR_H 1
#define HAVE_WCTYPE_H 1
#define HAVE_WCWIDTH 1
#define HAVE_WORKING_FORK 1
#define HAVE_WORKING_VFORK 1
#define STDC_HEADERS 1
#define BUILTIN_ELF 1
#define ELFCORE 1
#define HAVE_ZLIB_H 1
#define HAVE_LIBZ 1
#define ZLIBSUPPORT 1
#define HAVE_BZLIB_H 1
#define HAVE_LIBBZ2 1
#define BZLIBSUPPORT 1
#define HAVE_LZMA_H 1
#define HAVE_LIBLZMA 1
#define XZLIBSUPPORT 1
#define HAVE_ZSTD_H 1
#define HAVE_ZSTD_ERRORS_H 1
#define HAVE_LIBZSTD 1
#define ZSTDLIBSUPPORT 1
#if defined(__APPLE__)
#define HAVE_STRLCAT 1
#define HAVE_STRLCPY 1
#define HAVE_XLOCALE_H 1
#else
#define HAVE_BYTESWAP_H 1
#define HAVE_LINUX_LANDLOCK_H 1
#define HAVE_MKOSTEMP 1
#define HAVE_PIPE2 1
#define HAVE_SYS_SYSMACROS_H 1
#define MAJOR_IN_SYSMACROS 1
#endif

#endif
]==],
            -- src/magic.h.in with the version filled in, as upstream's Makefile does.
            ["mcpp_generated/include/magic.h"] = [==[
/*
 * Copyright (c) Christos Zoulas 2003.
 * All Rights Reserved.
 *
 * Redistribution and use in source and binary forms, with or without
 * modification, are permitted provided that the following conditions
 * are met:
 * 1. Redistributions of source code must retain the above copyright
 *    notice immediately at the beginning of the file, without modification,
 *    this list of conditions, and the following disclaimer.
 * 2. Redistributions in binary form must reproduce the above copyright
 *    notice, this list of conditions and the following disclaimer in the
 *    documentation and/or other materials provided with the distribution.
 *
 * THIS SOFTWARE IS PROVIDED BY THE AUTHOR AND CONTRIBUTORS ``AS IS'' AND
 * ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
 * IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE
 * ARE DISCLAIMED. IN NO EVENT SHALL THE AUTHOR OR CONTRIBUTORS BE LIABLE FOR
 * ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL
 * DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS
 * OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION)
 * HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT
 * LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY
 * OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF
 * SUCH DAMAGE.
 */
#ifndef _MAGIC_H
#define _MAGIC_H

#include <sys/types.h>

#define	MAGIC_NONE		0x0000000 /* No flags */
#define	MAGIC_DEBUG		0x0000001 /* Turn on debugging */
#define	MAGIC_SYMLINK		0x0000002 /* Follow symlinks */
#define	MAGIC_COMPRESS		0x0000004 /* Check inside compressed files */
#define	MAGIC_DEVICES		0x0000008 /* Look at the contents of devices */
#define	MAGIC_MIME_TYPE		0x0000010 /* Return the MIME type */
#define	MAGIC_CONTINUE		0x0000020 /* Return all matches */
#define	MAGIC_CHECK		0x0000040 /* Print warnings to stderr */
#define	MAGIC_PRESERVE_ATIME	0x0000080 /* Restore access time on exit */
#define	MAGIC_RAW		0x0000100 /* Don't convert unprintable chars */
#define	MAGIC_ERROR		0x0000200 /* Handle ENOENT etc as real errors */
#define	MAGIC_MIME_ENCODING	0x0000400 /* Return the MIME encoding */
#define MAGIC_MIME		(MAGIC_MIME_TYPE|MAGIC_MIME_ENCODING)
#define	MAGIC_APPLE		0x0000800 /* Return the Apple creator/type */
#define	MAGIC_EXTENSION		0x1000000 /* Return a /-separated list of
					   * extensions */
#define MAGIC_COMPRESS_TRANSP	0x2000000 /* Check inside compressed files
					   * but not report compression */
#define MAGIC_NO_COMPRESS_FORK	0x4000000 /* Don't allow decompression that
					   * needs to fork */
#define MAGIC_NODESC		(MAGIC_EXTENSION|MAGIC_MIME|MAGIC_APPLE)

#define	MAGIC_NO_CHECK_COMPRESS	0x0001000 /* Don't check for compressed files */
#define	MAGIC_NO_CHECK_TAR	0x0002000 /* Don't check for tar files */
#define	MAGIC_NO_CHECK_SOFT	0x0004000 /* Don't check magic entries */
#define	MAGIC_NO_CHECK_APPTYPE	0x0008000 /* Don't check application type */
#define	MAGIC_NO_CHECK_ELF	0x0010000 /* Don't check for elf details */
#define	MAGIC_NO_CHECK_TEXT	0x0020000 /* Don't check for text files */
#define	MAGIC_NO_CHECK_CDF	0x0040000 /* Don't check for cdf files */
#define MAGIC_NO_CHECK_CSV	0x0080000 /* Don't check for CSV files */
#define	MAGIC_NO_CHECK_TOKENS	0x0100000 /* Don't check tokens */
#define MAGIC_NO_CHECK_ENCODING 0x0200000 /* Don't check text encodings */
#define MAGIC_NO_CHECK_JSON	0x0400000 /* Don't check for JSON files */
#define MAGIC_NO_CHECK_SIMH	0x0800000 /* Don't check for SIMH tape files */

/* No built-in tests; only consult the magic file */
#define MAGIC_NO_CHECK_BUILTIN	( \
	MAGIC_NO_CHECK_COMPRESS	| \
	MAGIC_NO_CHECK_TAR	| \
/*	MAGIC_NO_CHECK_SOFT	| */ \
	MAGIC_NO_CHECK_APPTYPE	| \
	MAGIC_NO_CHECK_ELF	| \
	MAGIC_NO_CHECK_TEXT	| \
	MAGIC_NO_CHECK_CSV	| \
	MAGIC_NO_CHECK_CDF	| \
	MAGIC_NO_CHECK_TOKENS	| \
	MAGIC_NO_CHECK_ENCODING	| \
	MAGIC_NO_CHECK_JSON	| \
	MAGIC_NO_CHECK_SIMH	| \
	0			  \
)

#define MAGIC_SNPRINTB "\177\020\
b\0debug\0\
b\1symlink\0\
b\2compress\0\
b\3devices\0\
b\4mime_type\0\
b\5continue\0\
b\6check\0\
b\7preserve_atime\0\
b\10raw\0\
b\11error\0\
b\12mime_encoding\0\
b\13apple\0\
b\14no_check_compress\0\
b\15no_check_tar\0\
b\16no_check_soft\0\
b\17no_check_apptype\0\
b\20no_check_elf\0\
b\21no_check_text\0\
b\22no_check_cdf\0\
b\23no_check_csv\0\
b\24no_check_tokens\0\
b\25no_check_encoding\0\
b\26no_check_json\0\
b\27no_check_simh\0\
b\30extension\0\
b\31transp_compression\0\
"

/* Defined for backwards compatibility (renamed) */
#define	MAGIC_NO_CHECK_ASCII	MAGIC_NO_CHECK_TEXT

/* Defined for backwards compatibility; do nothing */
#define	MAGIC_NO_CHECK_FORTRAN	0x000000 /* Don't check ascii/fortran */
#define	MAGIC_NO_CHECK_TROFF	0x000000 /* Don't check ascii/troff */

#define MAGIC_VERSION		548	/* This implementation */


#ifdef __cplusplus
extern "C" {
#endif

typedef struct magic_set *magic_t;
magic_t magic_open(int);
void magic_close(magic_t);

const char *magic_getpath(const char *, int);
const char *magic_file(magic_t, const char *);
const char *magic_descriptor(magic_t, int);
const char *magic_buffer(magic_t, const void *, size_t);

const char *magic_error(magic_t);
int magic_getflags(magic_t);
int magic_setflags(magic_t, int);

int magic_version(void);
int magic_load(magic_t, const char *);
int magic_load_buffers(magic_t, void **, size_t *, size_t);

int magic_compile(magic_t, const char *);
int magic_check(magic_t, const char *);
int magic_list(magic_t, const char *);
int magic_errno(magic_t);

#define MAGIC_PARAM_INDIR_MAX		0
#define MAGIC_PARAM_NAME_MAX		1
#define MAGIC_PARAM_ELF_PHNUM_MAX	2
#define MAGIC_PARAM_ELF_SHNUM_MAX	3
#define MAGIC_PARAM_ELF_NOTES_MAX	4
#define MAGIC_PARAM_REGEX_MAX		5
#define	MAGIC_PARAM_BYTES_MAX		6
#define	MAGIC_PARAM_ENCODING_MAX	7
#define	MAGIC_PARAM_ELF_SHSIZE_MAX	8
#define	MAGIC_PARAM_MAGWARN_MAX		9

int magic_setparam(magic_t, int, const void *);
int magic_getparam(magic_t, int, void *);
ssize_t magic_getmaxparam(int);

#ifdef __cplusplus
};
#endif

#endif /* _MAGIC_H */
]==],
        },
        cflags               = {
            "-DHAVE_CONFIG_H", "-Dfmtcheck=magic_priv_fmtcheck",
            "-Dbuffer_apprentice=magic_priv_buffer_apprentice",
            "-Dbuffer_fill=magic_priv_buffer_fill",
            "-Dbuffer_fini=magic_priv_buffer_fini",
            "-Dbuffer_init=magic_priv_buffer_init",
            "-Dcdf_count_chain=magic_priv_cdf_count_chain",
            "-Dcdf_ctime=magic_priv_cdf_ctime",
            "-Dcdf_find_stream=magic_priv_cdf_find_stream",
            "-Dcdf_namecmp=magic_priv_cdf_namecmp",
            "-Dcdf_print_classid=magic_priv_cdf_print_classid",
            "-Dcdf_print_elapsed_time=magic_priv_cdf_print_elapsed_time",
            "-Dcdf_print_property_name=magic_priv_cdf_print_property_name",
            "-Dcdf_read_dir=magic_priv_cdf_read_dir",
            "-Dcdf_read_doc_summary_info=magic_priv_cdf_read_doc_summary_info",
            "-Dcdf_read_header=magic_priv_cdf_read_header",
            "-Dcdf_read_long_sector_chain=magic_priv_cdf_read_long_sector_chain",
            "-Dcdf_read_property_info=magic_priv_cdf_read_property_info",
            "-Dcdf_read_sat=magic_priv_cdf_read_sat",
            "-Dcdf_read_sector=magic_priv_cdf_read_sector",
            "-Dcdf_read_sector_chain=magic_priv_cdf_read_sector_chain",
            "-Dcdf_read_short_sector=magic_priv_cdf_read_short_sector",
            "-Dcdf_read_short_sector_chain=magic_priv_cdf_read_short_sector_chain",
            "-Dcdf_read_short_stream=magic_priv_cdf_read_short_stream",
            "-Dcdf_read_ssat=magic_priv_cdf_read_ssat",
            "-Dcdf_read_summary_info=magic_priv_cdf_read_summary_info",
            "-Dcdf_read_user_stream=magic_priv_cdf_read_user_stream",
            "-Dcdf_swap_class=magic_priv_cdf_swap_class",
            "-Dcdf_swap_dir=magic_priv_cdf_swap_dir",
            "-Dcdf_swap_header=magic_priv_cdf_swap_header",
            "-Dcdf_timespec_to_timestamp=magic_priv_cdf_timespec_to_timestamp",
            "-Dcdf_timestamp_to_timespec=magic_priv_cdf_timestamp_to_timespec",
            "-Dcdf_tole2=magic_priv_cdf_tole2",
            "-Dcdf_tole4=magic_priv_cdf_tole4",
            "-Dcdf_tole8=magic_priv_cdf_tole8",
            "-Dcdf_u16tos8=magic_priv_cdf_u16tos8",
            "-Dcdf_unpack_catalog=magic_priv_cdf_unpack_catalog",
            "-Dcdf_unpack_dir=magic_priv_cdf_unpack_dir",
            "-Dcdf_unpack_header=magic_priv_cdf_unpack_header",
            "-Dcdf_unpack_summary_info=magic_priv_cdf_unpack_summary_info",
            "-Dcdf_zero_stream=magic_priv_cdf_zero_stream",
            "-Dder_cmp=magic_priv_der_cmp",
            "-Dder_offs=magic_priv_der_offs",
            "-Dfile_apprentice=magic_priv_file_apprentice",
            "-Dfile_ascmagic=magic_priv_file_ascmagic",
            "-Dfile_ascmagic_with_encoding=magic_priv_file_ascmagic_with_encoding",
            "-Dfile_badread=magic_priv_file_badread",
            "-Dfile_badseek=magic_priv_file_badseek",
            "-Dfile_bigendian=magic_priv_file_bigendian",
            "-Dfile_buffer=magic_priv_file_buffer",
            "-Dfile_checkfmt=magic_priv_file_checkfmt",
            "-Dfile_check_mem=magic_priv_file_check_mem",
            "-Dfile_clear_closexec=magic_priv_file_clear_closexec",
            "-Dfile_copystr=magic_priv_file_copystr",
            "-Dfile_default=magic_priv_file_default",
            "-Dfile_encoding=magic_priv_file_encoding",
            "-Dfile_error=magic_priv_file_error",
            "-Dfile_fmtdate=magic_priv_file_fmtdate",
            "-Dfile_fmtdatetime=magic_priv_file_fmtdatetime",
            "-Dfile_fmtnum=magic_priv_file_fmtnum",
            "-Dfile_fmttime=magic_priv_file_fmttime",
            "-Dfile_fmtvarint=magic_priv_file_fmtvarint",
            "-Dfile_fsmagic=magic_priv_file_fsmagic",
            "-Dfile_getbuffer=magic_priv_file_getbuffer",
            "-Dfile_is_csv=magic_priv_file_is_csv",
            "-Dfile_is_json=magic_priv_file_is_json",
            "-Dfile_is_simh=magic_priv_file_is_simh",
            "-Dfile_is_tar=magic_priv_file_is_tar",
            "-Dfile_looks_utf8=magic_priv_file_looks_utf8",
            "-Dfile_magerror=magic_priv_file_magerror",
            "-Dfile_magicfind=magic_priv_file_magicfind",
            "-Dfile_magic_strength=magic_priv_file_magic_strength",
            "-Dfile_magwarn=magic_priv_file_magwarn",
            "-Dfile_magwarn1=magic_priv_file_magwarn1",
            "-Dfile_mdump=magic_priv_file_mdump",
            "-Dfile_ms_alloc=magic_priv_file_ms_alloc",
            "-Dfile_ms_free=magic_priv_file_ms_free",
            "-Dfile_names=magic_priv_file_names",
            "-Dfile_nnames=magic_priv_file_nnames",
            "-Dfile_oomem=magic_priv_file_oomem",
            "-Dfile_parse_guid=magic_priv_file_parse_guid",
            "-Dfile_pipe2file=magic_priv_file_pipe2file",
            "-Dfile_pipe_closexec=magic_priv_file_pipe_closexec",
            "-Dfile_pop_buffer=magic_priv_file_pop_buffer",
            "-Dfile_printable=magic_priv_file_printable",
            "-Dfile_print_beguid=magic_priv_file_print_beguid",
            "-Dfile_printedlen=magic_priv_file_printedlen",
            "-Dfile_printf=magic_priv_file_printf",
            "-Dfile_print_leguid=magic_priv_file_print_leguid",
            "-Dfile_pstring_get_length=magic_priv_file_pstring_get_length",
            "-Dfile_pstring_length_size=magic_priv_file_pstring_length_size",
            "-Dfile_push_buffer=magic_priv_file_push_buffer",
            "-Dfile_regcomp=magic_priv_file_regcomp",
            "-Dfile_regexec=magic_priv_file_regexec",
            "-Dfile_regfree=magic_priv_file_regfree",
            "-Dfile_replace=magic_priv_file_replace",
            "-Dfile_reset=magic_priv_file_reset",
            "-Dfile_separator=magic_priv_file_separator",
            "-Dfile_showstr=magic_priv_file_showstr",
            "-Dfile_signextend=magic_priv_file_signextend",
            "-Dfile_softmagic=magic_priv_file_softmagic",
            "-Dfile_strtrim=magic_priv_file_strtrim",
            "-Dfile_trycdf=magic_priv_file_trycdf",
            "-Dfile_tryelf=magic_priv_file_tryelf",
            "-Dfile_varint2uintmax_t=magic_priv_file_varint2uintmax_t",
            "-Dfile_vprintf=magic_priv_file_vprintf",
            "-Dfile_zmagic=magic_priv_file_zmagic",
            "-Dsread=magic_priv_sread",
        },
        sources              = {
            "*/src/buffer.c",
            "*/src/magic.c",
            "*/src/apprentice.c",
            "*/src/softmagic.c",
            "*/src/ascmagic.c",
            "*/src/encoding.c",
            "*/src/compress.c",
            "*/src/is_csv.c",
            "*/src/is_json.c",
            "*/src/is_simh.c",
            "*/src/is_tar.c",
            "*/src/readelf.c",
            "*/src/print.c",
            "*/src/fsmagic.c",
            "*/src/funcs.c",
            "*/src/apptype.c",
            "*/src/der.c",
            "*/src/cdf.c",
            "*/src/cdf_time.c",
            "*/src/readcdf.c",
            "*/src/swap.c",
            "*/src/fmtcheck.c",
        },
        linux                = {
            sources = { "*/src/strlcpy.c", "*/src/strlcat.c" },
            cflags  = {
                "-D_GNU_SOURCE", "-D_FILE_OFFSET_BITS=64",
                "-Dstrlcpy=magic_priv_strlcpy", "-Dstrlcat=magic_priv_strlcat",
            },
            ldflags = { "-lm" },
        },
        runtime              = { deploy = { { from = "file-5.48/magic/Magdir/*", to = "magic.d" } } },
        targets              = { magic = { kind = "lib" } },
        deps                 = {
            ["compat.zlib"] = "^1.3.2", ["compat.bzip2"] = "^1.0.8", ["compat.xz"] = "^5.8.3",
            ["compat.zstd"] = "^1.5.7",
        },
    },
}
