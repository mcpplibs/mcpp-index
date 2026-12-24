-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- sqlite-vec, the vector-search virtual table (vec0) and functions for SQLite, as a static library over
-- compat.sqlite3: built with SQLITE_CORE, so that a program registers it with sqlite3_auto_extension or calls
-- sqlite3_vec_init on a connection. It is not a loadable extension.
-- sqlite-vec.h is upstream's sqlite-vec.h.tmpl with the values of the 0.1.9 release written in; its
-- sqlite3ext.h branch and its dllexport are replaced by what a static, SQLITE_CORE build takes.
-- The optional AVX and NEON paths (SQLITE_VEC_ENABLE_*) are off: they are not chosen at run time.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "sqlite-vec",
    description = "sqlite-vec 0.1.9, vector search for SQLite (static, over compat.sqlite3)",
    licenses    = { "MIT", "Apache-2.0" },
    repo        = "https://github.com/asg017/sqlite-vec",
    type        = "package",

    xpm = {
        linux = {
            ["0.1.9"] = {
                url = {
                    GLOBAL = "https://github.com/asg017/sqlite-vec/archive/refs/tags/v0.1.9.tar.gz",
                    CN = "https://gitcode.com/mcpp-res-1/sqlite-vec/releases/download/0.1.9/sqlite-vec-0.1.9.tar.gz",
                },
                sha256 = "9823e737d9934dcbe85dff75d3fca81018a9beee803d70fa77b16faab5d61dc9",
                -- 1: added CN mirror (gitcode mcpp-res-1); payload byte-identical, sha256 unchanged.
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
        license_files   = { "*/LICENSE-MIT", "*/LICENSE-APACHE" },
        include_dirs    = { "mcpp_generated/include" },
        -- sqlite-vec.c leaves helpers with generic names global (array_append, is_digit, bitmap_new, ...): they
        -- are renamed, so that the static library cannot collide with another library or the program.
        cflags          = {
            "-DSQLITE_CORE", "-DSQLITE_VEC_STATIC",
            "-D_cmp=sqlite_vec___cmp",
            "-Darray_append=sqlite_vec__array_append",
            "-Darray_cleanup=sqlite_vec__array_cleanup",
            "-Darray_init=sqlite_vec__array_init",
            "-Dbitmap_and_inplace=sqlite_vec__bitmap_and_inplace",
            "-Dbitmap_clear=sqlite_vec__bitmap_clear",
            "-Dbitmap_copy=sqlite_vec__bitmap_copy",
            "-Dbitmap_fill=sqlite_vec__bitmap_fill",
            "-Dbitmap_get=sqlite_vec__bitmap_get",
            "-Dbitmap_new=sqlite_vec__bitmap_new",
            "-Dbitmap_new_from=sqlite_vec__bitmap_new_from",
            "-Dbitmap_set=sqlite_vec__bitmap_set",
            "-Densure_vector_match=sqlite_vec__ensure_vector_match",
            "-Dfvec_cleanup_noop=sqlite_vec__fvec_cleanup_noop",
            "-Dis_alpha=sqlite_vec__is_alpha",
            "-Dis_digit=sqlite_vec__is_digit",
            "-Dis_whitespace=sqlite_vec__is_whitespace",
            "-Dmerge_sorted_lists=sqlite_vec__merge_sorted_lists",
            "-Dmin_idx=sqlite_vec__min_idx",
            "-Dnpy_scanner_init=sqlite_vec__npy_scanner_init",
            "-Dnpy_scanner_next=sqlite_vec__npy_scanner_next",
            "-Dnpy_token_next=sqlite_vec__npy_token_next",
            "-Dparse_npy_buffer=sqlite_vec__parse_npy_buffer",
            "-Dparse_npy_file=sqlite_vec__parse_npy_file",
            "-Dparse_npy_header=sqlite_vec__parse_npy_header",
            "-Dsbe_query_knn_data_clear=sqlite_vec__sbe_query_knn_data_clear",
            "-Dtype_name=sqlite_vec__type_name",
            "-Dvec_type_name=sqlite_vec__vec_type_name",
            "-Dvector_byte_size=sqlite_vec__vector_byte_size",
            "-Dvector_cleanup_noop=sqlite_vec__vector_cleanup_noop",
            "-Dvector_column_byte_size=sqlite_vec__vector_column_byte_size",
            "-Dvector_from_value=sqlite_vec__vector_from_value",
            "-Dvector_subtype_name=sqlite_vec__vector_subtype_name",
            "-Dvtab_set_error=sqlite_vec__vtab_set_error",
        },
        sources         = { "*/sqlite-vec.c" },
        generated_files = {
            ["mcpp_generated/include/sqlite-vec.h"] = [==[
#ifndef SQLITE_VEC_H
#define SQLITE_VEC_H

/* mwrap: compat.sqlite-vec is a static library built with SQLITE_CORE, over compat.sqlite3. */
#include "sqlite3.h"

#define SQLITE_VEC_API

#define SQLITE_VEC_VERSION "v0.1.9"
// TODO rm
#define SQLITE_VEC_DATE "2026-03-31T08:01:41Z+0000"
#define SQLITE_VEC_SOURCE "e9f598abfa0c06b328d8fe5da9c3760cce74be10"


#define SQLITE_VEC_VERSION_MAJOR 0
#define SQLITE_VEC_VERSION_MINOR 1
#define SQLITE_VEC_VERSION_PATCH 9

#ifdef __cplusplus
extern "C" {
#endif

SQLITE_VEC_API int sqlite3_vec_init(sqlite3 *db, char **pzErrMsg,
                  const sqlite3_api_routines *pApi);

#ifdef __cplusplus
}  /* end of the 'extern "C"' block */
#endif

#endif /* ifndef SQLITE_VEC_H */
]==],
        },
        -- The source uses u_int8_t and friends of <sys/types.h>, which -std=c11 hides in glibc.
        linux           = { cflags = { "-D_DEFAULT_SOURCE" }, ldflags = { "-lm" } },
        target_cfg      = {
            -- mcpp does not pass c_standard to cl.exe.
            ['cfg(compiler = "msvc")'] = { cflags = { "/std:c17" } },
        },
        targets         = { sqlite_vec = { kind = "lib" } },
        deps            = { ["compat.sqlite3"] = "^3.45.3" },
    },
}
