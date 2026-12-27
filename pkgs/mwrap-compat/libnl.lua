-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- libnl, the netlink protocol library suite: the sources Makefile.am lists for libnl-3, libnl-route-3, libnl-genl-3,
-- libnl-nf-3, libnl-idiag-3 and libnl-xfrm-3, as one static library. Not built: libnl-cli, its loadable modules and
-- the tools.
--
-- Generated once and written here (the release archive has the grammars alone):
--   the parsers of the classifier expressions and packet locations, by Makefile.am's rules run from the source root
--   with GNU Bison 3.8.2 (bison -d -o X_syntax.c X_syntax.y) and flex 2.6.4
--   (flex --header-file=X_grammar.h -o X_grammar.c X_grammar.l), for lib/route/pktloc and lib/route/cls/ematch.
--   tools/compact_descriptor.py took their comments and layout out.
--   config.h: configure's answers. Upstream's default sysconfdir is /usr/local/etc; here it is /etc, as
--   distributions build it.
--
-- Object types (link kinds, qdiscs, classifiers, caches) register themselves from constructors, so every object of
-- the library has to be linked, which mcpp does for a package's sources.
--
-- The library is built with the kernel headers libnl carries (include/linux-private); a program that uses it sees
-- <netlink/...> and the toolchain's kernel headers, as with an installed libnl.
--
-- License: LGPL-2.1-only (COPYING, the sources' SPDX lines); the generated parsers carry Bison's exception. Linux only.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "libnl",
    description = "libnl: netlink sockets, routes, links, traffic control, netfilter and generic netlink",
    licenses    = { "LGPL-2.1-only" },
    repo        = "https://github.com/thom311/libnl",
    type        = "package",

    xpm = {
        linux = {
            ["3.12.0"] = {
                url = {
                    GLOBAL = "https://github.com/thom311/libnl/releases/download/libnl3_12_0/libnl-3.12.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/libnl/releases/download/3.12.0/libnl-3.12.0.tar.gz",
                },
                sha256 = "fc51ca7196f1a3f5fdf6ffd3864b50f4f9c02333be28be4eeca057e103c0dd18",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
    },

    mcpp = {
        language      = "c++23",
        import_std    = false,
        c_standard    = "gnu11",
        license_files = { "*/COPYING" },
        generated_files = {
            ["mcpp_generated/private/config.h"] =
[====[
#ifndef MWRAP_LIBNL_CONFIG_H
#define MWRAP_LIBNL_CONFIG_H
#ifndef _GNU_SOURCE
#define _GNU_SOURCE 1
#endif
#define HAVE_STRERROR_L 1
#if defined(__GLIBC__)
#define HAVE_DECL_GETPROTOBYNAME_R 1
#define HAVE_DECL_GETPROTOBYNUMBER_R 1
#else
#define HAVE_DECL_GETPROTOBYNAME_R 0
#define HAVE_DECL_GETPROTOBYNUMBER_R 0
#endif
#define NL_DEBUG 1
#define _NL_SYSCONFDIR_LIBNL "/etc/libnl"
#endif
]====],
            ["mcpp_generated/parsers/route/pktloc_grammar.c"] =
[====[
#line 2 "lib/route/pktloc_grammar.c"
#include "nl-default.h"
#line 5 "lib/route/pktloc_grammar.c"
#define YY_INT_ALIGNED short int
#define FLEX_SCANNER
#define YY_FLEX_MAJOR_VERSION 2
#define YY_FLEX_MINOR_VERSION 6
#define YY_FLEX_SUBMINOR_VERSION 4
#if YY_FLEX_SUBMINOR_VERSION > 0
#define FLEX_BETA
#endif
#ifdef yy_create_buffer
#define pktloc__create_buffer_ALREADY_DEFINED
#else
#define yy_create_buffer pktloc__create_buffer
#endif
#ifdef yy_delete_buffer
#define pktloc__delete_buffer_ALREADY_DEFINED
#else
#define yy_delete_buffer pktloc__delete_buffer
#endif
#ifdef yy_scan_buffer
#define pktloc__scan_buffer_ALREADY_DEFINED
#else
#define yy_scan_buffer pktloc__scan_buffer
#endif
#ifdef yy_scan_string
#define pktloc__scan_string_ALREADY_DEFINED
#else
#define yy_scan_string pktloc__scan_string
#endif
#ifdef yy_scan_bytes
#define pktloc__scan_bytes_ALREADY_DEFINED
#else
#define yy_scan_bytes pktloc__scan_bytes
#endif
#ifdef yy_init_buffer
#define pktloc__init_buffer_ALREADY_DEFINED
#else
#define yy_init_buffer pktloc__init_buffer
#endif
#ifdef yy_flush_buffer
#define pktloc__flush_buffer_ALREADY_DEFINED
#else
#define yy_flush_buffer pktloc__flush_buffer
#endif
#ifdef yy_load_buffer_state
#define pktloc__load_buffer_state_ALREADY_DEFINED
#else
#define yy_load_buffer_state pktloc__load_buffer_state
#endif
#ifdef yy_switch_to_buffer
#define pktloc__switch_to_buffer_ALREADY_DEFINED
#else
#define yy_switch_to_buffer pktloc__switch_to_buffer
#endif
#ifdef yypush_buffer_state
#define pktloc_push_buffer_state_ALREADY_DEFINED
#else
#define yypush_buffer_state pktloc_push_buffer_state
#endif
#ifdef yypop_buffer_state
#define pktloc_pop_buffer_state_ALREADY_DEFINED
#else
#define yypop_buffer_state pktloc_pop_buffer_state
#endif
#ifdef yyensure_buffer_stack
#define pktloc_ensure_buffer_stack_ALREADY_DEFINED
#else
#define yyensure_buffer_stack pktloc_ensure_buffer_stack
#endif
#ifdef yylex
#define pktloc_lex_ALREADY_DEFINED
#else
#define yylex pktloc_lex
#endif
#ifdef yyrestart
#define pktloc_restart_ALREADY_DEFINED
#else
#define yyrestart pktloc_restart
#endif
#ifdef yylex_init
#define pktloc_lex_init_ALREADY_DEFINED
#else
#define yylex_init pktloc_lex_init
#endif
#ifdef yylex_init_extra
#define pktloc_lex_init_extra_ALREADY_DEFINED
#else
#define yylex_init_extra pktloc_lex_init_extra
#endif
#ifdef yylex_destroy
#define pktloc_lex_destroy_ALREADY_DEFINED
#else
#define yylex_destroy pktloc_lex_destroy
#endif
#ifdef yyget_debug
#define pktloc_get_debug_ALREADY_DEFINED
#else
#define yyget_debug pktloc_get_debug
#endif
#ifdef yyset_debug
#define pktloc_set_debug_ALREADY_DEFINED
#else
#define yyset_debug pktloc_set_debug
#endif
#ifdef yyget_extra
#define pktloc_get_extra_ALREADY_DEFINED
#else
#define yyget_extra pktloc_get_extra
#endif
#ifdef yyset_extra
#define pktloc_set_extra_ALREADY_DEFINED
#else
#define yyset_extra pktloc_set_extra
#endif
#ifdef yyget_in
#define pktloc_get_in_ALREADY_DEFINED
#else
#define yyget_in pktloc_get_in
#endif
#ifdef yyset_in
#define pktloc_set_in_ALREADY_DEFINED
#else
#define yyset_in pktloc_set_in
#endif
#ifdef yyget_out
#define pktloc_get_out_ALREADY_DEFINED
#else
#define yyget_out pktloc_get_out
#endif
#ifdef yyset_out
#define pktloc_set_out_ALREADY_DEFINED
#else
#define yyset_out pktloc_set_out
#endif
#ifdef yyget_leng
#define pktloc_get_leng_ALREADY_DEFINED
#else
#define yyget_leng pktloc_get_leng
#endif
#ifdef yyget_text
#define pktloc_get_text_ALREADY_DEFINED
#else
#define yyget_text pktloc_get_text
#endif
#ifdef yyget_lineno
#define pktloc_get_lineno_ALREADY_DEFINED
#else
#define yyget_lineno pktloc_get_lineno
#endif
#ifdef yyset_lineno
#define pktloc_set_lineno_ALREADY_DEFINED
#else
#define yyset_lineno pktloc_set_lineno
#endif
#ifdef yyget_column
#define pktloc_get_column_ALREADY_DEFINED
#else
#define yyget_column pktloc_get_column
#endif
#ifdef yyset_column
#define pktloc_set_column_ALREADY_DEFINED
#else
#define yyset_column pktloc_set_column
#endif
#ifdef yywrap
#define pktloc_wrap_ALREADY_DEFINED
#else
#define yywrap pktloc_wrap
#endif
#ifdef yyget_lval
#define pktloc_get_lval_ALREADY_DEFINED
#else
#define yyget_lval pktloc_get_lval
#endif
#ifdef yyset_lval
#define pktloc_set_lval_ALREADY_DEFINED
#else
#define yyset_lval pktloc_set_lval
#endif
#ifdef yyget_lloc
#define pktloc_get_lloc_ALREADY_DEFINED
#else
#define yyget_lloc pktloc_get_lloc
#endif
#ifdef yyset_lloc
#define pktloc_set_lloc_ALREADY_DEFINED
#else
#define yyset_lloc pktloc_set_lloc
#endif
#ifdef yyalloc
#define pktloc_alloc_ALREADY_DEFINED
#else
#define yyalloc pktloc_alloc
#endif
#ifdef yyrealloc
#define pktloc_realloc_ALREADY_DEFINED
#else
#define yyrealloc pktloc_realloc
#endif
#ifdef yyfree
#define pktloc_free_ALREADY_DEFINED
#else
#define yyfree pktloc_free
#endif
#include <stdio.h>
#include <string.h>
#include <errno.h>
#include <stdlib.h>
#ifndef FLEXINT_H
#define FLEXINT_H
#if defined (__STDC_VERSION__) && __STDC_VERSION__ >= 199901L
#ifndef __STDC_LIMIT_MACROS
#define __STDC_LIMIT_MACROS 1
#endif
#include <inttypes.h>
typedef int8_t flex_int8_t;
typedef uint8_t flex_uint8_t;
typedef int16_t flex_int16_t;
typedef uint16_t flex_uint16_t;
typedef int32_t flex_int32_t;
typedef uint32_t flex_uint32_t;
#else
typedef signed char flex_int8_t;
typedef short int flex_int16_t;
typedef int flex_int32_t;
typedef unsigned char flex_uint8_t;
typedef unsigned short int flex_uint16_t;
typedef unsigned int flex_uint32_t;
#ifndef INT8_MIN
#define INT8_MIN (-128)
#endif
#ifndef INT16_MIN
#define INT16_MIN (-32767-1)
#endif
#ifndef INT32_MIN
#define INT32_MIN (-2147483647-1)
#endif
#ifndef INT8_MAX
#define INT8_MAX (127)
#endif
#ifndef INT16_MAX
#define INT16_MAX (32767)
#endif
#ifndef INT32_MAX
#define INT32_MAX (2147483647)
#endif
#ifndef UINT8_MAX
#define UINT8_MAX (255U)
#endif
#ifndef UINT16_MAX
#define UINT16_MAX (65535U)
#endif
#ifndef UINT32_MAX
#define UINT32_MAX (4294967295U)
#endif
#ifndef SIZE_MAX
#define SIZE_MAX (~(size_t)0)
#endif
#endif
#endif
#define yyconst const
#if defined(__GNUC__) && __GNUC__ >= 3
#define yynoreturn __attribute__((__noreturn__))
#else
#define yynoreturn
#endif
#define YY_NULL 0
#define YY_SC_TO_UI(c) ((YY_CHAR) (c))
#ifndef YY_TYPEDEF_YY_SCANNER_T
#define YY_TYPEDEF_YY_SCANNER_T
typedef void* yyscan_t;
#endif
#define yyin yyg->yyin_r
#define yyout yyg->yyout_r
#define yyextra yyg->yyextra_r
#define yyleng yyg->yyleng_r
#define yytext yyg->yytext_r
#define yylineno (YY_CURRENT_BUFFER_LVALUE->yy_bs_lineno)
#define yycolumn (YY_CURRENT_BUFFER_LVALUE->yy_bs_column)
#define yy_flex_debug yyg->yy_flex_debug_r
#define BEGIN yyg->yy_start = 1 + 2 *
#define YY_START ((yyg->yy_start - 1) / 2)
#define YYSTATE YY_START
#define YY_STATE_EOF(state) (YY_END_OF_BUFFER + state + 1)
#define YY_NEW_FILE yyrestart( yyin , yyscanner )
#define YY_END_OF_BUFFER_CHAR 0
#ifndef YY_BUF_SIZE
#ifdef __ia64__
#define YY_BUF_SIZE 32768
#else
#define YY_BUF_SIZE 16384
#endif
#endif
#define YY_STATE_BUF_SIZE ((YY_BUF_SIZE + 2) * sizeof(yy_state_type))
#ifndef YY_TYPEDEF_YY_BUFFER_STATE
#define YY_TYPEDEF_YY_BUFFER_STATE
typedef struct yy_buffer_state *YY_BUFFER_STATE;
#endif
#ifndef YY_TYPEDEF_YY_SIZE_T
#define YY_TYPEDEF_YY_SIZE_T
typedef size_t yy_size_t;
#endif
#define EOB_ACT_CONTINUE_SCAN 0
#define EOB_ACT_END_OF_FILE 1
#define EOB_ACT_LAST_MATCH 2
#define YY_LESS_LINENO(n)
#define YY_LINENO_REWIND_TO(ptr)
#define yyless(n) \
do \
{ \
\
int yyless_macro_arg = (n); \
YY_LESS_LINENO(yyless_macro_arg);\
*yy_cp = yyg->yy_hold_char; \
YY_RESTORE_YY_MORE_OFFSET \
yyg->yy_c_buf_p = yy_cp = yy_bp + yyless_macro_arg - YY_MORE_ADJ; \
YY_DO_BEFORE_ACTION; \
} \
while ( 0 )
#define unput(c) yyunput( c, yyg->yytext_ptr , yyscanner )
#ifndef YY_STRUCT_YY_BUFFER_STATE
#define YY_STRUCT_YY_BUFFER_STATE
struct yy_buffer_state
{
FILE *yy_input_file;
char *yy_ch_buf;
char *yy_buf_pos;
int yy_buf_size;
int yy_n_chars;
int yy_is_our_buffer;
int yy_is_interactive;
int yy_at_bol;
int yy_bs_lineno;
int yy_bs_column;
int yy_fill_buffer;
int yy_buffer_status;
#define YY_BUFFER_NEW 0
#define YY_BUFFER_NORMAL 1
#define YY_BUFFER_EOF_PENDING 2
};
#endif
#define YY_CURRENT_BUFFER ( yyg->yy_buffer_stack \
? yyg->yy_buffer_stack[yyg->yy_buffer_stack_top] \
: NULL)
#define YY_CURRENT_BUFFER_LVALUE yyg->yy_buffer_stack[yyg->yy_buffer_stack_top]
void yyrestart ( FILE *input_file , yyscan_t yyscanner );
void yy_switch_to_buffer ( YY_BUFFER_STATE new_buffer , yyscan_t yyscanner );
YY_BUFFER_STATE yy_create_buffer ( FILE *file, int size , yyscan_t yyscanner );
void yy_delete_buffer ( YY_BUFFER_STATE b , yyscan_t yyscanner );
void yy_flush_buffer ( YY_BUFFER_STATE b , yyscan_t yyscanner );
void yypush_buffer_state ( YY_BUFFER_STATE new_buffer , yyscan_t yyscanner );
void yypop_buffer_state ( yyscan_t yyscanner );
static void yyensure_buffer_stack ( yyscan_t yyscanner );
static void yy_load_buffer_state ( yyscan_t yyscanner );
static void yy_init_buffer ( YY_BUFFER_STATE b, FILE *file , yyscan_t yyscanner );
#define YY_FLUSH_BUFFER yy_flush_buffer( YY_CURRENT_BUFFER , yyscanner)
YY_BUFFER_STATE yy_scan_buffer ( char *base, yy_size_t size , yyscan_t yyscanner );
YY_BUFFER_STATE yy_scan_string ( const char *yy_str , yyscan_t yyscanner );
YY_BUFFER_STATE yy_scan_bytes ( const char *bytes, int len , yyscan_t yyscanner );
void *yyalloc ( yy_size_t , yyscan_t yyscanner );
void *yyrealloc ( void *, yy_size_t , yyscan_t yyscanner );
void yyfree ( void * , yyscan_t yyscanner );
#define yy_new_buffer yy_create_buffer
#define yy_set_interactive(is_interactive) \
{ \
if ( ! YY_CURRENT_BUFFER ){ \
yyensure_buffer_stack (yyscanner); \
YY_CURRENT_BUFFER_LVALUE = \
yy_create_buffer( yyin, YY_BUF_SIZE , yyscanner); \
} \
YY_CURRENT_BUFFER_LVALUE->yy_is_interactive = is_interactive; \
}
#define yy_set_bol(at_bol) \
{ \
if ( ! YY_CURRENT_BUFFER ){\
yyensure_buffer_stack (yyscanner); \
YY_CURRENT_BUFFER_LVALUE = \
yy_create_buffer( yyin, YY_BUF_SIZE , yyscanner); \
} \
YY_CURRENT_BUFFER_LVALUE->yy_at_bol = at_bol; \
}
#define YY_AT_BOL() (YY_CURRENT_BUFFER_LVALUE->yy_at_bol)
#define pktloc_wrap(yyscanner) ( 1)
#define YY_SKIP_YYWRAP
typedef flex_uint8_t YY_CHAR;
typedef int yy_state_type;
#define yytext_ptr yytext_r
static yy_state_type yy_get_previous_state ( yyscan_t yyscanner );
static yy_state_type yy_try_NUL_trans ( yy_state_type current_state , yyscan_t yyscanner);
static int yy_get_next_buffer ( yyscan_t yyscanner );
static void yynoreturn yy_fatal_error ( const char* msg , yyscan_t yyscanner );
#define YY_DO_BEFORE_ACTION \
yyg->yytext_ptr = yy_bp; \
yyleng = (int) (yy_cp - yy_bp); \
yyg->yy_hold_char = *yy_cp; \
*yy_cp = '\0'; \
yyg->yy_c_buf_p = yy_cp;
#define YY_NUM_RULES 16
#define YY_END_OF_BUFFER 17
struct yy_trans_info
{
flex_int32_t yy_verify;
flex_int32_t yy_nxt;
};
static const flex_int16_t yy_accept[47] =
{ 0,
0, 0, 17, 15, 1, 2, 5, 3, 3, 15,
15, 15, 15, 15, 15, 15, 1, 2, 2, 3,
15, 15, 12, 15, 15, 15, 15, 15, 15, 6,
4, 10, 15, 11, 14, 15, 7, 8, 9, 15,
15, 15, 15, 15, 13, 0
} ;
static const YY_CHAR yy_ec[256] =
{ 0,
1, 1, 1, 1, 1, 1, 1, 1, 2, 3,
1, 1, 2, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 2, 1, 1, 4, 1, 1, 1, 1, 1,
1, 1, 5, 1, 1, 1, 1, 6, 7, 8,
9, 10, 10, 11, 10, 12, 10, 1, 1, 1,
1, 1, 1, 1, 13, 14, 15, 14, 16, 14,
1, 17, 18, 1, 19, 20, 1, 21, 22, 23,
1, 24, 25, 26, 27, 1, 1, 28, 1, 1,
1, 1, 1, 1, 1, 1, 13, 14, 15, 14,
16, 14, 1, 17, 18, 1, 19, 20, 1, 21,
22, 23, 1, 24, 25, 26, 27, 1, 1, 28,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1
} ;
static const YY_CHAR yy_meta[29] =
{ 0,
1, 2, 3, 1, 2, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1
} ;
static const flex_int16_t yy_base[50] =
{ 0,
0, 0, 86, 0, 27, 29, 87, 29, 57, 58,
60, 64, 65, 18, 36, 0, 44, 47, 0, 52,
52, 62, 0, 57, 51, 53, 62, 63, 65, 0,
0, 0, 37, 0, 0, 34, 0, 0, 0, 29,
30, 29, 26, 18, 0, 87, 31, 68, 70
} ;
static const flex_int16_t yy_def[50] =
{ 0,
46, 1, 46, 47, 46, 48, 46, 47, 8, 47,
47, 47, 47, 47, 47, 47, 46, 48, 49, 8,
47, 47, 47, 47, 47, 47, 47, 47, 47, 47,
21, 47, 47, 47, 47, 47, 47, 47, 47, 47,
47, 47, 47, 47, 47, 0, 46, 46, 46
} ;
static const flex_int16_t yy_nxt[116] =
{ 0,
4, 5, 5, 6, 7, 8, 9, 9, 9, 9,
9, 9, 4, 4, 4, 10, 4, 11, 4, 12,
13, 4, 4, 4, 4, 14, 15, 4, 17, 17,
19, 16, 26, 19, 20, 20, 20, 20, 20, 20,
20, 27, 28, 45, 29, 17, 17, 30, 19, 44,
43, 19, 42, 41, 40, 39, 21, 31, 31, 31,
31, 31, 31, 31, 31, 31, 31, 31, 18, 18,
19, 19, 38, 37, 36, 35, 34, 33, 32, 16,
25, 24, 23, 22, 16, 46, 3, 46, 46, 46,
46, 46, 46, 46, 46, 46, 46, 46, 46, 46,
46, 46, 46, 46, 46, 46, 46, 46, 46, 46,
46, 46, 46, 46, 46
} ;
static const flex_int16_t yy_chk[116] =
{ 0,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 5, 5,
6, 47, 14, 6, 8, 8, 8, 8, 8, 8,
8, 14, 15, 44, 15, 17, 17, 15, 18, 43,
42, 18, 41, 40, 36, 33, 8, 21, 21, 21,
21, 21, 21, 21, 21, 21, 21, 21, 48, 48,
49, 49, 29, 28, 27, 26, 25, 24, 22, 20,
13, 12, 11, 10, 9, 3, 46, 46, 46, 46,
46, 46, 46, 46, 46, 46, 46, 46, 46, 46,
46, 46, 46, 46, 46, 46, 46, 46, 46, 46,
46, 46, 46, 46, 46
} ;
#define REJECT reject_used_but_not_detected
#define yymore() yymore_used_but_not_detected
#define YY_MORE_ADJ 0
#define YY_RESTORE_YY_MORE_OFFSET
#line 1 "lib/route/pktloc_grammar.l"

#line 5 "lib/route/pktloc_grammar.l"
#include <linux/tc_ematch/tc_em_cmp.h>

#include <netlink/netlink.h>
#include <netlink/utils.h>
#include <netlink/route/pktloc.h>

#include "pktloc_syntax.h"

int pktloc_get_column(yyscan_t);
void pktloc_set_column(int, yyscan_t);
#line 705 "lib/route/pktloc_grammar.c"
#define YY_NO_INPUT 1
#line 707 "lib/route/pktloc_grammar.c"
#define INITIAL 0
#ifndef YY_NO_UNISTD_H
#include <unistd.h>
#endif
#ifndef YY_EXTRA_TYPE
#define YY_EXTRA_TYPE void *
#endif
struct yyguts_t
{
YY_EXTRA_TYPE yyextra_r;
FILE *yyin_r, *yyout_r;
size_t yy_buffer_stack_top;
size_t yy_buffer_stack_max;
YY_BUFFER_STATE * yy_buffer_stack;
char yy_hold_char;
int yy_n_chars;
int yyleng_r;
char *yy_c_buf_p;
int yy_init;
int yy_start;
int yy_did_buffer_switch_on_eof;
int yy_start_stack_ptr;
int yy_start_stack_depth;
int *yy_start_stack;
yy_state_type yy_last_accepting_state;
char* yy_last_accepting_cpos;
int yylineno_r;
int yy_flex_debug_r;
char *yytext_r;
int yy_more_flag;
int yy_more_len;
YYSTYPE * yylval_r;
YYLTYPE * yylloc_r;
};
static int yy_init_globals ( yyscan_t yyscanner );
# define yylval yyg->yylval_r
# define yylloc yyg->yylloc_r
int yylex_init (yyscan_t* scanner);
int yylex_init_extra ( YY_EXTRA_TYPE user_defined, yyscan_t* scanner);
int yylex_destroy ( yyscan_t yyscanner );
int yyget_debug ( yyscan_t yyscanner );
void yyset_debug ( int debug_flag , yyscan_t yyscanner );
YY_EXTRA_TYPE yyget_extra ( yyscan_t yyscanner );
void yyset_extra ( YY_EXTRA_TYPE user_defined , yyscan_t yyscanner );
FILE *yyget_in ( yyscan_t yyscanner );
void yyset_in ( FILE * _in_str , yyscan_t yyscanner );
FILE *yyget_out ( yyscan_t yyscanner );
void yyset_out ( FILE * _out_str , yyscan_t yyscanner );
int yyget_leng ( yyscan_t yyscanner );
char *yyget_text ( yyscan_t yyscanner );
int yyget_lineno ( yyscan_t yyscanner );
void yyset_lineno ( int _line_number , yyscan_t yyscanner );
int yyget_column ( yyscan_t yyscanner );
void yyset_column ( int _column_no , yyscan_t yyscanner );
YYSTYPE * yyget_lval ( yyscan_t yyscanner );
void yyset_lval ( YYSTYPE * yylval_param , yyscan_t yyscanner );
YYLTYPE *yyget_lloc ( yyscan_t yyscanner );
void yyset_lloc ( YYLTYPE * yylloc_param , yyscan_t yyscanner );
#ifndef YY_SKIP_YYWRAP
#ifdef __cplusplus
extern "C" int yywrap ( yyscan_t yyscanner );
#else
extern int yywrap ( yyscan_t yyscanner );
#endif
#endif
#ifndef YY_NO_UNPUT
#endif
#ifndef yytext_ptr
static void yy_flex_strncpy ( char *, const char *, int , yyscan_t yyscanner);
#endif
#ifdef YY_NEED_STRLEN
static int yy_flex_strlen ( const char * , yyscan_t yyscanner);
#endif
#ifndef YY_NO_INPUT
#ifdef __cplusplus
static int yyinput ( yyscan_t yyscanner );
#else
static int input ( yyscan_t yyscanner );
#endif
#endif
#ifndef YY_READ_BUF_SIZE
#ifdef __ia64__
#define YY_READ_BUF_SIZE 16384
#else
#define YY_READ_BUF_SIZE 8192
#endif
#endif
#ifndef ECHO
#define ECHO do { if (fwrite( yytext, (size_t) yyleng, 1, yyout )) {} } while (0)
#endif
#ifndef YY_INPUT
#define YY_INPUT(buf,result,max_size) \
if ( YY_CURRENT_BUFFER_LVALUE->yy_is_interactive ) \
{ \
int c = '*'; \
int n; \
for ( n = 0; n < max_size && \
(c = getc( yyin )) != EOF && c != '\n'; ++n ) \
buf[n] = (char) c; \
if ( c == '\n' ) \
buf[n++] = (char) c; \
if ( c == EOF && ferror( yyin ) ) \
YY_FATAL_ERROR( "input in flex scanner failed" ); \
result = n; \
} \
else \
{ \
errno=0; \
while ( (result = (int) fread(buf, 1, (yy_size_t) max_size, yyin)) == 0 && ferror(yyin)) \
{ \
if( errno != EINTR) \
{ \
YY_FATAL_ERROR( "input in flex scanner failed" ); \
break; \
} \
errno=0; \
clearerr(yyin); \
} \
}\
\

#endif
#ifndef yyterminate
#define yyterminate() return YY_NULL
#endif
#ifndef YY_START_STACK_INCR
#define YY_START_STACK_INCR 25
#endif
#ifndef YY_FATAL_ERROR
#define YY_FATAL_ERROR(msg) yy_fatal_error( msg , yyscanner)
#endif
#ifndef YY_DECL
#define YY_DECL_IS_OURS 1
extern int yylex \
(YYSTYPE * yylval_param, YYLTYPE * yylloc_param , yyscan_t yyscanner);
#define YY_DECL int yylex \
(YYSTYPE * yylval_param, YYLTYPE * yylloc_param , yyscan_t yyscanner)
#endif
#ifndef YY_USER_ACTION
#define YY_USER_ACTION
#endif
#ifndef YY_BREAK
#define YY_BREAK break;
#endif
#define YY_RULE_SETUP \
YY_USER_ACTION
YY_DECL
{
yy_state_type yy_current_state;
char *yy_cp, *yy_bp;
int yy_act;
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
yylval = yylval_param;
yylloc = yylloc_param;
if ( !yyg->yy_init )
{
yyg->yy_init = 1;
#ifdef YY_USER_INIT
YY_USER_INIT;
#endif
if ( ! yyg->yy_start )
yyg->yy_start = 1;
if ( ! yyin )
yyin = stdin;
if ( ! yyout )
yyout = stdout;
if ( ! YY_CURRENT_BUFFER ) {
yyensure_buffer_stack (yyscanner);
YY_CURRENT_BUFFER_LVALUE =
yy_create_buffer( yyin, YY_BUF_SIZE , yyscanner);
}
yy_load_buffer_state( yyscanner );
}
{
#line 27 "lib/route/pktloc_grammar.l"


#line 992 "lib/route/pktloc_grammar.c"
while ( 1 )
{
yy_cp = yyg->yy_c_buf_p;
*yy_cp = yyg->yy_hold_char;
yy_bp = yy_cp;
yy_current_state = yyg->yy_start;
yy_match:
do
{
YY_CHAR yy_c = yy_ec[YY_SC_TO_UI(*yy_cp)] ;
if ( yy_accept[yy_current_state] )
{
yyg->yy_last_accepting_state = yy_current_state;
yyg->yy_last_accepting_cpos = yy_cp;
}
while ( yy_chk[yy_base[yy_current_state] + yy_c] != yy_current_state )
{
yy_current_state = (int) yy_def[yy_current_state];
if ( yy_current_state >= 47 )
yy_c = yy_meta[yy_c];
}
yy_current_state = yy_nxt[yy_base[yy_current_state] + yy_c];
++yy_cp;
}
while ( yy_base[yy_current_state] != 87 );
yy_find_action:
yy_act = yy_accept[yy_current_state];
if ( yy_act == 0 )
{
yy_cp = yyg->yy_last_accepting_cpos;
yy_current_state = yyg->yy_last_accepting_state;
yy_act = yy_accept[yy_current_state];
}
YY_DO_BEFORE_ACTION;
do_action:
switch ( yy_act )
{
case 0:
*yy_cp = yyg->yy_hold_char;
yy_cp = yyg->yy_last_accepting_cpos;
yy_current_state = yyg->yy_last_accepting_state;
goto yy_find_action;
case 1:
YY_RULE_SETUP
#line 29 "lib/route/pktloc_grammar.l"

YY_BREAK
case 2:
YY_RULE_SETUP
#line 31 "lib/route/pktloc_grammar.l"

YY_BREAK
case 3:
#line 34 "lib/route/pktloc_grammar.l"
case 4:
YY_RULE_SETUP
#line 34 "lib/route/pktloc_grammar.l"
{
yylval->i = strtoul(yytext, NULL, 0);
return NUMBER;
}
YY_BREAK
case 5:
YY_RULE_SETUP
#line 39 "lib/route/pktloc_grammar.l"
{ return yylval->i = yytext[0]; }
YY_BREAK
case 6:
YY_RULE_SETUP
#line 41 "lib/route/pktloc_grammar.l"
{ yylval->i = TCF_EM_ALIGN_U8; return ALIGN; }
YY_BREAK
case 7:
YY_RULE_SETUP
#line 42 "lib/route/pktloc_grammar.l"
{ yylval->i = TCF_EM_ALIGN_U16; return ALIGN; }
YY_BREAK
case 8:
YY_RULE_SETUP
#line 43 "lib/route/pktloc_grammar.l"
{ yylval->i = TCF_EM_ALIGN_U32; return ALIGN; }
YY_BREAK
case 9:
#line 46 "lib/route/pktloc_grammar.l"
case 10:
YY_RULE_SETUP
#line 46 "lib/route/pktloc_grammar.l"
{ yylval->i = TCF_LAYER_LINK; return LAYER; }
YY_BREAK
case 11:
#line 48 "lib/route/pktloc_grammar.l"
case 12:
YY_RULE_SETUP
#line 48 "lib/route/pktloc_grammar.l"
{ yylval->i = TCF_LAYER_NETWORK; return LAYER; }
YY_BREAK
case 13:
#line 50 "lib/route/pktloc_grammar.l"
case 14:
YY_RULE_SETUP
#line 50 "lib/route/pktloc_grammar.l"
{ yylval->i = TCF_LAYER_TRANSPORT; return LAYER; }
YY_BREAK
case 15:
YY_RULE_SETUP
#line 53 "lib/route/pktloc_grammar.l"
{
yylval->s = strdup(yytext);
if (yylval->s == NULL)
return ERROR;
return NAME;
}
YY_BREAK
case 16:
YY_RULE_SETUP
#line 59 "lib/route/pktloc_grammar.l"
ECHO;
YY_BREAK
#line 1126 "lib/route/pktloc_grammar.c"
case YY_STATE_EOF(INITIAL):
yyterminate();
case YY_END_OF_BUFFER:
{
int yy_amount_of_matched_text = (int) (yy_cp - yyg->yytext_ptr) - 1;
*yy_cp = yyg->yy_hold_char;
YY_RESTORE_YY_MORE_OFFSET
if ( YY_CURRENT_BUFFER_LVALUE->yy_buffer_status == YY_BUFFER_NEW )
{
yyg->yy_n_chars = YY_CURRENT_BUFFER_LVALUE->yy_n_chars;
YY_CURRENT_BUFFER_LVALUE->yy_input_file = yyin;
YY_CURRENT_BUFFER_LVALUE->yy_buffer_status = YY_BUFFER_NORMAL;
}
if ( yyg->yy_c_buf_p <= &YY_CURRENT_BUFFER_LVALUE->yy_ch_buf[yyg->yy_n_chars] )
{
yy_state_type yy_next_state;
yyg->yy_c_buf_p = yyg->yytext_ptr + yy_amount_of_matched_text;
yy_current_state = yy_get_previous_state( yyscanner );
yy_next_state = yy_try_NUL_trans( yy_current_state , yyscanner);
yy_bp = yyg->yytext_ptr + YY_MORE_ADJ;
if ( yy_next_state )
{
yy_cp = ++yyg->yy_c_buf_p;
yy_current_state = yy_next_state;
goto yy_match;
}
else
{
yy_cp = yyg->yy_c_buf_p;
goto yy_find_action;
}
}
else switch ( yy_get_next_buffer( yyscanner ) )
{
case EOB_ACT_END_OF_FILE:
{
yyg->yy_did_buffer_switch_on_eof = 0;
if ( yywrap( yyscanner ) )
{
yyg->yy_c_buf_p = yyg->yytext_ptr + YY_MORE_ADJ;
yy_act = YY_STATE_EOF(YY_START);
goto do_action;
}
else
{
if ( ! yyg->yy_did_buffer_switch_on_eof )
YY_NEW_FILE;
}
break;
}
case EOB_ACT_CONTINUE_SCAN:
yyg->yy_c_buf_p =
yyg->yytext_ptr + yy_amount_of_matched_text;
yy_current_state = yy_get_previous_state( yyscanner );
yy_cp = yyg->yy_c_buf_p;
yy_bp = yyg->yytext_ptr + YY_MORE_ADJ;
goto yy_match;
case EOB_ACT_LAST_MATCH:
yyg->yy_c_buf_p =
&YY_CURRENT_BUFFER_LVALUE->yy_ch_buf[yyg->yy_n_chars];
yy_current_state = yy_get_previous_state( yyscanner );
yy_cp = yyg->yy_c_buf_p;
yy_bp = yyg->yytext_ptr + YY_MORE_ADJ;
goto yy_find_action;
}
break;
}
default:
YY_FATAL_ERROR(
"fatal flex scanner internal error--no action found" );
}
}
}
}
static int yy_get_next_buffer (yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
char *dest = YY_CURRENT_BUFFER_LVALUE->yy_ch_buf;
char *source = yyg->yytext_ptr;
int number_to_move, i;
int ret_val;
if ( yyg->yy_c_buf_p > &YY_CURRENT_BUFFER_LVALUE->yy_ch_buf[yyg->yy_n_chars + 1] )
YY_FATAL_ERROR(
"fatal flex scanner internal error--end of buffer missed" );
if ( YY_CURRENT_BUFFER_LVALUE->yy_fill_buffer == 0 )
{
if ( yyg->yy_c_buf_p - yyg->yytext_ptr - YY_MORE_ADJ == 1 )
{
return EOB_ACT_END_OF_FILE;
}
else
{
return EOB_ACT_LAST_MATCH;
}
}
number_to_move = (int) (yyg->yy_c_buf_p - yyg->yytext_ptr - 1);
for ( i = 0; i < number_to_move; ++i )
*(dest++) = *(source++);
if ( YY_CURRENT_BUFFER_LVALUE->yy_buffer_status == YY_BUFFER_EOF_PENDING )
YY_CURRENT_BUFFER_LVALUE->yy_n_chars = yyg->yy_n_chars = 0;
else
{
int num_to_read =
YY_CURRENT_BUFFER_LVALUE->yy_buf_size - number_to_move - 1;
while ( num_to_read <= 0 )
{
YY_BUFFER_STATE b = YY_CURRENT_BUFFER_LVALUE;
int yy_c_buf_p_offset =
(int) (yyg->yy_c_buf_p - b->yy_ch_buf);
if ( b->yy_is_our_buffer )
{
int new_size = b->yy_buf_size * 2;
if ( new_size <= 0 )
b->yy_buf_size += b->yy_buf_size / 8;
else
b->yy_buf_size *= 2;
b->yy_ch_buf = (char *)
yyrealloc( (void *) b->yy_ch_buf,
(yy_size_t) (b->yy_buf_size + 2) , yyscanner );
}
else
b->yy_ch_buf = NULL;
if ( ! b->yy_ch_buf )
YY_FATAL_ERROR(
"fatal error - scanner input buffer overflow" );
yyg->yy_c_buf_p = &b->yy_ch_buf[yy_c_buf_p_offset];
num_to_read = YY_CURRENT_BUFFER_LVALUE->yy_buf_size -
number_to_move - 1;
}
if ( num_to_read > YY_READ_BUF_SIZE )
num_to_read = YY_READ_BUF_SIZE;
YY_INPUT( (&YY_CURRENT_BUFFER_LVALUE->yy_ch_buf[number_to_move]),
yyg->yy_n_chars, num_to_read );
YY_CURRENT_BUFFER_LVALUE->yy_n_chars = yyg->yy_n_chars;
}
if ( yyg->yy_n_chars == 0 )
{
if ( number_to_move == YY_MORE_ADJ )
{
ret_val = EOB_ACT_END_OF_FILE;
yyrestart( yyin , yyscanner);
}
else
{
ret_val = EOB_ACT_LAST_MATCH;
YY_CURRENT_BUFFER_LVALUE->yy_buffer_status =
YY_BUFFER_EOF_PENDING;
}
}
else
ret_val = EOB_ACT_CONTINUE_SCAN;
if ((yyg->yy_n_chars + number_to_move) > YY_CURRENT_BUFFER_LVALUE->yy_buf_size) {
int new_size = yyg->yy_n_chars + number_to_move + (yyg->yy_n_chars >> 1);
YY_CURRENT_BUFFER_LVALUE->yy_ch_buf = (char *) yyrealloc(
(void *) YY_CURRENT_BUFFER_LVALUE->yy_ch_buf, (yy_size_t) new_size , yyscanner );
if ( ! YY_CURRENT_BUFFER_LVALUE->yy_ch_buf )
YY_FATAL_ERROR( "out of dynamic memory in yy_get_next_buffer()" );
YY_CURRENT_BUFFER_LVALUE->yy_buf_size = (int) (new_size - 2);
}
yyg->yy_n_chars += number_to_move;
YY_CURRENT_BUFFER_LVALUE->yy_ch_buf[yyg->yy_n_chars] = YY_END_OF_BUFFER_CHAR;
YY_CURRENT_BUFFER_LVALUE->yy_ch_buf[yyg->yy_n_chars + 1] = YY_END_OF_BUFFER_CHAR;
yyg->yytext_ptr = &YY_CURRENT_BUFFER_LVALUE->yy_ch_buf[0];
return ret_val;
}
static yy_state_type yy_get_previous_state (yyscan_t yyscanner)
{
yy_state_type yy_current_state;
char *yy_cp;
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
yy_current_state = yyg->yy_start;
for ( yy_cp = yyg->yytext_ptr + YY_MORE_ADJ; yy_cp < yyg->yy_c_buf_p; ++yy_cp )
{
YY_CHAR yy_c = (*yy_cp ? yy_ec[YY_SC_TO_UI(*yy_cp)] : 1);
if ( yy_accept[yy_current_state] )
{
yyg->yy_last_accepting_state = yy_current_state;
yyg->yy_last_accepting_cpos = yy_cp;
}
while ( yy_chk[yy_base[yy_current_state] + yy_c] != yy_current_state )
{
yy_current_state = (int) yy_def[yy_current_state];
if ( yy_current_state >= 47 )
yy_c = yy_meta[yy_c];
}
yy_current_state = yy_nxt[yy_base[yy_current_state] + yy_c];
}
return yy_current_state;
}
static yy_state_type yy_try_NUL_trans (yy_state_type yy_current_state , yyscan_t yyscanner)
{
int yy_is_jam;
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
char *yy_cp = yyg->yy_c_buf_p;
YY_CHAR yy_c = 1;
if ( yy_accept[yy_current_state] )
{
yyg->yy_last_accepting_state = yy_current_state;
yyg->yy_last_accepting_cpos = yy_cp;
}
while ( yy_chk[yy_base[yy_current_state] + yy_c] != yy_current_state )
{
yy_current_state = (int) yy_def[yy_current_state];
if ( yy_current_state >= 47 )
yy_c = yy_meta[yy_c];
}
yy_current_state = yy_nxt[yy_base[yy_current_state] + yy_c];
yy_is_jam = (yy_current_state == 46);
(void)yyg;
return yy_is_jam ? 0 : yy_current_state;
}
#ifndef YY_NO_UNPUT
#endif
#ifndef YY_NO_INPUT
#ifdef __cplusplus
static int yyinput (yyscan_t yyscanner)
#else
static int input (yyscan_t yyscanner)
#endif
{
int c;
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
*yyg->yy_c_buf_p = yyg->yy_hold_char;
if ( *yyg->yy_c_buf_p == YY_END_OF_BUFFER_CHAR )
{
if ( yyg->yy_c_buf_p < &YY_CURRENT_BUFFER_LVALUE->yy_ch_buf[yyg->yy_n_chars] )
*yyg->yy_c_buf_p = '\0';
else
{
int offset = (int) (yyg->yy_c_buf_p - yyg->yytext_ptr);
++yyg->yy_c_buf_p;
switch ( yy_get_next_buffer( yyscanner ) )
{
case EOB_ACT_LAST_MATCH:
yyrestart( yyin , yyscanner);
case EOB_ACT_END_OF_FILE:
{
if ( yywrap( yyscanner ) )
return 0;
if ( ! yyg->yy_did_buffer_switch_on_eof )
YY_NEW_FILE;
#ifdef __cplusplus
return yyinput(yyscanner);
#else
return input(yyscanner);
#endif
}
case EOB_ACT_CONTINUE_SCAN:
yyg->yy_c_buf_p = yyg->yytext_ptr + offset;
break;
}
}
}
c = *(unsigned char *) yyg->yy_c_buf_p;
*yyg->yy_c_buf_p = '\0';
yyg->yy_hold_char = *++yyg->yy_c_buf_p;
return c;
}
#endif
void yyrestart (FILE * input_file , yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
if ( ! YY_CURRENT_BUFFER ){
yyensure_buffer_stack (yyscanner);
YY_CURRENT_BUFFER_LVALUE =
yy_create_buffer( yyin, YY_BUF_SIZE , yyscanner);
}
yy_init_buffer( YY_CURRENT_BUFFER, input_file , yyscanner);
yy_load_buffer_state( yyscanner );
}
void yy_switch_to_buffer (YY_BUFFER_STATE new_buffer , yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
yyensure_buffer_stack (yyscanner);
if ( YY_CURRENT_BUFFER == new_buffer )
return;
if ( YY_CURRENT_BUFFER )
{
*yyg->yy_c_buf_p = yyg->yy_hold_char;
YY_CURRENT_BUFFER_LVALUE->yy_buf_pos = yyg->yy_c_buf_p;
YY_CURRENT_BUFFER_LVALUE->yy_n_chars = yyg->yy_n_chars;
}
YY_CURRENT_BUFFER_LVALUE = new_buffer;
yy_load_buffer_state( yyscanner );
yyg->yy_did_buffer_switch_on_eof = 1;
}
static void yy_load_buffer_state (yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
yyg->yy_n_chars = YY_CURRENT_BUFFER_LVALUE->yy_n_chars;
yyg->yytext_ptr = yyg->yy_c_buf_p = YY_CURRENT_BUFFER_LVALUE->yy_buf_pos;
yyin = YY_CURRENT_BUFFER_LVALUE->yy_input_file;
yyg->yy_hold_char = *yyg->yy_c_buf_p;
}
YY_BUFFER_STATE yy_create_buffer (FILE * file, int size , yyscan_t yyscanner)
{
YY_BUFFER_STATE b;
b = (YY_BUFFER_STATE) yyalloc( sizeof( struct yy_buffer_state ) , yyscanner );
if ( ! b )
YY_FATAL_ERROR( "out of dynamic memory in yy_create_buffer()" );
b->yy_buf_size = size;
b->yy_ch_buf = (char *) yyalloc( (yy_size_t) (b->yy_buf_size + 2) , yyscanner );
if ( ! b->yy_ch_buf )
YY_FATAL_ERROR( "out of dynamic memory in yy_create_buffer()" );
b->yy_is_our_buffer = 1;
yy_init_buffer( b, file , yyscanner);
return b;
}
void yy_delete_buffer (YY_BUFFER_STATE b , yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
if ( ! b )
return;
if ( b == YY_CURRENT_BUFFER )
YY_CURRENT_BUFFER_LVALUE = (YY_BUFFER_STATE) 0;
if ( b->yy_is_our_buffer )
yyfree( (void *) b->yy_ch_buf , yyscanner );
yyfree( (void *) b , yyscanner );
}
static void yy_init_buffer (YY_BUFFER_STATE b, FILE * file , yyscan_t yyscanner)
{
int oerrno = errno;
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
yy_flush_buffer( b , yyscanner);
b->yy_input_file = file;
b->yy_fill_buffer = 1;
if (b != YY_CURRENT_BUFFER){
b->yy_bs_lineno = 1;
b->yy_bs_column = 0;
}
b->yy_is_interactive = file ? (isatty( fileno(file) ) > 0) : 0;
errno = oerrno;
}
void yy_flush_buffer (YY_BUFFER_STATE b , yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
if ( ! b )
return;
b->yy_n_chars = 0;
b->yy_ch_buf[0] = YY_END_OF_BUFFER_CHAR;
b->yy_ch_buf[1] = YY_END_OF_BUFFER_CHAR;
b->yy_buf_pos = &b->yy_ch_buf[0];
b->yy_at_bol = 1;
b->yy_buffer_status = YY_BUFFER_NEW;
if ( b == YY_CURRENT_BUFFER )
yy_load_buffer_state( yyscanner );
}
void yypush_buffer_state (YY_BUFFER_STATE new_buffer , yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
if (new_buffer == NULL)
return;
yyensure_buffer_stack(yyscanner);
if ( YY_CURRENT_BUFFER )
{
*yyg->yy_c_buf_p = yyg->yy_hold_char;
YY_CURRENT_BUFFER_LVALUE->yy_buf_pos = yyg->yy_c_buf_p;
YY_CURRENT_BUFFER_LVALUE->yy_n_chars = yyg->yy_n_chars;
}
if (YY_CURRENT_BUFFER)
yyg->yy_buffer_stack_top++;
YY_CURRENT_BUFFER_LVALUE = new_buffer;
yy_load_buffer_state( yyscanner );
yyg->yy_did_buffer_switch_on_eof = 1;
}
void yypop_buffer_state (yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
if (!YY_CURRENT_BUFFER)
return;
yy_delete_buffer(YY_CURRENT_BUFFER , yyscanner);
YY_CURRENT_BUFFER_LVALUE = NULL;
if (yyg->yy_buffer_stack_top > 0)
--yyg->yy_buffer_stack_top;
if (YY_CURRENT_BUFFER) {
yy_load_buffer_state( yyscanner );
yyg->yy_did_buffer_switch_on_eof = 1;
}
}
static void yyensure_buffer_stack (yyscan_t yyscanner)
{
yy_size_t num_to_alloc;
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
if (!yyg->yy_buffer_stack) {
num_to_alloc = 1;
yyg->yy_buffer_stack = (struct yy_buffer_state**)yyalloc
(num_to_alloc * sizeof(struct yy_buffer_state*)
, yyscanner);
if ( ! yyg->yy_buffer_stack )
YY_FATAL_ERROR( "out of dynamic memory in yyensure_buffer_stack()" );
memset(yyg->yy_buffer_stack, 0, num_to_alloc * sizeof(struct yy_buffer_state*));
yyg->yy_buffer_stack_max = num_to_alloc;
yyg->yy_buffer_stack_top = 0;
return;
}
if (yyg->yy_buffer_stack_top >= (yyg->yy_buffer_stack_max) - 1){
yy_size_t grow_size = 8 ;
num_to_alloc = yyg->yy_buffer_stack_max + grow_size;
yyg->yy_buffer_stack = (struct yy_buffer_state**)yyrealloc
(yyg->yy_buffer_stack,
num_to_alloc * sizeof(struct yy_buffer_state*)
, yyscanner);
if ( ! yyg->yy_buffer_stack )
YY_FATAL_ERROR( "out of dynamic memory in yyensure_buffer_stack()" );
memset(yyg->yy_buffer_stack + yyg->yy_buffer_stack_max, 0, grow_size * sizeof(struct yy_buffer_state*));
yyg->yy_buffer_stack_max = num_to_alloc;
}
}
YY_BUFFER_STATE yy_scan_buffer (char * base, yy_size_t size , yyscan_t yyscanner)
{
YY_BUFFER_STATE b;
if ( size < 2 ||
base[size-2] != YY_END_OF_BUFFER_CHAR ||
base[size-1] != YY_END_OF_BUFFER_CHAR )
return NULL;
b = (YY_BUFFER_STATE) yyalloc( sizeof( struct yy_buffer_state ) , yyscanner );
if ( ! b )
YY_FATAL_ERROR( "out of dynamic memory in yy_scan_buffer()" );
b->yy_buf_size = (int) (size - 2);
b->yy_buf_pos = b->yy_ch_buf = base;
b->yy_is_our_buffer = 0;
b->yy_input_file = NULL;
b->yy_n_chars = b->yy_buf_size;
b->yy_is_interactive = 0;
b->yy_at_bol = 1;
b->yy_fill_buffer = 0;
b->yy_buffer_status = YY_BUFFER_NEW;
yy_switch_to_buffer( b , yyscanner );
return b;
}
YY_BUFFER_STATE yy_scan_string (const char * yystr , yyscan_t yyscanner)
{
return yy_scan_bytes( yystr, (int) strlen(yystr) , yyscanner);
}
YY_BUFFER_STATE yy_scan_bytes (const char * yybytes, int _yybytes_len , yyscan_t yyscanner)
{
YY_BUFFER_STATE b;
char *buf;
yy_size_t n;
int i;
n = (yy_size_t) (_yybytes_len + 2);
buf = (char *) yyalloc( n , yyscanner );
if ( ! buf )
YY_FATAL_ERROR( "out of dynamic memory in yy_scan_bytes()" );
for ( i = 0; i < _yybytes_len; ++i )
buf[i] = yybytes[i];
buf[_yybytes_len] = buf[_yybytes_len+1] = YY_END_OF_BUFFER_CHAR;
b = yy_scan_buffer( buf, n , yyscanner);
if ( ! b )
YY_FATAL_ERROR( "bad buffer in yy_scan_bytes()" );
b->yy_is_our_buffer = 1;
return b;
}
#ifndef YY_EXIT_FAILURE
#define YY_EXIT_FAILURE 2
#endif
static void yynoreturn yy_fatal_error (const char* msg , yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
(void)yyg;
fprintf( stderr, "%s\n", msg );
exit( YY_EXIT_FAILURE );
}
#undef yyless
#define yyless(n) \
do \
{ \
\
int yyless_macro_arg = (n); \
YY_LESS_LINENO(yyless_macro_arg);\
yytext[yyleng] = yyg->yy_hold_char; \
yyg->yy_c_buf_p = yytext + yyless_macro_arg; \
yyg->yy_hold_char = *yyg->yy_c_buf_p; \
*yyg->yy_c_buf_p = '\0'; \
yyleng = yyless_macro_arg; \
} \
while ( 0 )
YY_EXTRA_TYPE yyget_extra (yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
return yyextra;
}
int yyget_lineno (yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
if (! YY_CURRENT_BUFFER)
return 0;
return yylineno;
}
int yyget_column (yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
if (! YY_CURRENT_BUFFER)
return 0;
return yycolumn;
}
FILE *yyget_in (yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
return yyin;
}
FILE *yyget_out (yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
return yyout;
}
int yyget_leng (yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
return yyleng;
}
char *yyget_text (yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
return yytext;
}
void yyset_extra (YY_EXTRA_TYPE user_defined , yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
yyextra = user_defined ;
}
void yyset_lineno (int _line_number , yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
if (! YY_CURRENT_BUFFER )
YY_FATAL_ERROR( "yyset_lineno called with no buffer" );
yylineno = _line_number;
}
void yyset_column (int _column_no , yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
if (! YY_CURRENT_BUFFER )
YY_FATAL_ERROR( "yyset_column called with no buffer" );
yycolumn = _column_no;
}
void yyset_in (FILE * _in_str , yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
yyin = _in_str ;
}
void yyset_out (FILE * _out_str , yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
yyout = _out_str ;
}
int yyget_debug (yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
return yy_flex_debug;
}
void yyset_debug (int _bdebug , yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
yy_flex_debug = _bdebug ;
}
YYSTYPE * yyget_lval (yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
return yylval;
}
void yyset_lval (YYSTYPE * yylval_param , yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
yylval = yylval_param;
}
YYLTYPE *yyget_lloc (yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
return yylloc;
}
void yyset_lloc (YYLTYPE * yylloc_param , yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
yylloc = yylloc_param;
}
int yylex_init(yyscan_t* ptr_yy_globals)
{
if (ptr_yy_globals == NULL){
errno = EINVAL;
return 1;
}
*ptr_yy_globals = (yyscan_t) yyalloc ( sizeof( struct yyguts_t ), NULL );
if (*ptr_yy_globals == NULL){
errno = ENOMEM;
return 1;
}
memset(*ptr_yy_globals,0x00,sizeof(struct yyguts_t));
return yy_init_globals ( *ptr_yy_globals );
}
int yylex_init_extra( YY_EXTRA_TYPE yy_user_defined, yyscan_t* ptr_yy_globals )
{
struct yyguts_t dummy_yyguts;
yyset_extra (yy_user_defined, &dummy_yyguts);
if (ptr_yy_globals == NULL){
errno = EINVAL;
return 1;
}
*ptr_yy_globals = (yyscan_t) yyalloc ( sizeof( struct yyguts_t ), &dummy_yyguts );
if (*ptr_yy_globals == NULL){
errno = ENOMEM;
return 1;
}
memset(*ptr_yy_globals,0x00,sizeof(struct yyguts_t));
yyset_extra (yy_user_defined, *ptr_yy_globals);
return yy_init_globals ( *ptr_yy_globals );
}
static int yy_init_globals (yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
yyg->yy_buffer_stack = NULL;
yyg->yy_buffer_stack_top = 0;
yyg->yy_buffer_stack_max = 0;
yyg->yy_c_buf_p = NULL;
yyg->yy_init = 0;
yyg->yy_start = 0;
yyg->yy_start_stack_ptr = 0;
yyg->yy_start_stack_depth = 0;
yyg->yy_start_stack = NULL;
#ifdef YY_STDINIT
yyin = stdin;
yyout = stdout;
#else
yyin = NULL;
yyout = NULL;
#endif
return 0;
}
int yylex_destroy (yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
while(YY_CURRENT_BUFFER){
yy_delete_buffer( YY_CURRENT_BUFFER , yyscanner );
YY_CURRENT_BUFFER_LVALUE = NULL;
yypop_buffer_state(yyscanner);
}
yyfree(yyg->yy_buffer_stack , yyscanner);
yyg->yy_buffer_stack = NULL;
yyfree( yyg->yy_start_stack , yyscanner );
yyg->yy_start_stack = NULL;
yy_init_globals( yyscanner);
yyfree ( yyscanner , yyscanner );
yyscanner = NULL;
return 0;
}
#ifndef yytext_ptr
static void yy_flex_strncpy (char* s1, const char * s2, int n , yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
(void)yyg;
int i;
for ( i = 0; i < n; ++i )
s1[i] = s2[i];
}
#endif
#ifdef YY_NEED_STRLEN
static int yy_flex_strlen (const char * s , yyscan_t yyscanner)
{
int n;
for ( n = 0; s[n]; ++n )
;
return n;
}
#endif
void *yyalloc (yy_size_t size , yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
(void)yyg;
return malloc(size);
}
void *yyrealloc (void * ptr, yy_size_t size , yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
(void)yyg;
return realloc(ptr, size);
}
void yyfree (void * ptr , yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
(void)yyg;
free( (char *) ptr );
}
#define YYTABLES_NAME "yytables"
#line 59 "lib/route/pktloc_grammar.l"
]====],
            ["mcpp_generated/parsers/route/pktloc_grammar.h"] =
[====[
#ifndef pktloc_HEADER_H
#define pktloc_HEADER_H 1
#define pktloc_IN_HEADER 1
#line 6 "lib/route/pktloc_grammar.h"
#include "nl-default.h"
#line 9 "lib/route/pktloc_grammar.h"
#define YY_INT_ALIGNED short int
#define FLEX_SCANNER
#define YY_FLEX_MAJOR_VERSION 2
#define YY_FLEX_MINOR_VERSION 6
#define YY_FLEX_SUBMINOR_VERSION 4
#if YY_FLEX_SUBMINOR_VERSION > 0
#define FLEX_BETA
#endif
#ifdef yy_create_buffer
#define pktloc__create_buffer_ALREADY_DEFINED
#else
#define yy_create_buffer pktloc__create_buffer
#endif
#ifdef yy_delete_buffer
#define pktloc__delete_buffer_ALREADY_DEFINED
#else
#define yy_delete_buffer pktloc__delete_buffer
#endif
#ifdef yy_scan_buffer
#define pktloc__scan_buffer_ALREADY_DEFINED
#else
#define yy_scan_buffer pktloc__scan_buffer
#endif
#ifdef yy_scan_string
#define pktloc__scan_string_ALREADY_DEFINED
#else
#define yy_scan_string pktloc__scan_string
#endif
#ifdef yy_scan_bytes
#define pktloc__scan_bytes_ALREADY_DEFINED
#else
#define yy_scan_bytes pktloc__scan_bytes
#endif
#ifdef yy_init_buffer
#define pktloc__init_buffer_ALREADY_DEFINED
#else
#define yy_init_buffer pktloc__init_buffer
#endif
#ifdef yy_flush_buffer
#define pktloc__flush_buffer_ALREADY_DEFINED
#else
#define yy_flush_buffer pktloc__flush_buffer
#endif
#ifdef yy_load_buffer_state
#define pktloc__load_buffer_state_ALREADY_DEFINED
#else
#define yy_load_buffer_state pktloc__load_buffer_state
#endif
#ifdef yy_switch_to_buffer
#define pktloc__switch_to_buffer_ALREADY_DEFINED
#else
#define yy_switch_to_buffer pktloc__switch_to_buffer
#endif
#ifdef yypush_buffer_state
#define pktloc_push_buffer_state_ALREADY_DEFINED
#else
#define yypush_buffer_state pktloc_push_buffer_state
#endif
#ifdef yypop_buffer_state
#define pktloc_pop_buffer_state_ALREADY_DEFINED
#else
#define yypop_buffer_state pktloc_pop_buffer_state
#endif
#ifdef yyensure_buffer_stack
#define pktloc_ensure_buffer_stack_ALREADY_DEFINED
#else
#define yyensure_buffer_stack pktloc_ensure_buffer_stack
#endif
#ifdef yylex
#define pktloc_lex_ALREADY_DEFINED
#else
#define yylex pktloc_lex
#endif
#ifdef yyrestart
#define pktloc_restart_ALREADY_DEFINED
#else
#define yyrestart pktloc_restart
#endif
#ifdef yylex_init
#define pktloc_lex_init_ALREADY_DEFINED
#else
#define yylex_init pktloc_lex_init
#endif
#ifdef yylex_init_extra
#define pktloc_lex_init_extra_ALREADY_DEFINED
#else
#define yylex_init_extra pktloc_lex_init_extra
#endif
#ifdef yylex_destroy
#define pktloc_lex_destroy_ALREADY_DEFINED
#else
#define yylex_destroy pktloc_lex_destroy
#endif
#ifdef yyget_debug
#define pktloc_get_debug_ALREADY_DEFINED
#else
#define yyget_debug pktloc_get_debug
#endif
#ifdef yyset_debug
#define pktloc_set_debug_ALREADY_DEFINED
#else
#define yyset_debug pktloc_set_debug
#endif
#ifdef yyget_extra
#define pktloc_get_extra_ALREADY_DEFINED
#else
#define yyget_extra pktloc_get_extra
#endif
#ifdef yyset_extra
#define pktloc_set_extra_ALREADY_DEFINED
#else
#define yyset_extra pktloc_set_extra
#endif
#ifdef yyget_in
#define pktloc_get_in_ALREADY_DEFINED
#else
#define yyget_in pktloc_get_in
#endif
#ifdef yyset_in
#define pktloc_set_in_ALREADY_DEFINED
#else
#define yyset_in pktloc_set_in
#endif
#ifdef yyget_out
#define pktloc_get_out_ALREADY_DEFINED
#else
#define yyget_out pktloc_get_out
#endif
#ifdef yyset_out
#define pktloc_set_out_ALREADY_DEFINED
#else
#define yyset_out pktloc_set_out
#endif
#ifdef yyget_leng
#define pktloc_get_leng_ALREADY_DEFINED
#else
#define yyget_leng pktloc_get_leng
#endif
#ifdef yyget_text
#define pktloc_get_text_ALREADY_DEFINED
#else
#define yyget_text pktloc_get_text
#endif
#ifdef yyget_lineno
#define pktloc_get_lineno_ALREADY_DEFINED
#else
#define yyget_lineno pktloc_get_lineno
#endif
#ifdef yyset_lineno
#define pktloc_set_lineno_ALREADY_DEFINED
#else
#define yyset_lineno pktloc_set_lineno
#endif
#ifdef yyget_column
#define pktloc_get_column_ALREADY_DEFINED
#else
#define yyget_column pktloc_get_column
#endif
#ifdef yyset_column
#define pktloc_set_column_ALREADY_DEFINED
#else
#define yyset_column pktloc_set_column
#endif
#ifdef yywrap
#define pktloc_wrap_ALREADY_DEFINED
#else
#define yywrap pktloc_wrap
#endif
#ifdef yyget_lval
#define pktloc_get_lval_ALREADY_DEFINED
#else
#define yyget_lval pktloc_get_lval
#endif
#ifdef yyset_lval
#define pktloc_set_lval_ALREADY_DEFINED
#else
#define yyset_lval pktloc_set_lval
#endif
#ifdef yyget_lloc
#define pktloc_get_lloc_ALREADY_DEFINED
#else
#define yyget_lloc pktloc_get_lloc
#endif
#ifdef yyset_lloc
#define pktloc_set_lloc_ALREADY_DEFINED
#else
#define yyset_lloc pktloc_set_lloc
#endif
#ifdef yyalloc
#define pktloc_alloc_ALREADY_DEFINED
#else
#define yyalloc pktloc_alloc
#endif
#ifdef yyrealloc
#define pktloc_realloc_ALREADY_DEFINED
#else
#define yyrealloc pktloc_realloc
#endif
#ifdef yyfree
#define pktloc_free_ALREADY_DEFINED
#else
#define yyfree pktloc_free
#endif
#include <stdio.h>
#include <string.h>
#include <errno.h>
#include <stdlib.h>
#ifndef FLEXINT_H
#define FLEXINT_H
#if defined (__STDC_VERSION__) && __STDC_VERSION__ >= 199901L
#ifndef __STDC_LIMIT_MACROS
#define __STDC_LIMIT_MACROS 1
#endif
#include <inttypes.h>
typedef int8_t flex_int8_t;
typedef uint8_t flex_uint8_t;
typedef int16_t flex_int16_t;
typedef uint16_t flex_uint16_t;
typedef int32_t flex_int32_t;
typedef uint32_t flex_uint32_t;
#else
typedef signed char flex_int8_t;
typedef short int flex_int16_t;
typedef int flex_int32_t;
typedef unsigned char flex_uint8_t;
typedef unsigned short int flex_uint16_t;
typedef unsigned int flex_uint32_t;
#ifndef INT8_MIN
#define INT8_MIN (-128)
#endif
#ifndef INT16_MIN
#define INT16_MIN (-32767-1)
#endif
#ifndef INT32_MIN
#define INT32_MIN (-2147483647-1)
#endif
#ifndef INT8_MAX
#define INT8_MAX (127)
#endif
#ifndef INT16_MAX
#define INT16_MAX (32767)
#endif
#ifndef INT32_MAX
#define INT32_MAX (2147483647)
#endif
#ifndef UINT8_MAX
#define UINT8_MAX (255U)
#endif
#ifndef UINT16_MAX
#define UINT16_MAX (65535U)
#endif
#ifndef UINT32_MAX
#define UINT32_MAX (4294967295U)
#endif
#ifndef SIZE_MAX
#define SIZE_MAX (~(size_t)0)
#endif
#endif
#endif
#define yyconst const
#if defined(__GNUC__) && __GNUC__ >= 3
#define yynoreturn __attribute__((__noreturn__))
#else
#define yynoreturn
#endif
#ifndef YY_TYPEDEF_YY_SCANNER_T
#define YY_TYPEDEF_YY_SCANNER_T
typedef void* yyscan_t;
#endif
#define yyin yyg->yyin_r
#define yyout yyg->yyout_r
#define yyextra yyg->yyextra_r
#define yyleng yyg->yyleng_r
#define yytext yyg->yytext_r
#define yylineno (YY_CURRENT_BUFFER_LVALUE->yy_bs_lineno)
#define yycolumn (YY_CURRENT_BUFFER_LVALUE->yy_bs_column)
#define yy_flex_debug yyg->yy_flex_debug_r
#ifndef YY_BUF_SIZE
#ifdef __ia64__
#define YY_BUF_SIZE 32768
#else
#define YY_BUF_SIZE 16384
#endif
#endif
#ifndef YY_TYPEDEF_YY_BUFFER_STATE
#define YY_TYPEDEF_YY_BUFFER_STATE
typedef struct yy_buffer_state *YY_BUFFER_STATE;
#endif
#ifndef YY_TYPEDEF_YY_SIZE_T
#define YY_TYPEDEF_YY_SIZE_T
typedef size_t yy_size_t;
#endif
#ifndef YY_STRUCT_YY_BUFFER_STATE
#define YY_STRUCT_YY_BUFFER_STATE
struct yy_buffer_state
{
FILE *yy_input_file;
char *yy_ch_buf;
char *yy_buf_pos;
int yy_buf_size;
int yy_n_chars;
int yy_is_our_buffer;
int yy_is_interactive;
int yy_at_bol;
int yy_bs_lineno;
int yy_bs_column;
int yy_fill_buffer;
int yy_buffer_status;
};
#endif
void yyrestart ( FILE *input_file , yyscan_t yyscanner );
void yy_switch_to_buffer ( YY_BUFFER_STATE new_buffer , yyscan_t yyscanner );
YY_BUFFER_STATE yy_create_buffer ( FILE *file, int size , yyscan_t yyscanner );
void yy_delete_buffer ( YY_BUFFER_STATE b , yyscan_t yyscanner );
void yy_flush_buffer ( YY_BUFFER_STATE b , yyscan_t yyscanner );
void yypush_buffer_state ( YY_BUFFER_STATE new_buffer , yyscan_t yyscanner );
void yypop_buffer_state ( yyscan_t yyscanner );
YY_BUFFER_STATE yy_scan_buffer ( char *base, yy_size_t size , yyscan_t yyscanner );
YY_BUFFER_STATE yy_scan_string ( const char *yy_str , yyscan_t yyscanner );
YY_BUFFER_STATE yy_scan_bytes ( const char *bytes, int len , yyscan_t yyscanner );
void *yyalloc ( yy_size_t , yyscan_t yyscanner );
void *yyrealloc ( void *, yy_size_t , yyscan_t yyscanner );
void yyfree ( void * , yyscan_t yyscanner );
#define pktloc_wrap(yyscanner) ( 1)
#define YY_SKIP_YYWRAP
#define yytext_ptr yytext_r
#ifdef YY_HEADER_EXPORT_START_CONDITIONS
#define INITIAL 0
#endif
#ifndef YY_NO_UNISTD_H
#include <unistd.h>
#endif
#ifndef YY_EXTRA_TYPE
#define YY_EXTRA_TYPE void *
#endif
int yylex_init (yyscan_t* scanner);
int yylex_init_extra ( YY_EXTRA_TYPE user_defined, yyscan_t* scanner);
int yylex_destroy ( yyscan_t yyscanner );
int yyget_debug ( yyscan_t yyscanner );
void yyset_debug ( int debug_flag , yyscan_t yyscanner );
YY_EXTRA_TYPE yyget_extra ( yyscan_t yyscanner );
void yyset_extra ( YY_EXTRA_TYPE user_defined , yyscan_t yyscanner );
FILE *yyget_in ( yyscan_t yyscanner );
void yyset_in ( FILE * _in_str , yyscan_t yyscanner );
FILE *yyget_out ( yyscan_t yyscanner );
void yyset_out ( FILE * _out_str , yyscan_t yyscanner );
int yyget_leng ( yyscan_t yyscanner );
char *yyget_text ( yyscan_t yyscanner );
int yyget_lineno ( yyscan_t yyscanner );
void yyset_lineno ( int _line_number , yyscan_t yyscanner );
int yyget_column ( yyscan_t yyscanner );
void yyset_column ( int _column_no , yyscan_t yyscanner );
YYSTYPE * yyget_lval ( yyscan_t yyscanner );
void yyset_lval ( YYSTYPE * yylval_param , yyscan_t yyscanner );
YYLTYPE *yyget_lloc ( yyscan_t yyscanner );
void yyset_lloc ( YYLTYPE * yylloc_param , yyscan_t yyscanner );
#ifndef YY_SKIP_YYWRAP
#ifdef __cplusplus
extern "C" int yywrap ( yyscan_t yyscanner );
#else
extern int yywrap ( yyscan_t yyscanner );
#endif
#endif
#ifndef yytext_ptr
static void yy_flex_strncpy ( char *, const char *, int , yyscan_t yyscanner);
#endif
#ifdef YY_NEED_STRLEN
static int yy_flex_strlen ( const char * , yyscan_t yyscanner);
#endif
#ifndef YY_NO_INPUT
#endif
#ifndef YY_READ_BUF_SIZE
#ifdef __ia64__
#define YY_READ_BUF_SIZE 16384
#else
#define YY_READ_BUF_SIZE 8192
#endif
#endif
#ifndef YY_START_STACK_INCR
#define YY_START_STACK_INCR 25
#endif
#ifndef YY_DECL
#define YY_DECL_IS_OURS 1
extern int yylex \
(YYSTYPE * yylval_param, YYLTYPE * yylloc_param , yyscan_t yyscanner);
#define YY_DECL int yylex \
(YYSTYPE * yylval_param, YYLTYPE * yylloc_param , yyscan_t yyscanner)
#endif
#undef YY_NEW_FILE
#undef YY_FLUSH_BUFFER
#undef yy_set_bol
#undef yy_new_buffer
#undef yy_set_interactive
#undef YY_DO_BEFORE_ACTION
#ifdef YY_DECL_IS_OURS
#undef YY_DECL_IS_OURS
#undef YY_DECL
#endif
#ifndef pktloc__create_buffer_ALREADY_DEFINED
#undef yy_create_buffer
#endif
#ifndef pktloc__delete_buffer_ALREADY_DEFINED
#undef yy_delete_buffer
#endif
#ifndef pktloc__scan_buffer_ALREADY_DEFINED
#undef yy_scan_buffer
#endif
#ifndef pktloc__scan_string_ALREADY_DEFINED
#undef yy_scan_string
#endif
#ifndef pktloc__scan_bytes_ALREADY_DEFINED
#undef yy_scan_bytes
#endif
#ifndef pktloc__init_buffer_ALREADY_DEFINED
#undef yy_init_buffer
#endif
#ifndef pktloc__flush_buffer_ALREADY_DEFINED
#undef yy_flush_buffer
#endif
#ifndef pktloc__load_buffer_state_ALREADY_DEFINED
#undef yy_load_buffer_state
#endif
#ifndef pktloc__switch_to_buffer_ALREADY_DEFINED
#undef yy_switch_to_buffer
#endif
#ifndef pktloc_push_buffer_state_ALREADY_DEFINED
#undef yypush_buffer_state
#endif
#ifndef pktloc_pop_buffer_state_ALREADY_DEFINED
#undef yypop_buffer_state
#endif
#ifndef pktloc_ensure_buffer_stack_ALREADY_DEFINED
#undef yyensure_buffer_stack
#endif
#ifndef pktloc_lex_ALREADY_DEFINED
#undef yylex
#endif
#ifndef pktloc_restart_ALREADY_DEFINED
#undef yyrestart
#endif
#ifndef pktloc_lex_init_ALREADY_DEFINED
#undef yylex_init
#endif
#ifndef pktloc_lex_init_extra_ALREADY_DEFINED
#undef yylex_init_extra
#endif
#ifndef pktloc_lex_destroy_ALREADY_DEFINED
#undef yylex_destroy
#endif
#ifndef pktloc_get_debug_ALREADY_DEFINED
#undef yyget_debug
#endif
#ifndef pktloc_set_debug_ALREADY_DEFINED
#undef yyset_debug
#endif
#ifndef pktloc_get_extra_ALREADY_DEFINED
#undef yyget_extra
#endif
#ifndef pktloc_set_extra_ALREADY_DEFINED
#undef yyset_extra
#endif
#ifndef pktloc_get_in_ALREADY_DEFINED
#undef yyget_in
#endif
#ifndef pktloc_set_in_ALREADY_DEFINED
#undef yyset_in
#endif
#ifndef pktloc_get_out_ALREADY_DEFINED
#undef yyget_out
#endif
#ifndef pktloc_set_out_ALREADY_DEFINED
#undef yyset_out
#endif
#ifndef pktloc_get_leng_ALREADY_DEFINED
#undef yyget_leng
#endif
#ifndef pktloc_get_text_ALREADY_DEFINED
#undef yyget_text
#endif
#ifndef pktloc_get_lineno_ALREADY_DEFINED
#undef yyget_lineno
#endif
#ifndef pktloc_set_lineno_ALREADY_DEFINED
#undef yyset_lineno
#endif
#ifndef pktloc_get_column_ALREADY_DEFINED
#undef yyget_column
#endif
#ifndef pktloc_set_column_ALREADY_DEFINED
#undef yyset_column
#endif
#ifndef pktloc_wrap_ALREADY_DEFINED
#undef yywrap
#endif
#ifndef pktloc_get_lval_ALREADY_DEFINED
#undef yyget_lval
#endif
#ifndef pktloc_set_lval_ALREADY_DEFINED
#undef yyset_lval
#endif
#ifndef pktloc_get_lloc_ALREADY_DEFINED
#undef yyget_lloc
#endif
#ifndef pktloc_set_lloc_ALREADY_DEFINED
#undef yyset_lloc
#endif
#ifndef pktloc_alloc_ALREADY_DEFINED
#undef yyalloc
#endif
#ifndef pktloc_realloc_ALREADY_DEFINED
#undef yyrealloc
#endif
#ifndef pktloc_free_ALREADY_DEFINED
#undef yyfree
#endif
#ifndef pktloc_text_ALREADY_DEFINED
#undef yytext
#endif
#ifndef pktloc_leng_ALREADY_DEFINED
#undef yyleng
#endif
#ifndef pktloc_in_ALREADY_DEFINED
#undef yyin
#endif
#ifndef pktloc_out_ALREADY_DEFINED
#undef yyout
#endif
#ifndef pktloc__flex_debug_ALREADY_DEFINED
#undef yy_flex_debug
#endif
#ifndef pktloc_lineno_ALREADY_DEFINED
#undef yylineno
#endif
#ifndef pktloc_tables_fload_ALREADY_DEFINED
#undef yytables_fload
#endif
#ifndef pktloc_tables_destroy_ALREADY_DEFINED
#undef yytables_destroy
#endif
#ifndef pktloc_TABLES_NAME_ALREADY_DEFINED
#undef yyTABLES_NAME
#endif
#line 59 "lib/route/pktloc_grammar.l"

#line 733 "lib/route/pktloc_grammar.h"
#undef pktloc_IN_HEADER
#endif
]====],
            ["mcpp_generated/parsers/route/pktloc_syntax.c"] =
[====[
/* Bison implementation for Yacc-like parsers in C

   Copyright (C) 1984, 1989-1990, 2000-2015, 2018-2021 Free Software Foundation,
   Inc.

   This program is free software: you can redistribute it and/or modify
   it under the terms of the GNU General Public License as published by
   the Free Software Foundation, either version 3 of the License, or
   (at your option) any later version.

   This program is distributed in the hope that it will be useful,
   but WITHOUT ANY WARRANTY; without even the implied warranty of
   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
   GNU General Public License for more details.

   You should have received a copy of the GNU General Public License
   along with this program.  If not, see <https://www.gnu.org/licenses/>.  */
#define YYBISON 30802
#define YYBISON_VERSION "3.8.2"
#define YYSKELETON_NAME "yacc.c"
#define YYPURE 1
#define YYPUSH 0
#define YYPULL 1
#define yyparse pktloc_parse
#define yylex pktloc_lex
#define yyerror pktloc_error
#define yydebug pktloc_debug
#define yynerrs pktloc_nerrs
#line 1 "lib/route/pktloc_syntax.y"

#include "nl-default.h"

#include <netlink/netlink.h>
#include <netlink/utils.h>
#include <netlink/route/pktloc.h>

#include "nl-route.h"

#line 86 "lib/route/pktloc_syntax.c"
# ifndef YY_CAST
# ifdef __cplusplus
# define YY_CAST(Type, Val) static_cast<Type> (Val)
# define YY_REINTERPRET_CAST(Type, Val) reinterpret_cast<Type> (Val)
# else
# define YY_CAST(Type, Val) ((Type) (Val))
# define YY_REINTERPRET_CAST(Type, Val) ((Type) (Val))
# endif
# endif
# ifndef YY_NULLPTR
# if defined __cplusplus
# if 201103L <= __cplusplus
# define YY_NULLPTR nullptr
# else
# define YY_NULLPTR 0
# endif
# else
# define YY_NULLPTR ((void*)0)
# endif
# endif
#include "pktloc_syntax.h"
enum yysymbol_kind_t
{
YYSYMBOL_YYEMPTY = -2,
YYSYMBOL_YYEOF = 0,
YYSYMBOL_YYerror = 1,
YYSYMBOL_YYUNDEF = 2,
YYSYMBOL_ERROR = 3,
YYSYMBOL_NUMBER = 4,
YYSYMBOL_LAYER = 5,
YYSYMBOL_ALIGN = 6,
YYSYMBOL_NAME = 7,
YYSYMBOL_8_ = 8,
YYSYMBOL_YYACCEPT = 9,
YYSYMBOL_input = 10,
YYSYMBOL_location = 11,
YYSYMBOL_align = 12,
YYSYMBOL_layer = 13,
YYSYMBOL_mask = 14,
YYSYMBOL_shift = 15
};
typedef enum yysymbol_kind_t yysymbol_kind_t;
#line 26 "lib/route/pktloc_syntax.y"

extern int pktloc_lex(YYSTYPE *, YYLTYPE *, void *);

#define pktloc_error yyerror
static void yyerror(YYLTYPE *locp, void *scanner, const char *msg)
{
NL_DBG(1, "Error while parsing packet location file: %s\n", msg);
}

#line 145 "lib/route/pktloc_syntax.c"
#ifdef short
# undef short
#endif
#ifndef __PTRDIFF_MAX__
# include <limits.h>
# if defined __STDC_VERSION__ && 199901 <= __STDC_VERSION__
# include <stdint.h>
# define YY_STDINT_H
# endif
#endif
#ifdef __INT_LEAST8_MAX__
typedef __INT_LEAST8_TYPE__ yytype_int8;
#elif defined YY_STDINT_H
typedef int_least8_t yytype_int8;
#else
typedef signed char yytype_int8;
#endif
#ifdef __INT_LEAST16_MAX__
typedef __INT_LEAST16_TYPE__ yytype_int16;
#elif defined YY_STDINT_H
typedef int_least16_t yytype_int16;
#else
typedef short yytype_int16;
#endif
#ifdef __hpux
# undef UINT_LEAST8_MAX
# undef UINT_LEAST16_MAX
# define UINT_LEAST8_MAX 255
# define UINT_LEAST16_MAX 65535
#endif
#if defined __UINT_LEAST8_MAX__ && __UINT_LEAST8_MAX__ <= __INT_MAX__
typedef __UINT_LEAST8_TYPE__ yytype_uint8;
#elif (!defined __UINT_LEAST8_MAX__ && defined YY_STDINT_H \
&& UINT_LEAST8_MAX <= INT_MAX)
typedef uint_least8_t yytype_uint8;
#elif !defined __UINT_LEAST8_MAX__ && UCHAR_MAX <= INT_MAX
typedef unsigned char yytype_uint8;
#else
typedef short yytype_uint8;
#endif
#if defined __UINT_LEAST16_MAX__ && __UINT_LEAST16_MAX__ <= __INT_MAX__
typedef __UINT_LEAST16_TYPE__ yytype_uint16;
#elif (!defined __UINT_LEAST16_MAX__ && defined YY_STDINT_H \
&& UINT_LEAST16_MAX <= INT_MAX)
typedef uint_least16_t yytype_uint16;
#elif !defined __UINT_LEAST16_MAX__ && USHRT_MAX <= INT_MAX
typedef unsigned short yytype_uint16;
#else
typedef int yytype_uint16;
#endif
#ifndef YYPTRDIFF_T
# if defined __PTRDIFF_TYPE__ && defined __PTRDIFF_MAX__
# define YYPTRDIFF_T __PTRDIFF_TYPE__
# define YYPTRDIFF_MAXIMUM __PTRDIFF_MAX__
# elif defined PTRDIFF_MAX
# ifndef ptrdiff_t
# include <stddef.h>
# endif
# define YYPTRDIFF_T ptrdiff_t
# define YYPTRDIFF_MAXIMUM PTRDIFF_MAX
# else
# define YYPTRDIFF_T long
# define YYPTRDIFF_MAXIMUM LONG_MAX
# endif
#endif
#ifndef YYSIZE_T
# ifdef __SIZE_TYPE__
# define YYSIZE_T __SIZE_TYPE__
# elif defined size_t
# define YYSIZE_T size_t
# elif defined __STDC_VERSION__ && 199901 <= __STDC_VERSION__
# include <stddef.h>
# define YYSIZE_T size_t
# else
# define YYSIZE_T unsigned
# endif
#endif
#define YYSIZE_MAXIMUM \
YY_CAST (YYPTRDIFF_T, \
(YYPTRDIFF_MAXIMUM < YY_CAST (YYSIZE_T, -1) \
? YYPTRDIFF_MAXIMUM \
: YY_CAST (YYSIZE_T, -1)))
#define YYSIZEOF(X) YY_CAST (YYPTRDIFF_T, sizeof (X))
typedef yytype_int8 yy_state_t;
typedef int yy_state_fast_t;
#ifndef YY_
# if defined YYENABLE_NLS && YYENABLE_NLS
# if ENABLE_NLS
# include <libintl.h>
# define YY_(Msgid) dgettext ("bison-runtime", Msgid)
# endif
# endif
# ifndef YY_
# define YY_(Msgid) Msgid
# endif
#endif
#ifndef YY_ATTRIBUTE_PURE
# if defined __GNUC__ && 2 < __GNUC__ + (96 <= __GNUC_MINOR__)
# define YY_ATTRIBUTE_PURE __attribute__ ((__pure__))
# else
# define YY_ATTRIBUTE_PURE
# endif
#endif
#ifndef YY_ATTRIBUTE_UNUSED
# if defined __GNUC__ && 2 < __GNUC__ + (7 <= __GNUC_MINOR__)
# define YY_ATTRIBUTE_UNUSED __attribute__ ((__unused__))
# else
# define YY_ATTRIBUTE_UNUSED
# endif
#endif
#if ! defined lint || defined __GNUC__
# define YY_USE(E) ((void) (E))
#else
# define YY_USE(E)
#endif
#if defined __GNUC__ && ! defined __ICC && 406 <= __GNUC__ * 100 + __GNUC_MINOR__
# if __GNUC__ * 100 + __GNUC_MINOR__ < 407
# define YY_IGNORE_MAYBE_UNINITIALIZED_BEGIN \
_Pragma ("GCC diagnostic push") \
_Pragma ("GCC diagnostic ignored \"-Wuninitialized\"")
# else
# define YY_IGNORE_MAYBE_UNINITIALIZED_BEGIN \
_Pragma ("GCC diagnostic push") \
_Pragma ("GCC diagnostic ignored \"-Wuninitialized\"") \
_Pragma ("GCC diagnostic ignored \"-Wmaybe-uninitialized\"")
# endif
# define YY_IGNORE_MAYBE_UNINITIALIZED_END \
_Pragma ("GCC diagnostic pop")
#else
# define YY_INITIAL_VALUE(Value) Value
#endif
#ifndef YY_IGNORE_MAYBE_UNINITIALIZED_BEGIN
# define YY_IGNORE_MAYBE_UNINITIALIZED_BEGIN
# define YY_IGNORE_MAYBE_UNINITIALIZED_END
#endif
#ifndef YY_INITIAL_VALUE
# define YY_INITIAL_VALUE(Value)
#endif
#if defined __cplusplus && defined __GNUC__ && ! defined __ICC && 6 <= __GNUC__
# define YY_IGNORE_USELESS_CAST_BEGIN \
_Pragma ("GCC diagnostic push") \
_Pragma ("GCC diagnostic ignored \"-Wuseless-cast\"")
# define YY_IGNORE_USELESS_CAST_END \
_Pragma ("GCC diagnostic pop")
#endif
#ifndef YY_IGNORE_USELESS_CAST_BEGIN
# define YY_IGNORE_USELESS_CAST_BEGIN
# define YY_IGNORE_USELESS_CAST_END
#endif
#define YY_ASSERT(E) ((void) (0 && (E)))
#if 1
# ifdef YYSTACK_USE_ALLOCA
# if YYSTACK_USE_ALLOCA
# ifdef __GNUC__
# define YYSTACK_ALLOC __builtin_alloca
# elif defined __BUILTIN_VA_ARG_INCR
# include <alloca.h>
# elif defined _AIX
# define YYSTACK_ALLOC __alloca
# elif defined _MSC_VER
# include <malloc.h>
# define alloca _alloca
# else
# define YYSTACK_ALLOC alloca
# if ! defined _ALLOCA_H && ! defined EXIT_SUCCESS
# include <stdlib.h>
# ifndef EXIT_SUCCESS
# define EXIT_SUCCESS 0
# endif
# endif
# endif
# endif
# endif
# ifdef YYSTACK_ALLOC
# define YYSTACK_FREE(Ptr) do { ; } while (0)
# ifndef YYSTACK_ALLOC_MAXIMUM
# define YYSTACK_ALLOC_MAXIMUM 4032
# endif
# else
# define YYSTACK_ALLOC YYMALLOC
# define YYSTACK_FREE YYFREE
# ifndef YYSTACK_ALLOC_MAXIMUM
# define YYSTACK_ALLOC_MAXIMUM YYSIZE_MAXIMUM
# endif
# if (defined __cplusplus && ! defined EXIT_SUCCESS \
&& ! ((defined YYMALLOC || defined malloc) \
&& (defined YYFREE || defined free)))
# include <stdlib.h>
# ifndef EXIT_SUCCESS
# define EXIT_SUCCESS 0
# endif
# endif
# ifndef YYMALLOC
# define YYMALLOC malloc
# if ! defined malloc && ! defined EXIT_SUCCESS
void *malloc (YYSIZE_T);
# endif
# endif
# ifndef YYFREE
# define YYFREE free
# if ! defined free && ! defined EXIT_SUCCESS
void free (void *);
# endif
# endif
# endif
#endif
#if (! defined yyoverflow \
&& (! defined __cplusplus \
|| (defined YYLTYPE_IS_TRIVIAL && YYLTYPE_IS_TRIVIAL \
&& defined YYSTYPE_IS_TRIVIAL && YYSTYPE_IS_TRIVIAL)))
union yyalloc
{
yy_state_t yyss_alloc;
YYSTYPE yyvs_alloc;
YYLTYPE yyls_alloc;
};
# define YYSTACK_GAP_MAXIMUM (YYSIZEOF (union yyalloc) - 1)
# define YYSTACK_BYTES(N) \
((N) * (YYSIZEOF (yy_state_t) + YYSIZEOF (YYSTYPE) \
+ YYSIZEOF (YYLTYPE)) \
+ 2 * YYSTACK_GAP_MAXIMUM)
# define YYCOPY_NEEDED 1
# define YYSTACK_RELOCATE(Stack_alloc, Stack) \
do \
{ \
YYPTRDIFF_T yynewbytes; \
YYCOPY (&yyptr->Stack_alloc, Stack, yysize); \
Stack = &yyptr->Stack_alloc; \
yynewbytes = yystacksize * YYSIZEOF (*Stack) + YYSTACK_GAP_MAXIMUM; \
yyptr += yynewbytes / YYSIZEOF (*yyptr); \
} \
while (0)
#endif
#if defined YYCOPY_NEEDED && YYCOPY_NEEDED
# ifndef YYCOPY
# if defined __GNUC__ && 1 < __GNUC__
# define YYCOPY(Dst, Src, Count) \
__builtin_memcpy (Dst, Src, YY_CAST (YYSIZE_T, (Count)) * sizeof (*(Src)))
# else
# define YYCOPY(Dst, Src, Count) \
do \
{ \
YYPTRDIFF_T yyi; \
for (yyi = 0; yyi < (Count); yyi++) \
(Dst)[yyi] = (Src)[yyi]; \
} \
while (0)
# endif
# endif
#endif
#define YYFINAL 7
#define YYLAST 10
#define YYNTOKENS 9
#define YYNNTS 7
#define YYNRULES 12
#define YYNSTATES 17
#define YYMAXUTOK 262
#define YYTRANSLATE(YYX) \
(0 <= (YYX) && (YYX) <= YYMAXUTOK \
? YY_CAST (yysymbol_kind_t, yytranslate[YYX]) \
: YYSYMBOL_YYUNDEF)
static const yytype_int8 yytranslate[] =
{
0, 2, 2, 2, 2, 2, 2, 2, 2, 2,
2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
2, 2, 2, 8, 2, 2, 2, 2, 2, 2,
2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
2, 2, 2, 2, 2, 2, 1, 2, 3, 4,
5, 6, 7
};
#if YYDEBUG
static const yytype_int8 yyrline[] =
{
0, 48, 48, 50, 54, 81, 83, 89, 90, 96,
97, 103, 104
};
#endif
#define YY_ACCESSING_SYMBOL(State) YY_CAST (yysymbol_kind_t, yystos[State])
#if 1
static const char *yysymbol_name (yysymbol_kind_t yysymbol) YY_ATTRIBUTE_UNUSED;
static const char *const yytname[] =
{
"\"end of file\"", "error", "\"invalid token\"", "ERROR", "NUMBER",
"LAYER", "ALIGN", "NAME", "'+'", "$accept", "input", "location", "align",
"layer", "mask", "shift", YY_NULLPTR
};
static const char *
yysymbol_name (yysymbol_kind_t yysymbol)
{
return yytname[yysymbol];
}
#endif
#define YYPACT_NINF (-7)
#define yypact_value_is_default(Yyn) \
((Yyn) == YYPACT_NINF)
#define YYTABLE_NINF (-1)
#define yytable_value_is_error(Yyn) \
0
static const yytype_int8 yypact[] =
{
-6, -4, 3, -6, -7, -7, -1, -7, -7, -3,
2, -7, 4, -7, 5, -7, -7
};
static const yytype_int8 yydefact[] =
{
2, 0, 0, 2, 6, 5, 7, 1, 3, 0,
0, 8, 9, 10, 11, 12, 4
};
static const yytype_int8 yypgoto[] =
{
-7, 7, -7, -7, -7, -7, -7
};
static const yytype_int8 yydefgoto[] =
{
0, 2, 3, 6, 10, 14, 16
};
static const yytype_int8 yytable[] =
{
4, 1, 5, 7, 9, 11, 12, 0, 13, 15,
8
};
static const yytype_int8 yycheck[] =
{
4, 7, 6, 0, 5, 8, 4, -1, 4, 4,
3
};
static const yytype_int8 yystos[] =
{
0, 7, 10, 11, 4, 6, 12, 0, 10, 5,
13, 8, 4, 4, 14, 4, 15
};
static const yytype_int8 yyr1[] =
{
0, 9, 10, 10, 11, 12, 12, 13, 13, 14,
14, 15, 15
};
static const yytype_int8 yyr2[] =
{
0, 2, 0, 2, 6, 1, 1, 0, 2, 0,
1, 0, 1
};
enum { YYENOMEM = -2 };
#define yyerrok (yyerrstatus = 0)
#define yyclearin (yychar = YYEMPTY)
#define YYACCEPT goto yyacceptlab
#define YYABORT goto yyabortlab
#define YYERROR goto yyerrorlab
#define YYNOMEM goto yyexhaustedlab
#define YYRECOVERING() (!!yyerrstatus)
#define YYBACKUP(Token, Value) \
do \
if (yychar == YYEMPTY) \
{ \
yychar = (Token); \
yylval = (Value); \
YYPOPSTACK (yylen); \
yystate = *yyssp; \
goto yybackup; \
} \
else \
{ \
yyerror (&yylloc, scanner, YY_("syntax error: cannot back up")); \
YYERROR; \
} \
while (0)
#define YYERRCODE YYUNDEF
#ifndef YYLLOC_DEFAULT
# define YYLLOC_DEFAULT(Current, Rhs, N) \
do \
if (N) \
{ \
(Current).first_line = YYRHSLOC (Rhs, 1).first_line; \
(Current).first_column = YYRHSLOC (Rhs, 1).first_column; \
(Current).last_line = YYRHSLOC (Rhs, N).last_line; \
(Current).last_column = YYRHSLOC (Rhs, N).last_column; \
} \
else \
{ \
(Current).first_line = (Current).last_line = \
YYRHSLOC (Rhs, 0).last_line; \
(Current).first_column = (Current).last_column = \
YYRHSLOC (Rhs, 0).last_column; \
} \
while (0)
#endif
#define YYRHSLOC(Rhs, K) ((Rhs)[K])
#if YYDEBUG
# ifndef YYFPRINTF
# include <stdio.h>
# define YYFPRINTF fprintf
# endif
# define YYDPRINTF(Args) \
do { \
if (yydebug) \
YYFPRINTF Args; \
} while (0)
# ifndef YYLOCATION_PRINT
# if defined YY_LOCATION_PRINT
# define YYLOCATION_PRINT(File, Loc) YY_LOCATION_PRINT(File, *(Loc))
# elif defined YYLTYPE_IS_TRIVIAL && YYLTYPE_IS_TRIVIAL
YY_ATTRIBUTE_UNUSED
static int
yy_location_print_ (FILE *yyo, YYLTYPE const * const yylocp)
{
int res = 0;
int end_col = 0 != yylocp->last_column ? yylocp->last_column - 1 : 0;
if (0 <= yylocp->first_line)
{
res += YYFPRINTF (yyo, "%d", yylocp->first_line);
if (0 <= yylocp->first_column)
res += YYFPRINTF (yyo, ".%d", yylocp->first_column);
}
if (0 <= yylocp->last_line)
{
if (yylocp->first_line < yylocp->last_line)
{
res += YYFPRINTF (yyo, "-%d", yylocp->last_line);
if (0 <= end_col)
res += YYFPRINTF (yyo, ".%d", end_col);
}
else if (0 <= end_col && yylocp->first_column < end_col)
res += YYFPRINTF (yyo, "-%d", end_col);
}
return res;
}
# define YYLOCATION_PRINT yy_location_print_
# define YY_LOCATION_PRINT(File, Loc) YYLOCATION_PRINT(File, &(Loc))
# else
# define YYLOCATION_PRINT(File, Loc) ((void) 0)
# define YY_LOCATION_PRINT YYLOCATION_PRINT
# endif
# endif
# define YY_SYMBOL_PRINT(Title, Kind, Value, Location) \
do { \
if (yydebug) \
{ \
YYFPRINTF (stderr, "%s ", Title); \
yy_symbol_print (stderr, \
Kind, Value, Location, scanner); \
YYFPRINTF (stderr, "\n"); \
} \
} while (0)
static void
yy_symbol_value_print (FILE *yyo,
yysymbol_kind_t yykind, YYSTYPE const * const yyvaluep, YYLTYPE const * const yylocationp, void *scanner)
{
FILE *yyoutput = yyo;
YY_USE (yyoutput);
YY_USE (yylocationp);
YY_USE (scanner);
if (!yyvaluep)
return;
YY_IGNORE_MAYBE_UNINITIALIZED_BEGIN
YY_USE (yykind);
YY_IGNORE_MAYBE_UNINITIALIZED_END
}
static void
yy_symbol_print (FILE *yyo,
yysymbol_kind_t yykind, YYSTYPE const * const yyvaluep, YYLTYPE const * const yylocationp, void *scanner)
{
YYFPRINTF (yyo, "%s %s (",
yykind < YYNTOKENS ? "token" : "nterm", yysymbol_name (yykind));
YYLOCATION_PRINT (yyo, yylocationp);
YYFPRINTF (yyo, ": ");
yy_symbol_value_print (yyo, yykind, yyvaluep, yylocationp, scanner);
YYFPRINTF (yyo, ")");
}
static void
yy_stack_print (yy_state_t *yybottom, yy_state_t *yytop)
{
YYFPRINTF (stderr, "Stack now");
for (; yybottom <= yytop; yybottom++)
{
int yybot = *yybottom;
YYFPRINTF (stderr, " %d", yybot);
}
YYFPRINTF (stderr, "\n");
}
# define YY_STACK_PRINT(Bottom, Top) \
do { \
if (yydebug) \
yy_stack_print ((Bottom), (Top)); \
} while (0)
static void
yy_reduce_print (yy_state_t *yyssp, YYSTYPE *yyvsp, YYLTYPE *yylsp,
int yyrule, void *scanner)
{
int yylno = yyrline[yyrule];
int yynrhs = yyr2[yyrule];
int yyi;
YYFPRINTF (stderr, "Reducing stack by rule %d (line %d):\n",
yyrule - 1, yylno);
for (yyi = 0; yyi < yynrhs; yyi++)
{
YYFPRINTF (stderr, "   $%d = ", yyi + 1);
yy_symbol_print (stderr,
YY_ACCESSING_SYMBOL (+yyssp[yyi + 1 - yynrhs]),
&yyvsp[(yyi + 1) - (yynrhs)],
&(yylsp[(yyi + 1) - (yynrhs)]), scanner);
YYFPRINTF (stderr, "\n");
}
}
# define YY_REDUCE_PRINT(Rule) \
do { \
if (yydebug) \
yy_reduce_print (yyssp, yyvsp, yylsp, Rule, scanner); \
} while (0)
int yydebug;
#else
# define YYDPRINTF(Args) ((void) 0)
# define YY_SYMBOL_PRINT(Title, Kind, Value, Location)
# define YY_STACK_PRINT(Bottom, Top)
# define YY_REDUCE_PRINT(Rule)
#endif
#ifndef YYINITDEPTH
# define YYINITDEPTH 200
#endif
#ifndef YYMAXDEPTH
# define YYMAXDEPTH 10000
#endif
typedef struct
{
yy_state_t *yyssp;
yysymbol_kind_t yytoken;
YYLTYPE *yylloc;
} yypcontext_t;
static int
yypcontext_expected_tokens (const yypcontext_t *yyctx,
yysymbol_kind_t yyarg[], int yyargn)
{
int yycount = 0;
int yyn = yypact[+*yyctx->yyssp];
if (!yypact_value_is_default (yyn))
{
int yyxbegin = yyn < 0 ? -yyn : 0;
int yychecklim = YYLAST - yyn + 1;
int yyxend = yychecklim < YYNTOKENS ? yychecklim : YYNTOKENS;
int yyx;
for (yyx = yyxbegin; yyx < yyxend; ++yyx)
if (yycheck[yyx + yyn] == yyx && yyx != YYSYMBOL_YYerror
&& !yytable_value_is_error (yytable[yyx + yyn]))
{
if (!yyarg)
++yycount;
else if (yycount == yyargn)
return 0;
else
yyarg[yycount++] = YY_CAST (yysymbol_kind_t, yyx);
}
}
if (yyarg && yycount == 0 && 0 < yyargn)
yyarg[0] = YYSYMBOL_YYEMPTY;
return yycount;
}
#ifndef yystrlen
# if defined __GLIBC__ && defined _STRING_H
# define yystrlen(S) (YY_CAST (YYPTRDIFF_T, strlen (S)))
# else
static YYPTRDIFF_T
yystrlen (const char *yystr)
{
YYPTRDIFF_T yylen;
for (yylen = 0; yystr[yylen]; yylen++)
continue;
return yylen;
}
# endif
#endif
#ifndef yystpcpy
# if defined __GLIBC__ && defined _STRING_H && defined _GNU_SOURCE
# define yystpcpy stpcpy
# else
static char *
yystpcpy (char *yydest, const char *yysrc)
{
char *yyd = yydest;
const char *yys = yysrc;
while ((*yyd++ = *yys++) != '\0')
continue;
return yyd - 1;
}
# endif
#endif
#ifndef yytnamerr
static YYPTRDIFF_T
yytnamerr (char *yyres, const char *yystr)
{
if (*yystr == '"')
{
YYPTRDIFF_T yyn = 0;
char const *yyp = yystr;
for (;;)
switch (*++yyp)
{
case '\'':
case ',':
goto do_not_strip_quotes;
case '\\':
if (*++yyp != '\\')
goto do_not_strip_quotes;
else
goto append;
append:
default:
if (yyres)
yyres[yyn] = *yyp;
yyn++;
break;
case '"':
if (yyres)
yyres[yyn] = '\0';
return yyn;
}
do_not_strip_quotes: ;
}
if (yyres)
return yystpcpy (yyres, yystr) - yyres;
else
return yystrlen (yystr);
}
#endif
static int
yy_syntax_error_arguments (const yypcontext_t *yyctx,
yysymbol_kind_t yyarg[], int yyargn)
{
int yycount = 0;
if (yyctx->yytoken != YYSYMBOL_YYEMPTY)
{
int yyn;
if (yyarg)
yyarg[yycount] = yyctx->yytoken;
++yycount;
yyn = yypcontext_expected_tokens (yyctx,
yyarg ? yyarg + 1 : yyarg, yyargn - 1);
if (yyn == YYENOMEM)
return YYENOMEM;
else
yycount += yyn;
}
return yycount;
}
static int
yysyntax_error (YYPTRDIFF_T *yymsg_alloc, char **yymsg,
const yypcontext_t *yyctx)
{
enum { YYARGS_MAX = 5 };
const char *yyformat = YY_NULLPTR;
yysymbol_kind_t yyarg[YYARGS_MAX];
YYPTRDIFF_T yysize = 0;
int yycount = yy_syntax_error_arguments (yyctx, yyarg, YYARGS_MAX);
if (yycount == YYENOMEM)
return YYENOMEM;
switch (yycount)
{
#define YYCASE_(N, S) \
case N: \
yyformat = S; \
break
default:
YYCASE_(0, YY_("syntax error"));
YYCASE_(1, YY_("syntax error, unexpected %s"));
YYCASE_(2, YY_("syntax error, unexpected %s, expecting %s"));
YYCASE_(3, YY_("syntax error, unexpected %s, expecting %s or %s"));
YYCASE_(4, YY_("syntax error, unexpected %s, expecting %s or %s or %s"));
YYCASE_(5, YY_("syntax error, unexpected %s, expecting %s or %s or %s or %s"));
#undef YYCASE_
}
yysize = yystrlen (yyformat) - 2 * yycount + 1;
{
int yyi;
for (yyi = 0; yyi < yycount; ++yyi)
{
YYPTRDIFF_T yysize1
= yysize + yytnamerr (YY_NULLPTR, yytname[yyarg[yyi]]);
if (yysize <= yysize1 && yysize1 <= YYSTACK_ALLOC_MAXIMUM)
yysize = yysize1;
else
return YYENOMEM;
}
}
if (*yymsg_alloc < yysize)
{
*yymsg_alloc = 2 * yysize;
if (! (yysize <= *yymsg_alloc
&& *yymsg_alloc <= YYSTACK_ALLOC_MAXIMUM))
*yymsg_alloc = YYSTACK_ALLOC_MAXIMUM;
return -1;
}
{
char *yyp = *yymsg;
int yyi = 0;
while ((*yyp = *yyformat) != '\0')
if (*yyp == '%' && yyformat[1] == 's' && yyi < yycount)
{
yyp += yytnamerr (yyp, yytname[yyarg[yyi++]]);
yyformat += 2;
}
else
{
++yyp;
++yyformat;
}
}
return 0;
}
static void
yydestruct (const char *yymsg,
yysymbol_kind_t yykind, YYSTYPE *yyvaluep, YYLTYPE *yylocationp, void *scanner)
{
YY_USE (yyvaluep);
YY_USE (yylocationp);
YY_USE (scanner);
if (!yymsg)
yymsg = "Deleting";
YY_SYMBOL_PRINT (yymsg, yykind, yyvaluep, yylocationp);
YY_IGNORE_MAYBE_UNINITIALIZED_BEGIN
switch (yykind)
{
case YYSYMBOL_NAME:
#line 42 "lib/route/pktloc_syntax.y"
{ free(((*yyvaluep).s)); }
#line 1197 "lib/route/pktloc_syntax.c"
break;
default:
break;
}
YY_IGNORE_MAYBE_UNINITIALIZED_END
}
int
yyparse (void *scanner)
{
int yychar;
YY_INITIAL_VALUE (static YYSTYPE yyval_default;)
YYSTYPE yylval YY_INITIAL_VALUE (= yyval_default);
static YYLTYPE yyloc_default
# if defined YYLTYPE_IS_TRIVIAL && YYLTYPE_IS_TRIVIAL
= { 1, 1, 1, 1 }
# endif
;
YYLTYPE yylloc = yyloc_default;
int yynerrs = 0;
yy_state_fast_t yystate = 0;
int yyerrstatus = 0;
YYPTRDIFF_T yystacksize = YYINITDEPTH;
yy_state_t yyssa[YYINITDEPTH];
yy_state_t *yyss = yyssa;
yy_state_t *yyssp = yyss;
YYSTYPE yyvsa[YYINITDEPTH];
YYSTYPE *yyvs = yyvsa;
YYSTYPE *yyvsp = yyvs;
YYLTYPE yylsa[YYINITDEPTH];
YYLTYPE *yyls = yylsa;
YYLTYPE *yylsp = yyls;
int yyn;
int yyresult;
yysymbol_kind_t yytoken = YYSYMBOL_YYEMPTY;
YYSTYPE yyval;
YYLTYPE yyloc;
YYLTYPE yyerror_range[3];
char yymsgbuf[128];
char *yymsg = yymsgbuf;
YYPTRDIFF_T yymsg_alloc = sizeof yymsgbuf;
#define YYPOPSTACK(N) (yyvsp -= (N), yyssp -= (N), yylsp -= (N))
int yylen = 0;
YYDPRINTF ((stderr, "Starting parse\n"));
yychar = YYEMPTY;
yylsp[0] = yylloc;
goto yysetstate;
yynewstate:
yyssp++;
yysetstate:
YYDPRINTF ((stderr, "Entering state %d\n", yystate));
YY_ASSERT (0 <= yystate && yystate < YYNSTATES);
YY_IGNORE_USELESS_CAST_BEGIN
*yyssp = YY_CAST (yy_state_t, yystate);
YY_IGNORE_USELESS_CAST_END
YY_STACK_PRINT (yyss, yyssp);
if (yyss + yystacksize - 1 <= yyssp)
#if !defined yyoverflow && !defined YYSTACK_RELOCATE
YYNOMEM;
#else
{
YYPTRDIFF_T yysize = yyssp - yyss + 1;
# if defined yyoverflow
{
yy_state_t *yyss1 = yyss;
YYSTYPE *yyvs1 = yyvs;
YYLTYPE *yyls1 = yyls;
yyoverflow (YY_("memory exhausted"),
&yyss1, yysize * YYSIZEOF (*yyssp),
&yyvs1, yysize * YYSIZEOF (*yyvsp),
&yyls1, yysize * YYSIZEOF (*yylsp),
&yystacksize);
yyss = yyss1;
yyvs = yyvs1;
yyls = yyls1;
}
# else
if (YYMAXDEPTH <= yystacksize)
YYNOMEM;
yystacksize *= 2;
if (YYMAXDEPTH < yystacksize)
yystacksize = YYMAXDEPTH;
{
yy_state_t *yyss1 = yyss;
union yyalloc *yyptr =
YY_CAST (union yyalloc *,
YYSTACK_ALLOC (YY_CAST (YYSIZE_T, YYSTACK_BYTES (yystacksize))));
if (! yyptr)
YYNOMEM;
YYSTACK_RELOCATE (yyss_alloc, yyss);
YYSTACK_RELOCATE (yyvs_alloc, yyvs);
YYSTACK_RELOCATE (yyls_alloc, yyls);
# undef YYSTACK_RELOCATE
if (yyss1 != yyssa)
YYSTACK_FREE (yyss1);
}
# endif
yyssp = yyss + yysize - 1;
yyvsp = yyvs + yysize - 1;
yylsp = yyls + yysize - 1;
YY_IGNORE_USELESS_CAST_BEGIN
YYDPRINTF ((stderr, "Stack size increased to %ld\n",
YY_CAST (long, yystacksize)));
YY_IGNORE_USELESS_CAST_END
if (yyss + yystacksize - 1 <= yyssp)
YYABORT;
}
#endif
if (yystate == YYFINAL)
YYACCEPT;
goto yybackup;
yybackup:
yyn = yypact[yystate];
if (yypact_value_is_default (yyn))
goto yydefault;
if (yychar == YYEMPTY)
{
YYDPRINTF ((stderr, "Reading a token\n"));
yychar = yylex (&yylval, &yylloc, scanner);
}
if (yychar <= YYEOF)
{
yychar = YYEOF;
yytoken = YYSYMBOL_YYEOF;
YYDPRINTF ((stderr, "Now at end of input.\n"));
}
else if (yychar == YYerror)
{
yychar = YYUNDEF;
yytoken = YYSYMBOL_YYerror;
yyerror_range[1] = yylloc;
goto yyerrlab1;
}
else
{
yytoken = YYTRANSLATE (yychar);
YY_SYMBOL_PRINT ("Next token is", yytoken, &yylval, &yylloc);
}
yyn += yytoken;
if (yyn < 0 || YYLAST < yyn || yycheck[yyn] != yytoken)
goto yydefault;
yyn = yytable[yyn];
if (yyn <= 0)
{
if (yytable_value_is_error (yyn))
goto yyerrlab;
yyn = -yyn;
goto yyreduce;
}
if (yyerrstatus)
yyerrstatus--;
YY_SYMBOL_PRINT ("Shifting", yytoken, &yylval, &yylloc);
yystate = yyn;
YY_IGNORE_MAYBE_UNINITIALIZED_BEGIN
*++yyvsp = yylval;
YY_IGNORE_MAYBE_UNINITIALIZED_END
*++yylsp = yylloc;
yychar = YYEMPTY;
goto yynewstate;
yydefault:
yyn = yydefact[yystate];
if (yyn == 0)
goto yyerrlab;
goto yyreduce;
yyreduce:
yylen = yyr2[yyn];
yyval = yyvsp[1-yylen];
YYLLOC_DEFAULT (yyloc, (yylsp - yylen), yylen);
yyerror_range[1] = yyloc;
YY_REDUCE_PRINT (yyn);
switch (yyn)
{
case 4:
#line 55 "lib/route/pktloc_syntax.y"
{
struct rtnl_pktloc *loc;

if (!(loc = rtnl_pktloc_alloc())) {
NL_DBG(1, "Allocating a packet location "
"object failed.\n");
YYABORT;
}

loc->name = (yyvsp[-5].s);
loc->align = (yyvsp[-4].i);
loc->layer = (yyvsp[-3].i);
loc->offset = (yyvsp[-2].i);
loc->mask = (yyvsp[-1].i);
loc->shift = (yyvsp[0].i);

if (rtnl_pktloc_add(loc) < 0) {
NL_DBG(1, "Duplicate packet location entry "
"\"%s\"\n", (yyvsp[-5].s));
}

(yyval.l) = loc;
}
#line 1525 "lib/route/pktloc_syntax.c"
break;
case 5:
#line 82 "lib/route/pktloc_syntax.y"
{ (yyval.i) = (yyvsp[0].i); }
#line 1531 "lib/route/pktloc_syntax.c"
break;
case 6:
#line 84 "lib/route/pktloc_syntax.y"
{ (yyval.i) = (yyvsp[0].i); }
#line 1537 "lib/route/pktloc_syntax.c"
break;
case 7:
#line 89 "lib/route/pktloc_syntax.y"
{ (yyval.i) = TCF_LAYER_NETWORK; }
#line 1543 "lib/route/pktloc_syntax.c"
break;
case 8:
#line 91 "lib/route/pktloc_syntax.y"
{ (yyval.i) = (yyvsp[-1].i); }
#line 1549 "lib/route/pktloc_syntax.c"
break;
case 9:
#line 96 "lib/route/pktloc_syntax.y"
{ (yyval.i) = 0; }
#line 1555 "lib/route/pktloc_syntax.c"
break;
case 10:
#line 98 "lib/route/pktloc_syntax.y"
{ (yyval.i) = (yyvsp[0].i); }
#line 1561 "lib/route/pktloc_syntax.c"
break;
case 11:
#line 103 "lib/route/pktloc_syntax.y"
{ (yyval.i) = 0; }
#line 1567 "lib/route/pktloc_syntax.c"
break;
case 12:
#line 105 "lib/route/pktloc_syntax.y"
{ (yyval.i) = (yyvsp[0].i); }
#line 1573 "lib/route/pktloc_syntax.c"
break;
#line 1577 "lib/route/pktloc_syntax.c"
default: break;
}
YY_SYMBOL_PRINT ("-> $$ =", YY_CAST (yysymbol_kind_t, yyr1[yyn]), &yyval, &yyloc);
YYPOPSTACK (yylen);
yylen = 0;
*++yyvsp = yyval;
*++yylsp = yyloc;
{
const int yylhs = yyr1[yyn] - YYNTOKENS;
const int yyi = yypgoto[yylhs] + *yyssp;
yystate = (0 <= yyi && yyi <= YYLAST && yycheck[yyi] == *yyssp
? yytable[yyi]
: yydefgoto[yylhs]);
}
goto yynewstate;
yyerrlab:
yytoken = yychar == YYEMPTY ? YYSYMBOL_YYEMPTY : YYTRANSLATE (yychar);
if (!yyerrstatus)
{
++yynerrs;
{
yypcontext_t yyctx
= {yyssp, yytoken, &yylloc};
char const *yymsgp = YY_("syntax error");
int yysyntax_error_status;
yysyntax_error_status = yysyntax_error (&yymsg_alloc, &yymsg, &yyctx);
if (yysyntax_error_status == 0)
yymsgp = yymsg;
else if (yysyntax_error_status == -1)
{
if (yymsg != yymsgbuf)
YYSTACK_FREE (yymsg);
yymsg = YY_CAST (char *,
YYSTACK_ALLOC (YY_CAST (YYSIZE_T, yymsg_alloc)));
if (yymsg)
{
yysyntax_error_status
= yysyntax_error (&yymsg_alloc, &yymsg, &yyctx);
yymsgp = yymsg;
}
else
{
yymsg = yymsgbuf;
yymsg_alloc = sizeof yymsgbuf;
yysyntax_error_status = YYENOMEM;
}
}
yyerror (&yylloc, scanner, yymsgp);
if (yysyntax_error_status == YYENOMEM)
YYNOMEM;
}
}
yyerror_range[1] = yylloc;
if (yyerrstatus == 3)
{
if (yychar <= YYEOF)
{
if (yychar == YYEOF)
YYABORT;
}
else
{
yydestruct ("Error: discarding",
yytoken, &yylval, &yylloc, scanner);
yychar = YYEMPTY;
}
}
goto yyerrlab1;
yyerrorlab:
if (0)
YYERROR;
++yynerrs;
YYPOPSTACK (yylen);
yylen = 0;
YY_STACK_PRINT (yyss, yyssp);
yystate = *yyssp;
goto yyerrlab1;
yyerrlab1:
yyerrstatus = 3;
for (;;)
{
yyn = yypact[yystate];
if (!yypact_value_is_default (yyn))
{
yyn += YYSYMBOL_YYerror;
if (0 <= yyn && yyn <= YYLAST && yycheck[yyn] == YYSYMBOL_YYerror)
{
yyn = yytable[yyn];
if (0 < yyn)
break;
}
}
if (yyssp == yyss)
YYABORT;
yyerror_range[1] = *yylsp;
yydestruct ("Error: popping",
YY_ACCESSING_SYMBOL (yystate), yyvsp, yylsp, scanner);
YYPOPSTACK (1);
yystate = *yyssp;
YY_STACK_PRINT (yyss, yyssp);
}
YY_IGNORE_MAYBE_UNINITIALIZED_BEGIN
*++yyvsp = yylval;
YY_IGNORE_MAYBE_UNINITIALIZED_END
yyerror_range[2] = yylloc;
++yylsp;
YYLLOC_DEFAULT (*yylsp, yyerror_range, 2);
YY_SYMBOL_PRINT ("Shifting", YY_ACCESSING_SYMBOL (yyn), yyvsp, yylsp);
yystate = yyn;
goto yynewstate;
yyacceptlab:
yyresult = 0;
goto yyreturnlab;
yyabortlab:
yyresult = 1;
goto yyreturnlab;
yyexhaustedlab:
yyerror (&yylloc, scanner, YY_("memory exhausted"));
yyresult = 2;
goto yyreturnlab;
yyreturnlab:
if (yychar != YYEMPTY)
{
yytoken = YYTRANSLATE (yychar);
yydestruct ("Cleanup: discarding lookahead",
yytoken, &yylval, &yylloc, scanner);
}
YYPOPSTACK (yylen);
YY_STACK_PRINT (yyss, yyssp);
while (yyssp != yyss)
{
yydestruct ("Cleanup: popping",
YY_ACCESSING_SYMBOL (+*yyssp), yyvsp, yylsp, scanner);
YYPOPSTACK (1);
}
#ifndef yyoverflow
if (yyss != yyssa)
YYSTACK_FREE (yyss);
#endif
if (yymsg != yymsgbuf)
YYSTACK_FREE (yymsg);
return yyresult;
}
]====],
            ["mcpp_generated/parsers/route/pktloc_syntax.h"] =
[====[
/* Bison interface for Yacc-like parsers in C

   Copyright (C) 1984, 1989-1990, 2000-2015, 2018-2021 Free Software Foundation,
   Inc.

   This program is free software: you can redistribute it and/or modify
   it under the terms of the GNU General Public License as published by
   the Free Software Foundation, either version 3 of the License, or
   (at your option) any later version.

   This program is distributed in the hope that it will be useful,
   but WITHOUT ANY WARRANTY; without even the implied warranty of
   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
   GNU General Public License for more details.

   You should have received a copy of the GNU General Public License
   along with this program.  If not, see <https://www.gnu.org/licenses/>.  */
#ifndef YY_PKTLOC_LIB_ROUTE_PKTLOC_SYNTAX_H_INCLUDED
# define YY_PKTLOC_LIB_ROUTE_PKTLOC_SYNTAX_H_INCLUDED
#ifndef YYDEBUG
# define YYDEBUG 0
#endif
#if YYDEBUG
extern int pktloc_debug;
#endif
#ifndef YYTOKENTYPE
# define YYTOKENTYPE
enum yytokentype
{
YYEMPTY = -2,
YYEOF = 0,
YYerror = 256,
YYUNDEF = 257,
ERROR = 258,
NUMBER = 259,
LAYER = 260,
ALIGN = 261,
NAME = 262
};
typedef enum yytokentype yytoken_kind_t;
#endif
#if ! defined YYSTYPE && ! defined YYSTYPE_IS_DECLARED
union YYSTYPE
{
#line 20 "lib/route/pktloc_syntax.y"

struct rtnl_pktloc *l;
uint32_t i;
char *s;

#line 77 "lib/route/pktloc_syntax.h"
};
typedef union YYSTYPE YYSTYPE;
# define YYSTYPE_IS_TRIVIAL 1
# define YYSTYPE_IS_DECLARED 1
#endif
#if ! defined YYLTYPE && ! defined YYLTYPE_IS_DECLARED
typedef struct YYLTYPE YYLTYPE;
struct YYLTYPE
{
int first_line;
int first_column;
int last_line;
int last_column;
};
# define YYLTYPE_IS_DECLARED 1
# define YYLTYPE_IS_TRIVIAL 1
#endif
int pktloc_parse (void *scanner);
#endif
]====],
            ["mcpp_generated/parsers/route/cls/ematch_grammar.c"] =
[====[
#line 2 "lib/route/cls/ematch_grammar.c"
#include "nl-default.h"
#line 5 "lib/route/cls/ematch_grammar.c"
#define YY_INT_ALIGNED short int
#define FLEX_SCANNER
#define YY_FLEX_MAJOR_VERSION 2
#define YY_FLEX_MINOR_VERSION 6
#define YY_FLEX_SUBMINOR_VERSION 4
#if YY_FLEX_SUBMINOR_VERSION > 0
#define FLEX_BETA
#endif
#ifdef yy_create_buffer
#define ematch__create_buffer_ALREADY_DEFINED
#else
#define yy_create_buffer ematch__create_buffer
#endif
#ifdef yy_delete_buffer
#define ematch__delete_buffer_ALREADY_DEFINED
#else
#define yy_delete_buffer ematch__delete_buffer
#endif
#ifdef yy_scan_buffer
#define ematch__scan_buffer_ALREADY_DEFINED
#else
#define yy_scan_buffer ematch__scan_buffer
#endif
#ifdef yy_scan_string
#define ematch__scan_string_ALREADY_DEFINED
#else
#define yy_scan_string ematch__scan_string
#endif
#ifdef yy_scan_bytes
#define ematch__scan_bytes_ALREADY_DEFINED
#else
#define yy_scan_bytes ematch__scan_bytes
#endif
#ifdef yy_init_buffer
#define ematch__init_buffer_ALREADY_DEFINED
#else
#define yy_init_buffer ematch__init_buffer
#endif
#ifdef yy_flush_buffer
#define ematch__flush_buffer_ALREADY_DEFINED
#else
#define yy_flush_buffer ematch__flush_buffer
#endif
#ifdef yy_load_buffer_state
#define ematch__load_buffer_state_ALREADY_DEFINED
#else
#define yy_load_buffer_state ematch__load_buffer_state
#endif
#ifdef yy_switch_to_buffer
#define ematch__switch_to_buffer_ALREADY_DEFINED
#else
#define yy_switch_to_buffer ematch__switch_to_buffer
#endif
#ifdef yypush_buffer_state
#define ematch_push_buffer_state_ALREADY_DEFINED
#else
#define yypush_buffer_state ematch_push_buffer_state
#endif
#ifdef yypop_buffer_state
#define ematch_pop_buffer_state_ALREADY_DEFINED
#else
#define yypop_buffer_state ematch_pop_buffer_state
#endif
#ifdef yyensure_buffer_stack
#define ematch_ensure_buffer_stack_ALREADY_DEFINED
#else
#define yyensure_buffer_stack ematch_ensure_buffer_stack
#endif
#ifdef yylex
#define ematch_lex_ALREADY_DEFINED
#else
#define yylex ematch_lex
#endif
#ifdef yyrestart
#define ematch_restart_ALREADY_DEFINED
#else
#define yyrestart ematch_restart
#endif
#ifdef yylex_init
#define ematch_lex_init_ALREADY_DEFINED
#else
#define yylex_init ematch_lex_init
#endif
#ifdef yylex_init_extra
#define ematch_lex_init_extra_ALREADY_DEFINED
#else
#define yylex_init_extra ematch_lex_init_extra
#endif
#ifdef yylex_destroy
#define ematch_lex_destroy_ALREADY_DEFINED
#else
#define yylex_destroy ematch_lex_destroy
#endif
#ifdef yyget_debug
#define ematch_get_debug_ALREADY_DEFINED
#else
#define yyget_debug ematch_get_debug
#endif
#ifdef yyset_debug
#define ematch_set_debug_ALREADY_DEFINED
#else
#define yyset_debug ematch_set_debug
#endif
#ifdef yyget_extra
#define ematch_get_extra_ALREADY_DEFINED
#else
#define yyget_extra ematch_get_extra
#endif
#ifdef yyset_extra
#define ematch_set_extra_ALREADY_DEFINED
#else
#define yyset_extra ematch_set_extra
#endif
#ifdef yyget_in
#define ematch_get_in_ALREADY_DEFINED
#else
#define yyget_in ematch_get_in
#endif
#ifdef yyset_in
#define ematch_set_in_ALREADY_DEFINED
#else
#define yyset_in ematch_set_in
#endif
#ifdef yyget_out
#define ematch_get_out_ALREADY_DEFINED
#else
#define yyget_out ematch_get_out
#endif
#ifdef yyset_out
#define ematch_set_out_ALREADY_DEFINED
#else
#define yyset_out ematch_set_out
#endif
#ifdef yyget_leng
#define ematch_get_leng_ALREADY_DEFINED
#else
#define yyget_leng ematch_get_leng
#endif
#ifdef yyget_text
#define ematch_get_text_ALREADY_DEFINED
#else
#define yyget_text ematch_get_text
#endif
#ifdef yyget_lineno
#define ematch_get_lineno_ALREADY_DEFINED
#else
#define yyget_lineno ematch_get_lineno
#endif
#ifdef yyset_lineno
#define ematch_set_lineno_ALREADY_DEFINED
#else
#define yyset_lineno ematch_set_lineno
#endif
#ifdef yyget_column
#define ematch_get_column_ALREADY_DEFINED
#else
#define yyget_column ematch_get_column
#endif
#ifdef yyset_column
#define ematch_set_column_ALREADY_DEFINED
#else
#define yyset_column ematch_set_column
#endif
#ifdef yywrap
#define ematch_wrap_ALREADY_DEFINED
#else
#define yywrap ematch_wrap
#endif
#ifdef yyget_lval
#define ematch_get_lval_ALREADY_DEFINED
#else
#define yyget_lval ematch_get_lval
#endif
#ifdef yyset_lval
#define ematch_set_lval_ALREADY_DEFINED
#else
#define yyset_lval ematch_set_lval
#endif
#ifdef yyalloc
#define ematch_alloc_ALREADY_DEFINED
#else
#define yyalloc ematch_alloc
#endif
#ifdef yyrealloc
#define ematch_realloc_ALREADY_DEFINED
#else
#define yyrealloc ematch_realloc
#endif
#ifdef yyfree
#define ematch_free_ALREADY_DEFINED
#else
#define yyfree ematch_free
#endif
#include <stdio.h>
#include <string.h>
#include <errno.h>
#include <stdlib.h>
#ifndef FLEXINT_H
#define FLEXINT_H
#if defined (__STDC_VERSION__) && __STDC_VERSION__ >= 199901L
#ifndef __STDC_LIMIT_MACROS
#define __STDC_LIMIT_MACROS 1
#endif
#include <inttypes.h>
typedef int8_t flex_int8_t;
typedef uint8_t flex_uint8_t;
typedef int16_t flex_int16_t;
typedef uint16_t flex_uint16_t;
typedef int32_t flex_int32_t;
typedef uint32_t flex_uint32_t;
#else
typedef signed char flex_int8_t;
typedef short int flex_int16_t;
typedef int flex_int32_t;
typedef unsigned char flex_uint8_t;
typedef unsigned short int flex_uint16_t;
typedef unsigned int flex_uint32_t;
#ifndef INT8_MIN
#define INT8_MIN (-128)
#endif
#ifndef INT16_MIN
#define INT16_MIN (-32767-1)
#endif
#ifndef INT32_MIN
#define INT32_MIN (-2147483647-1)
#endif
#ifndef INT8_MAX
#define INT8_MAX (127)
#endif
#ifndef INT16_MAX
#define INT16_MAX (32767)
#endif
#ifndef INT32_MAX
#define INT32_MAX (2147483647)
#endif
#ifndef UINT8_MAX
#define UINT8_MAX (255U)
#endif
#ifndef UINT16_MAX
#define UINT16_MAX (65535U)
#endif
#ifndef UINT32_MAX
#define UINT32_MAX (4294967295U)
#endif
#ifndef SIZE_MAX
#define SIZE_MAX (~(size_t)0)
#endif
#endif
#endif
#define yyconst const
#if defined(__GNUC__) && __GNUC__ >= 3
#define yynoreturn __attribute__((__noreturn__))
#else
#define yynoreturn
#endif
#define YY_NULL 0
#define YY_SC_TO_UI(c) ((YY_CHAR) (c))
#ifndef YY_TYPEDEF_YY_SCANNER_T
#define YY_TYPEDEF_YY_SCANNER_T
typedef void* yyscan_t;
#endif
#define yyin yyg->yyin_r
#define yyout yyg->yyout_r
#define yyextra yyg->yyextra_r
#define yyleng yyg->yyleng_r
#define yytext yyg->yytext_r
#define yylineno (YY_CURRENT_BUFFER_LVALUE->yy_bs_lineno)
#define yycolumn (YY_CURRENT_BUFFER_LVALUE->yy_bs_column)
#define yy_flex_debug yyg->yy_flex_debug_r
#define BEGIN yyg->yy_start = 1 + 2 *
#define YY_START ((yyg->yy_start - 1) / 2)
#define YYSTATE YY_START
#define YY_STATE_EOF(state) (YY_END_OF_BUFFER + state + 1)
#define YY_NEW_FILE yyrestart( yyin , yyscanner )
#define YY_END_OF_BUFFER_CHAR 0
#ifndef YY_BUF_SIZE
#ifdef __ia64__
#define YY_BUF_SIZE 32768
#else
#define YY_BUF_SIZE 16384
#endif
#endif
#define YY_STATE_BUF_SIZE ((YY_BUF_SIZE + 2) * sizeof(yy_state_type))
#ifndef YY_TYPEDEF_YY_BUFFER_STATE
#define YY_TYPEDEF_YY_BUFFER_STATE
typedef struct yy_buffer_state *YY_BUFFER_STATE;
#endif
#ifndef YY_TYPEDEF_YY_SIZE_T
#define YY_TYPEDEF_YY_SIZE_T
typedef size_t yy_size_t;
#endif
#define EOB_ACT_CONTINUE_SCAN 0
#define EOB_ACT_END_OF_FILE 1
#define EOB_ACT_LAST_MATCH 2
#define YY_LESS_LINENO(n)
#define YY_LINENO_REWIND_TO(ptr)
#define yyless(n) \
do \
{ \
\
int yyless_macro_arg = (n); \
YY_LESS_LINENO(yyless_macro_arg);\
*yy_cp = yyg->yy_hold_char; \
YY_RESTORE_YY_MORE_OFFSET \
yyg->yy_c_buf_p = yy_cp = yy_bp + yyless_macro_arg - YY_MORE_ADJ; \
YY_DO_BEFORE_ACTION; \
} \
while ( 0 )
#define unput(c) yyunput( c, yyg->yytext_ptr , yyscanner )
#ifndef YY_STRUCT_YY_BUFFER_STATE
#define YY_STRUCT_YY_BUFFER_STATE
struct yy_buffer_state
{
FILE *yy_input_file;
char *yy_ch_buf;
char *yy_buf_pos;
int yy_buf_size;
int yy_n_chars;
int yy_is_our_buffer;
int yy_is_interactive;
int yy_at_bol;
int yy_bs_lineno;
int yy_bs_column;
int yy_fill_buffer;
int yy_buffer_status;
#define YY_BUFFER_NEW 0
#define YY_BUFFER_NORMAL 1
#define YY_BUFFER_EOF_PENDING 2
};
#endif
#define YY_CURRENT_BUFFER ( yyg->yy_buffer_stack \
? yyg->yy_buffer_stack[yyg->yy_buffer_stack_top] \
: NULL)
#define YY_CURRENT_BUFFER_LVALUE yyg->yy_buffer_stack[yyg->yy_buffer_stack_top]
void yyrestart ( FILE *input_file , yyscan_t yyscanner );
void yy_switch_to_buffer ( YY_BUFFER_STATE new_buffer , yyscan_t yyscanner );
YY_BUFFER_STATE yy_create_buffer ( FILE *file, int size , yyscan_t yyscanner );
void yy_delete_buffer ( YY_BUFFER_STATE b , yyscan_t yyscanner );
void yy_flush_buffer ( YY_BUFFER_STATE b , yyscan_t yyscanner );
void yypush_buffer_state ( YY_BUFFER_STATE new_buffer , yyscan_t yyscanner );
void yypop_buffer_state ( yyscan_t yyscanner );
static void yyensure_buffer_stack ( yyscan_t yyscanner );
static void yy_load_buffer_state ( yyscan_t yyscanner );
static void yy_init_buffer ( YY_BUFFER_STATE b, FILE *file , yyscan_t yyscanner );
#define YY_FLUSH_BUFFER yy_flush_buffer( YY_CURRENT_BUFFER , yyscanner)
YY_BUFFER_STATE yy_scan_buffer ( char *base, yy_size_t size , yyscan_t yyscanner );
YY_BUFFER_STATE yy_scan_string ( const char *yy_str , yyscan_t yyscanner );
YY_BUFFER_STATE yy_scan_bytes ( const char *bytes, int len , yyscan_t yyscanner );
void *yyalloc ( yy_size_t , yyscan_t yyscanner );
void *yyrealloc ( void *, yy_size_t , yyscan_t yyscanner );
void yyfree ( void * , yyscan_t yyscanner );
#define yy_new_buffer yy_create_buffer
#define yy_set_interactive(is_interactive) \
{ \
if ( ! YY_CURRENT_BUFFER ){ \
yyensure_buffer_stack (yyscanner); \
YY_CURRENT_BUFFER_LVALUE = \
yy_create_buffer( yyin, YY_BUF_SIZE , yyscanner); \
} \
YY_CURRENT_BUFFER_LVALUE->yy_is_interactive = is_interactive; \
}
#define yy_set_bol(at_bol) \
{ \
if ( ! YY_CURRENT_BUFFER ){\
yyensure_buffer_stack (yyscanner); \
YY_CURRENT_BUFFER_LVALUE = \
yy_create_buffer( yyin, YY_BUF_SIZE , yyscanner); \
} \
YY_CURRENT_BUFFER_LVALUE->yy_at_bol = at_bol; \
}
#define YY_AT_BOL() (YY_CURRENT_BUFFER_LVALUE->yy_at_bol)
#define ematch_wrap(yyscanner) ( 1)
#define YY_SKIP_YYWRAP
typedef flex_uint8_t YY_CHAR;
typedef int yy_state_type;
#define yytext_ptr yytext_r
static yy_state_type yy_get_previous_state ( yyscan_t yyscanner );
static yy_state_type yy_try_NUL_trans ( yy_state_type current_state , yyscan_t yyscanner);
static int yy_get_next_buffer ( yyscan_t yyscanner );
static void yynoreturn yy_fatal_error ( const char* msg , yyscan_t yyscanner );
#define YY_DO_BEFORE_ACTION \
yyg->yytext_ptr = yy_bp; \
yyleng = (int) (yy_cp - yy_bp); \
yyg->yy_hold_char = *yy_cp; \
*yy_cp = '\0'; \
yyg->yy_c_buf_p = yy_cp;
#define YY_NUM_RULES 91
#define YY_END_OF_BUFFER 92
struct yy_trans_info
{
flex_int32_t yy_verify;
flex_int32_t yy_nxt;
};
static const flex_int16_t yy_accept[393] =
{ 0,
0, 0, 0, 0, 92, 90, 1, 18, 2, 26,
23, 24, 30, 5, 5, 12, 8, 10, 90, 90,
90, 90, 90, 90, 90, 90, 90, 90, 90, 90,
90, 90, 90, 90, 90, 90, 90, 90, 90, 90,
90, 91, 3, 91, 4, 90, 1, 14, 5, 90,
28, 90, 29, 90, 90, 90, 40, 90, 90, 90,
90, 90, 15, 90, 90, 90, 90, 32, 90, 90,
90, 33, 90, 90, 7, 9, 90, 11, 90, 90,
90, 90, 90, 90, 90, 90, 90, 16, 3, 6,
13, 19, 37, 90, 39, 90, 90, 90, 38, 17,
90, 90, 42, 90, 90, 34, 35, 90, 47, 90,
90, 90, 90, 90, 90, 90, 90, 90, 90, 90,
90, 90, 31, 36, 25, 22, 90, 90, 21, 90,
90, 90, 90, 90, 54, 90, 90, 48, 90, 90,
90, 90, 90, 90, 90, 90, 90, 90, 90, 90,
90, 90, 90, 90, 90, 90, 86, 90, 27, 90,
90, 90, 90, 90, 90, 90, 49, 90, 90, 57,
90, 90, 90, 90, 90, 90, 90, 90, 90, 90,
90, 90, 90, 90, 90, 90, 90, 90, 90, 90,
90, 90, 90, 90, 90, 90, 90, 90, 53, 51,
90, 43, 90, 87, 90, 90, 90, 90, 90, 90,
90, 90, 90, 90, 90, 90, 90, 90, 90, 90,
90, 90, 90, 90, 90, 90, 90, 90, 20, 90,
52, 88, 90, 50, 90, 90, 90, 90, 90, 90,
90, 76, 90, 90, 80, 90, 90, 90, 90, 90,
90, 90, 90, 90, 90, 90, 90, 90, 90, 90,
66, 90, 90, 55, 90, 90, 90, 90, 90, 90,
90, 90, 90, 90, 90, 65, 90, 90, 90, 90,
90, 60, 90, 90, 90, 90, 90, 90, 90, 59,
90, 90, 41, 44, 45, 46, 56, 90, 74, 90,
90, 58, 90, 90, 90, 90, 62, 90, 90, 61,
90, 90, 90, 90, 90, 63, 90, 90, 90, 90,
90, 90, 90, 90, 90, 90, 90, 90, 90, 90,
90, 90, 90, 90, 90, 90, 90, 90, 90, 89,
72, 90, 90, 90, 70, 81, 82, 90, 90, 90,
64, 71, 83, 90, 90, 90, 90, 90, 90, 90,
90, 90, 90, 90, 90, 90, 90, 90, 77, 90,
67, 75, 90, 68, 90, 90, 78, 90, 90, 84,
69, 90, 90, 90, 90, 90, 90, 85, 73, 90,
79, 0
} ;
static const YY_CHAR yy_ec[256] =
{ 0,
1, 1, 1, 1, 1, 1, 1, 1, 2, 3,
1, 1, 2, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 2, 4, 5, 1, 1, 1, 6, 1, 7,
8, 1, 9, 1, 1, 1, 1, 10, 11, 12,
13, 14, 14, 15, 14, 16, 14, 1, 1, 17,
18, 19, 1, 1, 20, 21, 22, 23, 24, 25,
1, 26, 27, 1, 28, 29, 30, 31, 32, 33,
1, 34, 35, 36, 37, 1, 1, 38, 1, 1,
1, 39, 1, 1, 40, 1, 41, 42, 43, 44,
45, 46, 47, 48, 49, 1, 50, 51, 52, 53,
54, 55, 56, 57, 58, 59, 60, 61, 62, 63,
64, 1, 1, 65, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1
} ;
static const YY_CHAR yy_meta[66] =
{ 0,
1, 2, 3, 1, 3, 2, 2, 2, 2, 1,
1, 1, 1, 1, 1, 1, 2, 2, 2, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 4, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 2
} ;
static const flex_int16_t yy_base[396] =
{ 0,
0, 0, 63, 64, 537, 0, 68, 0, 538, 530,
538, 538, 538, 62, 69, 538, 538, 516, 55, 57,
52, 55, 60, 67, 72, 73, 64, 79, 75, 100,
115, 65, 83, 475, 102, 117, 118, 89, 121, 131,
482, 467, 0, 538, 538, 0, 133, 538, 167, 179,
538, 123, 0, 111, 124, 132, 516, 153, 138, 151,
169, 171, 0, 172, 170, 178, 171, 0, 129, 515,
517, 0, 469, 466, 0, 0, 485, 0, 183, 466,
41, 471, 186, 475, 482, 183, 480, 538, 0, 0,
0, 0, 0, 184, 0, 187, 189, 207, 0, 0,
206, 218, 0, 208, 215, 0, 0, 479, 466, 474,
466, 466, 194, 461, 455, 469, 461, 462, 469, 228,
456, 455, 0, 0, 0, 0, 226, 213, 0, 217,
456, 465, 464, 459, 0, 458, 438, 0, 447, 446,
458, 452, 439, 204, 442, 438, 237, 453, 444, 451,
434, 249, 236, 426, 199, 445, 0, 220, 0, 227,
443, 435, 425, 432, 431, 428, 0, 430, 423, 0,
432, 429, 427, 417, 419, 423, 417, 415, 419, 408,
208, 409, 152, 424, 408, 414, 406, 421, 423, 408,
417, 412, 415, 235, 261, 406, 413, 410, 0, 0,
411, 0, 397, 0, 414, 399, 399, 411, 401, 387,
400, 400, 406, 391, 385, 257, 400, 384, 389, 381,
395, 379, 258, 378, 391, 383, 375, 370, 0, 262,
0, 0, 392, 0, 382, 388, 386, 384, 371, 375,
384, 0, 379, 382, 0, 368, 365, 360, 365, 369,
364, 371, 375, 369, 361, 368, 355, 350, 360, 363,
0, 367, 361, 0, 266, 294, 361, 363, 345, 362,
350, 336, 342, 341, 354, 0, 345, 349, 332, 341,
333, 0, 350, 350, 331, 334, 336, 340, 333, 0,
266, 344, 0, 0, 0, 0, 0, 340, 0, 333,
336, 0, 336, 320, 328, 332, 0, 335, 330, 0,
323, 330, 325, 309, 325, 0, 324, 317, 307, 311,
315, 318, 310, 322, 312, 320, 306, 299, 303, 305,
314, 314, 300, 299, 297, 299, 304, 303, 296, 0,
0, 305, 293, 302, 0, 0, 0, 289, 287, 287,
0, 0, 0, 286, 279, 285, 283, 285, 287, 290,
281, 265, 275, 277, 273, 270, 266, 261, 0, 268,
0, 0, 264, 0, 265, 214, 0, 207, 209, 0,
0, 205, 170, 109, 93, 75, 53, 0, 0, 57,
0, 538, 325, 329, 333
} ;
static const flex_int16_t yy_def[396] =
{ 0,
392, 1, 393, 393, 392, 394, 392, 394, 392, 392,
392, 392, 392, 394, 394, 392, 392, 392, 394, 394,
394, 394, 394, 394, 394, 394, 394, 394, 394, 394,
394, 394, 394, 394, 394, 394, 394, 394, 394, 394,
394, 392, 395, 392, 392, 394, 392, 392, 394, 394,
392, 394, 394, 394, 394, 394, 394, 394, 394, 394,
394, 394, 394, 394, 394, 394, 394, 394, 394, 394,
394, 394, 394, 394, 394, 394, 394, 394, 394, 394,
394, 394, 394, 394, 394, 394, 394, 392, 395, 50,
394, 394, 394, 394, 394, 394, 394, 394, 394, 394,
394, 394, 394, 394, 394, 394, 394, 394, 394, 394,
394, 394, 394, 394, 394, 394, 394, 394, 394, 394,
394, 394, 394, 394, 394, 394, 394, 394, 394, 394,
394, 394, 394, 394, 394, 394, 394, 394, 394, 394,
394, 394, 394, 394, 394, 394, 394, 394, 394, 394,
394, 394, 394, 394, 394, 394, 394, 394, 394, 394,
394, 394, 394, 394, 394, 394, 394, 394, 394, 394,
394, 394, 394, 394, 394, 394, 394, 394, 394, 394,
394, 394, 394, 394, 394, 394, 394, 394, 394, 394,
394, 394, 394, 394, 394, 394, 394, 394, 394, 394,
394, 394, 394, 394, 394, 394, 394, 394, 394, 394,
394, 394, 394, 394, 394, 394, 394, 394, 394, 394,
394, 394, 394, 394, 394, 394, 394, 394, 394, 394,
394, 394, 394, 394, 394, 394, 394, 394, 394, 394,
394, 394, 394, 394, 394, 394, 394, 394, 394, 394,
394, 394, 394, 394, 394, 394, 394, 394, 394, 394,
394, 394, 394, 394, 394, 394, 394, 394, 394, 394,
394, 394, 394, 394, 394, 394, 394, 394, 394, 394,
394, 394, 394, 394, 394, 394, 394, 394, 394, 394,
394, 394, 394, 394, 394, 394, 394, 394, 394, 394,
394, 394, 394, 394, 394, 394, 394, 394, 394, 394,
394, 394, 394, 394, 394, 394, 394, 394, 394, 394,
394, 394, 394, 394, 394, 394, 394, 394, 394, 394,
394, 394, 394, 394, 394, 394, 394, 394, 394, 394,
394, 394, 394, 394, 394, 394, 394, 394, 394, 394,
394, 394, 394, 394, 394, 394, 394, 394, 394, 394,
394, 394, 394, 394, 394, 394, 394, 394, 394, 394,
394, 394, 394, 394, 394, 394, 394, 394, 394, 394,
394, 394, 394, 394, 394, 394, 394, 394, 394, 394,
394, 0, 392, 392, 392
} ;
static const flex_int16_t yy_nxt[604] =
{ 0,
6, 7, 7, 8, 9, 10, 11, 12, 13, 14,
15, 15, 15, 15, 15, 15, 16, 17, 18, 19,
6, 20, 6, 21, 22, 6, 23, 6, 24, 25,
26, 27, 28, 6, 29, 30, 31, 6, 6, 6,
19, 6, 20, 32, 33, 22, 34, 6, 23, 6,
35, 36, 26, 27, 37, 6, 38, 39, 40, 31,
41, 6, 6, 6, 42, 44, 44, 45, 45, 47,
47, 49, 49, 49, 49, 49, 49, 49, 49, 49,
49, 49, 49, 49, 49, 52, 54, 55, 56, 114,
53, 59, 57, 58, 115, 60, 61, 63, 64, 50,
65, 44, 44, 391, 62, 73, 390, 52, 54, 74,
55, 56, 59, 53, 57, 58, 60, 61, 55, 64,
63, 66, 65, 67, 50, 70, 62, 71, 58, 82,
72, 68, 389, 69, 47, 47, 59, 64, 75, 388,
60, 55, 66, 92, 67, 91, 65, 83, 105, 93,
58, 84, 66, 68, 67, 77, 69, 79, 64, 387,
78, 60, 68, 94, 69, 92, 91, 80, 65, 105,
85, 93, 97, 86, 81, 67, 49, 49, 49, 49,
49, 49, 49, 96, 68, 94, 98, 69, 90, 90,
90, 90, 90, 90, 90, 97, 102, 217, 90, 90,
90, 90, 90, 90, 99, 96, 100, 101, 104, 98,
103, 218, 386, 123, 124, 103, 125, 97, 102, 90,
90, 90, 90, 90, 90, 111, 126, 99, 117, 100,
101, 121, 103, 104, 118, 123, 124, 103, 125, 112,
97, 127, 128, 129, 136, 130, 172, 126, 159, 158,
191, 160, 137, 194, 173, 192, 214, 385, 384, 195,
383, 215, 382, 128, 127, 229, 129, 130, 144, 145,
158, 159, 146, 147, 160, 148, 194, 176, 149, 150,
186, 195, 151, 187, 152, 153, 154, 229, 188, 155,
177, 182, 230, 183, 189, 265, 247, 257, 248, 258,
184, 293, 185, 294, 295, 296, 318, 249, 381, 380,
379, 378, 377, 376, 230, 250, 259, 375, 265, 374,
373, 319, 372, 371, 293, 43, 43, 43, 43, 46,
370, 369, 46, 89, 89, 368, 367, 366, 365, 364,
363, 362, 361, 360, 359, 358, 357, 356, 355, 354,
353, 352, 351, 350, 349, 348, 347, 346, 345, 344,
343, 342, 341, 340, 339, 338, 337, 336, 335, 334,
333, 332, 331, 330, 329, 328, 327, 326, 325, 324,
323, 322, 321, 320, 317, 316, 315, 314, 313, 312,
311, 310, 309, 308, 307, 306, 305, 304, 303, 302,
301, 300, 299, 298, 297, 292, 291, 290, 289, 288,
287, 286, 285, 284, 283, 282, 281, 280, 279, 278,
277, 276, 275, 274, 273, 272, 271, 270, 269, 268,
267, 266, 264, 263, 262, 261, 260, 256, 255, 254,
253, 252, 251, 246, 245, 244, 243, 242, 241, 240,
239, 238, 237, 236, 235, 234, 233, 232, 231, 228,
227, 226, 225, 224, 223, 222, 221, 220, 219, 216,
213, 212, 211, 210, 209, 208, 207, 206, 205, 204,
203, 202, 201, 200, 199, 198, 197, 196, 193, 190,
181, 180, 179, 178, 175, 174, 171, 170, 169, 168,
167, 166, 165, 164, 163, 162, 161, 157, 156, 143,
142, 141, 140, 139, 138, 135, 134, 133, 132, 131,
122, 120, 119, 116, 113, 110, 109, 108, 107, 106,
95, 88, 87, 76, 51, 48, 392, 5, 392, 392,
392, 392, 392, 392, 392, 392, 392, 392, 392, 392,
392, 392, 392, 392, 392, 392, 392, 392, 392, 392,
392, 392, 392, 392, 392, 392, 392, 392, 392, 392,
392, 392, 392, 392, 392, 392, 392, 392, 392, 392,
392, 392, 392, 392, 392, 392, 392, 392, 392, 392,
392, 392, 392, 392, 392, 392, 392, 392, 392, 392,
392, 392, 392
} ;
static const flex_int16_t yy_chk[604] =
{ 0,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 3, 4, 3, 4, 7,
7, 14, 14, 14, 14, 14, 14, 14, 15, 15,
15, 15, 15, 15, 15, 19, 20, 21, 22, 81,
19, 25, 23, 24, 81, 25, 26, 27, 28, 14,
29, 3, 4, 390, 26, 32, 387, 19, 20, 32,
21, 22, 25, 19, 23, 24, 25, 26, 33, 28,
27, 30, 29, 30, 14, 31, 26, 31, 35, 38,
31, 30, 386, 30, 47, 47, 36, 37, 33, 385,
36, 33, 30, 54, 30, 52, 39, 38, 69, 55,
35, 38, 40, 30, 40, 35, 30, 36, 37, 384,
35, 36, 40, 56, 40, 54, 52, 37, 39, 69,
39, 55, 59, 40, 37, 40, 49, 49, 49, 49,
49, 49, 49, 58, 40, 56, 60, 40, 50, 50,
50, 50, 50, 50, 50, 59, 65, 183, 50, 50,
50, 50, 50, 50, 61, 58, 62, 64, 67, 60,
66, 183, 383, 94, 96, 86, 97, 79, 65, 50,
50, 50, 50, 50, 50, 79, 98, 61, 83, 62,
64, 86, 66, 67, 83, 94, 96, 86, 97, 79,
79, 101, 102, 104, 113, 105, 144, 98, 128, 127,
155, 130, 113, 158, 144, 155, 181, 382, 379, 160,
378, 181, 376, 102, 101, 194, 104, 105, 120, 120,
127, 128, 120, 120, 130, 120, 158, 147, 120, 120,
153, 160, 120, 153, 120, 120, 120, 194, 153, 120,
147, 152, 195, 152, 153, 230, 216, 223, 216, 223,
152, 265, 152, 266, 266, 266, 291, 216, 375, 373,
370, 368, 367, 366, 195, 216, 223, 365, 230, 364,
363, 291, 362, 361, 265, 393, 393, 393, 393, 394,
360, 359, 394, 395, 395, 358, 357, 356, 355, 354,
350, 349, 348, 344, 343, 342, 339, 338, 337, 336,
335, 334, 333, 332, 331, 330, 329, 328, 327, 326,
325, 324, 323, 322, 321, 320, 319, 318, 317, 315,
314, 313, 312, 311, 309, 308, 306, 305, 304, 303,
301, 300, 298, 292, 289, 288, 287, 286, 285, 284,
283, 281, 280, 279, 278, 277, 275, 274, 273, 272,
271, 270, 269, 268, 267, 263, 262, 260, 259, 258,
257, 256, 255, 254, 253, 252, 251, 250, 249, 248,
247, 246, 244, 243, 241, 240, 239, 238, 237, 236,
235, 233, 228, 227, 226, 225, 224, 222, 221, 220,
219, 218, 217, 215, 214, 213, 212, 211, 210, 209,
208, 207, 206, 205, 203, 201, 198, 197, 196, 193,
192, 191, 190, 189, 188, 187, 186, 185, 184, 182,
180, 179, 178, 177, 176, 175, 174, 173, 172, 171,
169, 168, 166, 165, 164, 163, 162, 161, 156, 154,
151, 150, 149, 148, 146, 145, 143, 142, 141, 140,
139, 137, 136, 134, 133, 132, 131, 122, 121, 119,
118, 117, 116, 115, 114, 112, 111, 110, 109, 108,
87, 85, 84, 82, 80, 77, 74, 73, 71, 70,
57, 42, 41, 34, 18, 10, 5, 392, 392, 392,
392, 392, 392, 392, 392, 392, 392, 392, 392, 392,
392, 392, 392, 392, 392, 392, 392, 392, 392, 392,
392, 392, 392, 392, 392, 392, 392, 392, 392, 392,
392, 392, 392, 392, 392, 392, 392, 392, 392, 392,
392, 392, 392, 392, 392, 392, 392, 392, 392, 392,
392, 392, 392, 392, 392, 392, 392, 392, 392, 392,
392, 392, 392
} ;
#define REJECT reject_used_but_not_detected
#define yymore() yymore_used_but_not_detected
#define YY_MORE_ADJ 0
#define YY_RESTORE_YY_MORE_OFFSET
#line 1 "lib/route/cls/ematch_grammar.l"
/* SPDX-License-Identifier: LGPL-2.1-only */




#line 10 "lib/route/cls/ematch_grammar.l"
#include <linux/tc_ematch/tc_em_cmp.h>

#include <netlink/netlink.h>
#include <netlink/route/cls/ematch.h>
#include <netlink/route/cls/ematch/cmp.h>

#include "nl-route.h"

#include "ematch_syntax.h"

int ematch_get_column(yyscan_t);
void ematch_set_column(int, yyscan_t);
#line 928 "lib/route/cls/ematch_grammar.c"
#define YY_NO_INPUT 1
#line 931 "lib/route/cls/ematch_grammar.c"
#define INITIAL 0
#define QUOTE 1
#ifndef YY_NO_UNISTD_H
#include <unistd.h>
#endif
#ifndef YY_EXTRA_TYPE
#define YY_EXTRA_TYPE void *
#endif
struct yyguts_t
{
YY_EXTRA_TYPE yyextra_r;
FILE *yyin_r, *yyout_r;
size_t yy_buffer_stack_top;
size_t yy_buffer_stack_max;
YY_BUFFER_STATE * yy_buffer_stack;
char yy_hold_char;
int yy_n_chars;
int yyleng_r;
char *yy_c_buf_p;
int yy_init;
int yy_start;
int yy_did_buffer_switch_on_eof;
int yy_start_stack_ptr;
int yy_start_stack_depth;
int *yy_start_stack;
yy_state_type yy_last_accepting_state;
char* yy_last_accepting_cpos;
int yylineno_r;
int yy_flex_debug_r;
char *yytext_r;
int yy_more_flag;
int yy_more_len;
YYSTYPE * yylval_r;
};
static int yy_init_globals ( yyscan_t yyscanner );
# define yylval yyg->yylval_r
int yylex_init (yyscan_t* scanner);
int yylex_init_extra ( YY_EXTRA_TYPE user_defined, yyscan_t* scanner);
int yylex_destroy ( yyscan_t yyscanner );
int yyget_debug ( yyscan_t yyscanner );
void yyset_debug ( int debug_flag , yyscan_t yyscanner );
YY_EXTRA_TYPE yyget_extra ( yyscan_t yyscanner );
void yyset_extra ( YY_EXTRA_TYPE user_defined , yyscan_t yyscanner );
FILE *yyget_in ( yyscan_t yyscanner );
void yyset_in ( FILE * _in_str , yyscan_t yyscanner );
FILE *yyget_out ( yyscan_t yyscanner );
void yyset_out ( FILE * _out_str , yyscan_t yyscanner );
int yyget_leng ( yyscan_t yyscanner );
char *yyget_text ( yyscan_t yyscanner );
int yyget_lineno ( yyscan_t yyscanner );
void yyset_lineno ( int _line_number , yyscan_t yyscanner );
int yyget_column ( yyscan_t yyscanner );
void yyset_column ( int _column_no , yyscan_t yyscanner );
YYSTYPE * yyget_lval ( yyscan_t yyscanner );
void yyset_lval ( YYSTYPE * yylval_param , yyscan_t yyscanner );
#ifndef YY_SKIP_YYWRAP
#ifdef __cplusplus
extern "C" int yywrap ( yyscan_t yyscanner );
#else
extern int yywrap ( yyscan_t yyscanner );
#endif
#endif
#ifndef YY_NO_UNPUT
#endif
#ifndef yytext_ptr
static void yy_flex_strncpy ( char *, const char *, int , yyscan_t yyscanner);
#endif
#ifdef YY_NEED_STRLEN
static int yy_flex_strlen ( const char * , yyscan_t yyscanner);
#endif
#ifndef YY_NO_INPUT
#ifdef __cplusplus
static int yyinput ( yyscan_t yyscanner );
#else
static int input ( yyscan_t yyscanner );
#endif
#endif
#ifndef YY_READ_BUF_SIZE
#ifdef __ia64__
#define YY_READ_BUF_SIZE 16384
#else
#define YY_READ_BUF_SIZE 8192
#endif
#endif
#ifndef ECHO
#define ECHO do { if (fwrite( yytext, (size_t) yyleng, 1, yyout )) {} } while (0)
#endif
#ifndef YY_INPUT
#define YY_INPUT(buf,result,max_size) \
if ( YY_CURRENT_BUFFER_LVALUE->yy_is_interactive ) \
{ \
int c = '*'; \
int n; \
for ( n = 0; n < max_size && \
(c = getc( yyin )) != EOF && c != '\n'; ++n ) \
buf[n] = (char) c; \
if ( c == '\n' ) \
buf[n++] = (char) c; \
if ( c == EOF && ferror( yyin ) ) \
YY_FATAL_ERROR( "input in flex scanner failed" ); \
result = n; \
} \
else \
{ \
errno=0; \
while ( (result = (int) fread(buf, 1, (yy_size_t) max_size, yyin)) == 0 && ferror(yyin)) \
{ \
if( errno != EINTR) \
{ \
YY_FATAL_ERROR( "input in flex scanner failed" ); \
break; \
} \
errno=0; \
clearerr(yyin); \
} \
}\
\

#endif
#ifndef yyterminate
#define yyterminate() return YY_NULL
#endif
#ifndef YY_START_STACK_INCR
#define YY_START_STACK_INCR 25
#endif
#ifndef YY_FATAL_ERROR
#define YY_FATAL_ERROR(msg) yy_fatal_error( msg , yyscanner)
#endif
#ifndef YY_DECL
#define YY_DECL_IS_OURS 1
extern int yylex \
(YYSTYPE * yylval_param , yyscan_t yyscanner);
#define YY_DECL int yylex \
(YYSTYPE * yylval_param , yyscan_t yyscanner)
#endif
#ifndef YY_USER_ACTION
#define YY_USER_ACTION
#endif
#ifndef YY_BREAK
#define YY_BREAK break;
#endif
#define YY_RULE_SETUP \
YY_USER_ACTION
YY_DECL
{
yy_state_type yy_current_state;
char *yy_cp, *yy_bp;
int yy_act;
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
yylval = yylval_param;
if ( !yyg->yy_init )
{
yyg->yy_init = 1;
#ifdef YY_USER_INIT
YY_USER_INIT;
#endif
if ( ! yyg->yy_start )
yyg->yy_start = 1;
if ( ! yyin )
yyin = stdin;
if ( ! yyout )
yyout = stdout;
if ( ! YY_CURRENT_BUFFER ) {
yyensure_buffer_stack (yyscanner);
YY_CURRENT_BUFFER_LVALUE =
yy_create_buffer( yyin, YY_BUF_SIZE , yyscanner);
}
yy_load_buffer_state( yyscanner );
}
{
#line 35 "lib/route/cls/ematch_grammar.l"


#line 1207 "lib/route/cls/ematch_grammar.c"
while ( 1 )
{
yy_cp = yyg->yy_c_buf_p;
*yy_cp = yyg->yy_hold_char;
yy_bp = yy_cp;
yy_current_state = yyg->yy_start;
yy_match:
do
{
YY_CHAR yy_c = yy_ec[YY_SC_TO_UI(*yy_cp)] ;
if ( yy_accept[yy_current_state] )
{
yyg->yy_last_accepting_state = yy_current_state;
yyg->yy_last_accepting_cpos = yy_cp;
}
while ( yy_chk[yy_base[yy_current_state] + yy_c] != yy_current_state )
{
yy_current_state = (int) yy_def[yy_current_state];
if ( yy_current_state >= 393 )
yy_c = yy_meta[yy_c];
}
yy_current_state = yy_nxt[yy_base[yy_current_state] + yy_c];
++yy_cp;
}
while ( yy_base[yy_current_state] != 538 );
yy_find_action:
yy_act = yy_accept[yy_current_state];
if ( yy_act == 0 )
{
yy_cp = yyg->yy_last_accepting_cpos;
yy_current_state = yyg->yy_last_accepting_state;
yy_act = yy_accept[yy_current_state];
}
YY_DO_BEFORE_ACTION;
do_action:
switch ( yy_act )
{
case 0:
*yy_cp = yyg->yy_hold_char;
yy_cp = yyg->yy_last_accepting_cpos;
yy_current_state = yyg->yy_last_accepting_state;
goto yy_find_action;
case 1:
YY_RULE_SETUP
#line 37 "lib/route/cls/ematch_grammar.l"

YY_BREAK
case 2:
YY_RULE_SETUP
#line 39 "lib/route/cls/ematch_grammar.l"
{
NL_DBG(4, "Beginning of quote\n");
yylval->q.len = 32;
if (!(yylval->q.data = calloc(1, yylval->q.len)))
return ERROR;

yylval->q.index = 0;
BEGIN(QUOTE);
}
YY_BREAK
case 3:
YY_RULE_SETUP
#line 49 "lib/route/cls/ematch_grammar.l"
{
memcpy(yylval->q.data + yylval->q.index, yytext,
strlen(yytext));
yylval->q.index += strlen(yytext);
}
YY_BREAK
case 4:
YY_RULE_SETUP
#line 55 "lib/route/cls/ematch_grammar.l"
{
BEGIN(0);
return QUOTED;
}
YY_BREAK
case 5:
#line 62 "lib/route/cls/ematch_grammar.l"
case 6:
YY_RULE_SETUP
#line 62 "lib/route/cls/ematch_grammar.l"
{
yylval->i = strtoul(yytext, NULL, 0);
return NUMBER;
}
YY_BREAK
case 7:
#line 68 "lib/route/cls/ematch_grammar.l"
case 8:
YY_RULE_SETUP
#line 68 "lib/route/cls/ematch_grammar.l"
return KW_EQ;
YY_BREAK
case 9:
#line 70 "lib/route/cls/ematch_grammar.l"
case 10:
YY_RULE_SETUP
#line 70 "lib/route/cls/ematch_grammar.l"
return KW_GT;
YY_BREAK
case 11:
#line 72 "lib/route/cls/ematch_grammar.l"
case 12:
YY_RULE_SETUP
#line 72 "lib/route/cls/ematch_grammar.l"
return KW_LT;
YY_BREAK
case 13:
#line 75 "lib/route/cls/ematch_grammar.l"
case 14:
YY_RULE_SETUP
#line 75 "lib/route/cls/ematch_grammar.l"
{ yylval->i = TCF_EM_REL_AND; return LOGIC; }
YY_BREAK
case 15:
#line 77 "lib/route/cls/ematch_grammar.l"
case 16:
YY_RULE_SETUP
#line 77 "lib/route/cls/ematch_grammar.l"
{ yylval->i = TCF_EM_REL_OR; return LOGIC; }
YY_BREAK
case 17:
#line 79 "lib/route/cls/ematch_grammar.l"
case 18:
YY_RULE_SETUP
#line 79 "lib/route/cls/ematch_grammar.l"
return NOT;
YY_BREAK
case 19:
YY_RULE_SETUP
#line 81 "lib/route/cls/ematch_grammar.l"
{ yylval->i = TCF_EM_CMP; return EMATCH_CMP; }
YY_BREAK
case 20:
YY_RULE_SETUP
#line 82 "lib/route/cls/ematch_grammar.l"
{ yylval->i = TCF_EM_NBYTE; return EMATCH_NBYTE; }
YY_BREAK
case 21:
YY_RULE_SETUP
#line 83 "lib/route/cls/ematch_grammar.l"
{ yylval->i = TCF_EM_TEXT; return EMATCH_TEXT; }
YY_BREAK
case 22:
YY_RULE_SETUP
#line 84 "lib/route/cls/ematch_grammar.l"
{ yylval->i = TCF_EM_META; return EMATCH_META; }
YY_BREAK
case 23:
YY_RULE_SETUP
#line 86 "lib/route/cls/ematch_grammar.l"
return KW_OPEN;
YY_BREAK
case 24:
YY_RULE_SETUP
#line 87 "lib/route/cls/ematch_grammar.l"
return KW_CLOSE;
YY_BREAK
case 25:
#line 89 "lib/route/cls/ematch_grammar.l"
case 26:
YY_RULE_SETUP
#line 89 "lib/route/cls/ematch_grammar.l"
return KW_MASK;
YY_BREAK
case 27:
#line 91 "lib/route/cls/ematch_grammar.l"
case 28:
YY_RULE_SETUP
#line 91 "lib/route/cls/ematch_grammar.l"
return KW_SHIFT;
YY_BREAK
case 29:
YY_RULE_SETUP
#line 92 "lib/route/cls/ematch_grammar.l"
return KW_AT;
YY_BREAK
case 30:
YY_RULE_SETUP
#line 93 "lib/route/cls/ematch_grammar.l"
return KW_PLUS;
YY_BREAK
case 31:
YY_RULE_SETUP
#line 94 "lib/route/cls/ematch_grammar.l"
return KW_FROM;
YY_BREAK
case 32:
YY_RULE_SETUP
#line 95 "lib/route/cls/ematch_grammar.l"
return KW_TO;
YY_BREAK
case 33:
YY_RULE_SETUP
#line 97 "lib/route/cls/ematch_grammar.l"
{ yylval->i = TCF_EM_ALIGN_U8; return ALIGN; }
YY_BREAK
case 34:
YY_RULE_SETUP
#line 98 "lib/route/cls/ematch_grammar.l"
{ yylval->i = TCF_EM_ALIGN_U16; return ALIGN; }
YY_BREAK
case 35:
YY_RULE_SETUP
#line 99 "lib/route/cls/ematch_grammar.l"
{ yylval->i = TCF_EM_ALIGN_U32; return ALIGN; }
YY_BREAK
case 36:
#line 102 "lib/route/cls/ematch_grammar.l"
case 37:
YY_RULE_SETUP
#line 102 "lib/route/cls/ematch_grammar.l"
{ yylval->i = TCF_LAYER_LINK; return LAYER; }
YY_BREAK
case 38:
#line 104 "lib/route/cls/ematch_grammar.l"
case 39:
#line 105 "lib/route/cls/ematch_grammar.l"
case 40:
YY_RULE_SETUP
#line 105 "lib/route/cls/ematch_grammar.l"
{ yylval->i = TCF_LAYER_NETWORK; return LAYER; }
YY_BREAK
case 41:
#line 107 "lib/route/cls/ematch_grammar.l"
case 42:
YY_RULE_SETUP
#line 107 "lib/route/cls/ematch_grammar.l"
{ yylval->i = TCF_LAYER_TRANSPORT; return LAYER; }
YY_BREAK
case 43:
YY_RULE_SETUP
#line 109 "lib/route/cls/ematch_grammar.l"
return META_RANDOM;
YY_BREAK
case 44:
YY_RULE_SETUP
#line 110 "lib/route/cls/ematch_grammar.l"
return META_LOADAVG_0;
YY_BREAK
case 45:
YY_RULE_SETUP
#line 111 "lib/route/cls/ematch_grammar.l"
return META_LOADAVG_1;
YY_BREAK
case 46:
YY_RULE_SETUP
#line 112 "lib/route/cls/ematch_grammar.l"
return META_LOADAVG_2;
YY_BREAK
case 47:
YY_RULE_SETUP
#line 113 "lib/route/cls/ematch_grammar.l"
return META_DEV;
YY_BREAK
case 48:
YY_RULE_SETUP
#line 114 "lib/route/cls/ematch_grammar.l"
return META_PRIO;
YY_BREAK
case 49:
YY_RULE_SETUP
#line 115 "lib/route/cls/ematch_grammar.l"
return META_PROTO;
YY_BREAK
case 50:
YY_RULE_SETUP
#line 116 "lib/route/cls/ematch_grammar.l"
return META_PKTTYPE;
YY_BREAK
case 51:
YY_RULE_SETUP
#line 117 "lib/route/cls/ematch_grammar.l"
return META_PKTLEN;
YY_BREAK
case 52:
YY_RULE_SETUP
#line 118 "lib/route/cls/ematch_grammar.l"
return META_DATALEN;
YY_BREAK
case 53:
YY_RULE_SETUP
#line 119 "lib/route/cls/ematch_grammar.l"
return META_MACLEN;
YY_BREAK
case 54:
YY_RULE_SETUP
#line 120 "lib/route/cls/ematch_grammar.l"
return META_MARK;
YY_BREAK
case 55:
YY_RULE_SETUP
#line 121 "lib/route/cls/ematch_grammar.l"
return META_TCINDEX;
YY_BREAK
case 56:
YY_RULE_SETUP
#line 122 "lib/route/cls/ematch_grammar.l"
return META_RTCLASSID;
YY_BREAK
case 57:
YY_RULE_SETUP
#line 123 "lib/route/cls/ematch_grammar.l"
return META_RTIIF;
YY_BREAK
case 58:
YY_RULE_SETUP
#line 124 "lib/route/cls/ematch_grammar.l"
return META_SK_FAMILY;
YY_BREAK
case 59:
YY_RULE_SETUP
#line 125 "lib/route/cls/ematch_grammar.l"
return META_SK_STATE;
YY_BREAK
case 60:
YY_RULE_SETUP
#line 126 "lib/route/cls/ematch_grammar.l"
return META_SK_REUSE;
YY_BREAK
case 61:
YY_RULE_SETUP
#line 127 "lib/route/cls/ematch_grammar.l"
return META_SK_REFCNT;
YY_BREAK
case 62:
YY_RULE_SETUP
#line 128 "lib/route/cls/ematch_grammar.l"
return META_SK_RCVBUF;
YY_BREAK
case 63:
YY_RULE_SETUP
#line 129 "lib/route/cls/ematch_grammar.l"
return META_SK_SNDBUF;
YY_BREAK
case 64:
YY_RULE_SETUP
#line 130 "lib/route/cls/ematch_grammar.l"
return META_SK_SHUTDOWN;
YY_BREAK
case 65:
YY_RULE_SETUP
#line 131 "lib/route/cls/ematch_grammar.l"
return META_SK_PROTO;
YY_BREAK
case 66:
YY_RULE_SETUP
#line 132 "lib/route/cls/ematch_grammar.l"
return META_SK_TYPE;
YY_BREAK
case 67:
YY_RULE_SETUP
#line 133 "lib/route/cls/ematch_grammar.l"
return META_SK_RMEM_ALLOC;
YY_BREAK
case 68:
YY_RULE_SETUP
#line 134 "lib/route/cls/ematch_grammar.l"
return META_SK_WMEM_ALLOC;
YY_BREAK
case 69:
YY_RULE_SETUP
#line 135 "lib/route/cls/ematch_grammar.l"
return META_SK_WMEM_QUEUED;
YY_BREAK
case 70:
YY_RULE_SETUP
#line 136 "lib/route/cls/ematch_grammar.l"
return META_SK_RCV_QLEN;
YY_BREAK
case 71:
YY_RULE_SETUP
#line 137 "lib/route/cls/ematch_grammar.l"
return META_SK_SND_QLEN;
YY_BREAK
case 72:
YY_RULE_SETUP
#line 138 "lib/route/cls/ematch_grammar.l"
return META_SK_ERR_QLEN;
YY_BREAK
case 73:
YY_RULE_SETUP
#line 139 "lib/route/cls/ematch_grammar.l"
return META_SK_FORWARD_ALLOCS;
YY_BREAK
case 74:
YY_RULE_SETUP
#line 140 "lib/route/cls/ematch_grammar.l"
return META_SK_ALLOCS;
YY_BREAK
case 75:
YY_RULE_SETUP
#line 141 "lib/route/cls/ematch_grammar.l"
return META_SK_ROUTE_CAPS;
YY_BREAK
case 76:
YY_RULE_SETUP
#line 142 "lib/route/cls/ematch_grammar.l"
return META_SK_HASH;
YY_BREAK
case 77:
YY_RULE_SETUP
#line 143 "lib/route/cls/ematch_grammar.l"
return META_SK_LINGERTIME;
YY_BREAK
case 78:
YY_RULE_SETUP
#line 144 "lib/route/cls/ematch_grammar.l"
return META_SK_ACK_BACKLOG;
YY_BREAK
case 79:
YY_RULE_SETUP
#line 145 "lib/route/cls/ematch_grammar.l"
return META_SK_MAX_ACK_BACKLOG;
YY_BREAK
case 80:
YY_RULE_SETUP
#line 146 "lib/route/cls/ematch_grammar.l"
return META_SK_PRIO;
YY_BREAK
case 81:
YY_RULE_SETUP
#line 147 "lib/route/cls/ematch_grammar.l"
return META_SK_RCVLOWAT;
YY_BREAK
case 82:
YY_RULE_SETUP
#line 148 "lib/route/cls/ematch_grammar.l"
return META_SK_RCVTIMEO;
YY_BREAK
case 83:
YY_RULE_SETUP
#line 149 "lib/route/cls/ematch_grammar.l"
return META_SK_SNDTIMEO;
YY_BREAK
case 84:
YY_RULE_SETUP
#line 150 "lib/route/cls/ematch_grammar.l"
return META_SK_SENDMSG_OFF;
YY_BREAK
case 85:
YY_RULE_SETUP
#line 151 "lib/route/cls/ematch_grammar.l"
return META_SK_WRITE_PENDING;
YY_BREAK
case 86:
YY_RULE_SETUP
#line 152 "lib/route/cls/ematch_grammar.l"
return META_VLAN;
YY_BREAK
case 87:
YY_RULE_SETUP
#line 153 "lib/route/cls/ematch_grammar.l"
return META_RXHASH;
YY_BREAK
case 88:
YY_RULE_SETUP
#line 155 "lib/route/cls/ematch_grammar.l"
return META_DEVNAME;
YY_BREAK
case 89:
YY_RULE_SETUP
#line 156 "lib/route/cls/ematch_grammar.l"
return META_SK_BOUND_IF;
YY_BREAK
case 90:
YY_RULE_SETUP
#line 159 "lib/route/cls/ematch_grammar.l"
{
yylval->s = strdup(yytext);
if (yylval->s == NULL)
return ERROR;
NL_DBG(4, "lex STR=%s\n", yylval->s);
return STR;
}
YY_BREAK
case 91:
YY_RULE_SETUP
#line 166 "lib/route/cls/ematch_grammar.l"
ECHO;
YY_BREAK
#line 1705 "lib/route/cls/ematch_grammar.c"
case YY_STATE_EOF(INITIAL):
case YY_STATE_EOF(QUOTE):
yyterminate();
case YY_END_OF_BUFFER:
{
int yy_amount_of_matched_text = (int) (yy_cp - yyg->yytext_ptr) - 1;
*yy_cp = yyg->yy_hold_char;
YY_RESTORE_YY_MORE_OFFSET
if ( YY_CURRENT_BUFFER_LVALUE->yy_buffer_status == YY_BUFFER_NEW )
{
yyg->yy_n_chars = YY_CURRENT_BUFFER_LVALUE->yy_n_chars;
YY_CURRENT_BUFFER_LVALUE->yy_input_file = yyin;
YY_CURRENT_BUFFER_LVALUE->yy_buffer_status = YY_BUFFER_NORMAL;
}
if ( yyg->yy_c_buf_p <= &YY_CURRENT_BUFFER_LVALUE->yy_ch_buf[yyg->yy_n_chars] )
{
yy_state_type yy_next_state;
yyg->yy_c_buf_p = yyg->yytext_ptr + yy_amount_of_matched_text;
yy_current_state = yy_get_previous_state( yyscanner );
yy_next_state = yy_try_NUL_trans( yy_current_state , yyscanner);
yy_bp = yyg->yytext_ptr + YY_MORE_ADJ;
if ( yy_next_state )
{
yy_cp = ++yyg->yy_c_buf_p;
yy_current_state = yy_next_state;
goto yy_match;
}
else
{
yy_cp = yyg->yy_c_buf_p;
goto yy_find_action;
}
}
else switch ( yy_get_next_buffer( yyscanner ) )
{
case EOB_ACT_END_OF_FILE:
{
yyg->yy_did_buffer_switch_on_eof = 0;
if ( yywrap( yyscanner ) )
{
yyg->yy_c_buf_p = yyg->yytext_ptr + YY_MORE_ADJ;
yy_act = YY_STATE_EOF(YY_START);
goto do_action;
}
else
{
if ( ! yyg->yy_did_buffer_switch_on_eof )
YY_NEW_FILE;
}
break;
}
case EOB_ACT_CONTINUE_SCAN:
yyg->yy_c_buf_p =
yyg->yytext_ptr + yy_amount_of_matched_text;
yy_current_state = yy_get_previous_state( yyscanner );
yy_cp = yyg->yy_c_buf_p;
yy_bp = yyg->yytext_ptr + YY_MORE_ADJ;
goto yy_match;
case EOB_ACT_LAST_MATCH:
yyg->yy_c_buf_p =
&YY_CURRENT_BUFFER_LVALUE->yy_ch_buf[yyg->yy_n_chars];
yy_current_state = yy_get_previous_state( yyscanner );
yy_cp = yyg->yy_c_buf_p;
yy_bp = yyg->yytext_ptr + YY_MORE_ADJ;
goto yy_find_action;
}
break;
}
default:
YY_FATAL_ERROR(
"fatal flex scanner internal error--no action found" );
}
}
}
}
static int yy_get_next_buffer (yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
char *dest = YY_CURRENT_BUFFER_LVALUE->yy_ch_buf;
char *source = yyg->yytext_ptr;
int number_to_move, i;
int ret_val;
if ( yyg->yy_c_buf_p > &YY_CURRENT_BUFFER_LVALUE->yy_ch_buf[yyg->yy_n_chars + 1] )
YY_FATAL_ERROR(
"fatal flex scanner internal error--end of buffer missed" );
if ( YY_CURRENT_BUFFER_LVALUE->yy_fill_buffer == 0 )
{
if ( yyg->yy_c_buf_p - yyg->yytext_ptr - YY_MORE_ADJ == 1 )
{
return EOB_ACT_END_OF_FILE;
}
else
{
return EOB_ACT_LAST_MATCH;
}
}
number_to_move = (int) (yyg->yy_c_buf_p - yyg->yytext_ptr - 1);
for ( i = 0; i < number_to_move; ++i )
*(dest++) = *(source++);
if ( YY_CURRENT_BUFFER_LVALUE->yy_buffer_status == YY_BUFFER_EOF_PENDING )
YY_CURRENT_BUFFER_LVALUE->yy_n_chars = yyg->yy_n_chars = 0;
else
{
int num_to_read =
YY_CURRENT_BUFFER_LVALUE->yy_buf_size - number_to_move - 1;
while ( num_to_read <= 0 )
{
YY_BUFFER_STATE b = YY_CURRENT_BUFFER_LVALUE;
int yy_c_buf_p_offset =
(int) (yyg->yy_c_buf_p - b->yy_ch_buf);
if ( b->yy_is_our_buffer )
{
int new_size = b->yy_buf_size * 2;
if ( new_size <= 0 )
b->yy_buf_size += b->yy_buf_size / 8;
else
b->yy_buf_size *= 2;
b->yy_ch_buf = (char *)
yyrealloc( (void *) b->yy_ch_buf,
(yy_size_t) (b->yy_buf_size + 2) , yyscanner );
}
else
b->yy_ch_buf = NULL;
if ( ! b->yy_ch_buf )
YY_FATAL_ERROR(
"fatal error - scanner input buffer overflow" );
yyg->yy_c_buf_p = &b->yy_ch_buf[yy_c_buf_p_offset];
num_to_read = YY_CURRENT_BUFFER_LVALUE->yy_buf_size -
number_to_move - 1;
}
if ( num_to_read > YY_READ_BUF_SIZE )
num_to_read = YY_READ_BUF_SIZE;
YY_INPUT( (&YY_CURRENT_BUFFER_LVALUE->yy_ch_buf[number_to_move]),
yyg->yy_n_chars, num_to_read );
YY_CURRENT_BUFFER_LVALUE->yy_n_chars = yyg->yy_n_chars;
}
if ( yyg->yy_n_chars == 0 )
{
if ( number_to_move == YY_MORE_ADJ )
{
ret_val = EOB_ACT_END_OF_FILE;
yyrestart( yyin , yyscanner);
}
else
{
ret_val = EOB_ACT_LAST_MATCH;
YY_CURRENT_BUFFER_LVALUE->yy_buffer_status =
YY_BUFFER_EOF_PENDING;
}
}
else
ret_val = EOB_ACT_CONTINUE_SCAN;
if ((yyg->yy_n_chars + number_to_move) > YY_CURRENT_BUFFER_LVALUE->yy_buf_size) {
int new_size = yyg->yy_n_chars + number_to_move + (yyg->yy_n_chars >> 1);
YY_CURRENT_BUFFER_LVALUE->yy_ch_buf = (char *) yyrealloc(
(void *) YY_CURRENT_BUFFER_LVALUE->yy_ch_buf, (yy_size_t) new_size , yyscanner );
if ( ! YY_CURRENT_BUFFER_LVALUE->yy_ch_buf )
YY_FATAL_ERROR( "out of dynamic memory in yy_get_next_buffer()" );
YY_CURRENT_BUFFER_LVALUE->yy_buf_size = (int) (new_size - 2);
}
yyg->yy_n_chars += number_to_move;
YY_CURRENT_BUFFER_LVALUE->yy_ch_buf[yyg->yy_n_chars] = YY_END_OF_BUFFER_CHAR;
YY_CURRENT_BUFFER_LVALUE->yy_ch_buf[yyg->yy_n_chars + 1] = YY_END_OF_BUFFER_CHAR;
yyg->yytext_ptr = &YY_CURRENT_BUFFER_LVALUE->yy_ch_buf[0];
return ret_val;
}
static yy_state_type yy_get_previous_state (yyscan_t yyscanner)
{
yy_state_type yy_current_state;
char *yy_cp;
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
yy_current_state = yyg->yy_start;
for ( yy_cp = yyg->yytext_ptr + YY_MORE_ADJ; yy_cp < yyg->yy_c_buf_p; ++yy_cp )
{
YY_CHAR yy_c = (*yy_cp ? yy_ec[YY_SC_TO_UI(*yy_cp)] : 1);
if ( yy_accept[yy_current_state] )
{
yyg->yy_last_accepting_state = yy_current_state;
yyg->yy_last_accepting_cpos = yy_cp;
}
while ( yy_chk[yy_base[yy_current_state] + yy_c] != yy_current_state )
{
yy_current_state = (int) yy_def[yy_current_state];
if ( yy_current_state >= 393 )
yy_c = yy_meta[yy_c];
}
yy_current_state = yy_nxt[yy_base[yy_current_state] + yy_c];
}
return yy_current_state;
}
static yy_state_type yy_try_NUL_trans (yy_state_type yy_current_state , yyscan_t yyscanner)
{
int yy_is_jam;
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
char *yy_cp = yyg->yy_c_buf_p;
YY_CHAR yy_c = 1;
if ( yy_accept[yy_current_state] )
{
yyg->yy_last_accepting_state = yy_current_state;
yyg->yy_last_accepting_cpos = yy_cp;
}
while ( yy_chk[yy_base[yy_current_state] + yy_c] != yy_current_state )
{
yy_current_state = (int) yy_def[yy_current_state];
if ( yy_current_state >= 393 )
yy_c = yy_meta[yy_c];
}
yy_current_state = yy_nxt[yy_base[yy_current_state] + yy_c];
yy_is_jam = (yy_current_state == 392);
(void)yyg;
return yy_is_jam ? 0 : yy_current_state;
}
#ifndef YY_NO_UNPUT
#endif
#ifndef YY_NO_INPUT
#ifdef __cplusplus
static int yyinput (yyscan_t yyscanner)
#else
static int input (yyscan_t yyscanner)
#endif
{
int c;
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
*yyg->yy_c_buf_p = yyg->yy_hold_char;
if ( *yyg->yy_c_buf_p == YY_END_OF_BUFFER_CHAR )
{
if ( yyg->yy_c_buf_p < &YY_CURRENT_BUFFER_LVALUE->yy_ch_buf[yyg->yy_n_chars] )
*yyg->yy_c_buf_p = '\0';
else
{
int offset = (int) (yyg->yy_c_buf_p - yyg->yytext_ptr);
++yyg->yy_c_buf_p;
switch ( yy_get_next_buffer( yyscanner ) )
{
case EOB_ACT_LAST_MATCH:
yyrestart( yyin , yyscanner);
case EOB_ACT_END_OF_FILE:
{
if ( yywrap( yyscanner ) )
return 0;
if ( ! yyg->yy_did_buffer_switch_on_eof )
YY_NEW_FILE;
#ifdef __cplusplus
return yyinput(yyscanner);
#else
return input(yyscanner);
#endif
}
case EOB_ACT_CONTINUE_SCAN:
yyg->yy_c_buf_p = yyg->yytext_ptr + offset;
break;
}
}
}
c = *(unsigned char *) yyg->yy_c_buf_p;
*yyg->yy_c_buf_p = '\0';
yyg->yy_hold_char = *++yyg->yy_c_buf_p;
return c;
}
#endif
void yyrestart (FILE * input_file , yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
if ( ! YY_CURRENT_BUFFER ){
yyensure_buffer_stack (yyscanner);
YY_CURRENT_BUFFER_LVALUE =
yy_create_buffer( yyin, YY_BUF_SIZE , yyscanner);
}
yy_init_buffer( YY_CURRENT_BUFFER, input_file , yyscanner);
yy_load_buffer_state( yyscanner );
}
void yy_switch_to_buffer (YY_BUFFER_STATE new_buffer , yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
yyensure_buffer_stack (yyscanner);
if ( YY_CURRENT_BUFFER == new_buffer )
return;
if ( YY_CURRENT_BUFFER )
{
*yyg->yy_c_buf_p = yyg->yy_hold_char;
YY_CURRENT_BUFFER_LVALUE->yy_buf_pos = yyg->yy_c_buf_p;
YY_CURRENT_BUFFER_LVALUE->yy_n_chars = yyg->yy_n_chars;
}
YY_CURRENT_BUFFER_LVALUE = new_buffer;
yy_load_buffer_state( yyscanner );
yyg->yy_did_buffer_switch_on_eof = 1;
}
static void yy_load_buffer_state (yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
yyg->yy_n_chars = YY_CURRENT_BUFFER_LVALUE->yy_n_chars;
yyg->yytext_ptr = yyg->yy_c_buf_p = YY_CURRENT_BUFFER_LVALUE->yy_buf_pos;
yyin = YY_CURRENT_BUFFER_LVALUE->yy_input_file;
yyg->yy_hold_char = *yyg->yy_c_buf_p;
}
YY_BUFFER_STATE yy_create_buffer (FILE * file, int size , yyscan_t yyscanner)
{
YY_BUFFER_STATE b;
b = (YY_BUFFER_STATE) yyalloc( sizeof( struct yy_buffer_state ) , yyscanner );
if ( ! b )
YY_FATAL_ERROR( "out of dynamic memory in yy_create_buffer()" );
b->yy_buf_size = size;
b->yy_ch_buf = (char *) yyalloc( (yy_size_t) (b->yy_buf_size + 2) , yyscanner );
if ( ! b->yy_ch_buf )
YY_FATAL_ERROR( "out of dynamic memory in yy_create_buffer()" );
b->yy_is_our_buffer = 1;
yy_init_buffer( b, file , yyscanner);
return b;
}
void yy_delete_buffer (YY_BUFFER_STATE b , yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
if ( ! b )
return;
if ( b == YY_CURRENT_BUFFER )
YY_CURRENT_BUFFER_LVALUE = (YY_BUFFER_STATE) 0;
if ( b->yy_is_our_buffer )
yyfree( (void *) b->yy_ch_buf , yyscanner );
yyfree( (void *) b , yyscanner );
}
static void yy_init_buffer (YY_BUFFER_STATE b, FILE * file , yyscan_t yyscanner)
{
int oerrno = errno;
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
yy_flush_buffer( b , yyscanner);
b->yy_input_file = file;
b->yy_fill_buffer = 1;
if (b != YY_CURRENT_BUFFER){
b->yy_bs_lineno = 1;
b->yy_bs_column = 0;
}
b->yy_is_interactive = file ? (isatty( fileno(file) ) > 0) : 0;
errno = oerrno;
}
void yy_flush_buffer (YY_BUFFER_STATE b , yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
if ( ! b )
return;
b->yy_n_chars = 0;
b->yy_ch_buf[0] = YY_END_OF_BUFFER_CHAR;
b->yy_ch_buf[1] = YY_END_OF_BUFFER_CHAR;
b->yy_buf_pos = &b->yy_ch_buf[0];
b->yy_at_bol = 1;
b->yy_buffer_status = YY_BUFFER_NEW;
if ( b == YY_CURRENT_BUFFER )
yy_load_buffer_state( yyscanner );
}
void yypush_buffer_state (YY_BUFFER_STATE new_buffer , yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
if (new_buffer == NULL)
return;
yyensure_buffer_stack(yyscanner);
if ( YY_CURRENT_BUFFER )
{
*yyg->yy_c_buf_p = yyg->yy_hold_char;
YY_CURRENT_BUFFER_LVALUE->yy_buf_pos = yyg->yy_c_buf_p;
YY_CURRENT_BUFFER_LVALUE->yy_n_chars = yyg->yy_n_chars;
}
if (YY_CURRENT_BUFFER)
yyg->yy_buffer_stack_top++;
YY_CURRENT_BUFFER_LVALUE = new_buffer;
yy_load_buffer_state( yyscanner );
yyg->yy_did_buffer_switch_on_eof = 1;
}
void yypop_buffer_state (yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
if (!YY_CURRENT_BUFFER)
return;
yy_delete_buffer(YY_CURRENT_BUFFER , yyscanner);
YY_CURRENT_BUFFER_LVALUE = NULL;
if (yyg->yy_buffer_stack_top > 0)
--yyg->yy_buffer_stack_top;
if (YY_CURRENT_BUFFER) {
yy_load_buffer_state( yyscanner );
yyg->yy_did_buffer_switch_on_eof = 1;
}
}
static void yyensure_buffer_stack (yyscan_t yyscanner)
{
yy_size_t num_to_alloc;
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
if (!yyg->yy_buffer_stack) {
num_to_alloc = 1;
yyg->yy_buffer_stack = (struct yy_buffer_state**)yyalloc
(num_to_alloc * sizeof(struct yy_buffer_state*)
, yyscanner);
if ( ! yyg->yy_buffer_stack )
YY_FATAL_ERROR( "out of dynamic memory in yyensure_buffer_stack()" );
memset(yyg->yy_buffer_stack, 0, num_to_alloc * sizeof(struct yy_buffer_state*));
yyg->yy_buffer_stack_max = num_to_alloc;
yyg->yy_buffer_stack_top = 0;
return;
}
if (yyg->yy_buffer_stack_top >= (yyg->yy_buffer_stack_max) - 1){
yy_size_t grow_size = 8 ;
num_to_alloc = yyg->yy_buffer_stack_max + grow_size;
yyg->yy_buffer_stack = (struct yy_buffer_state**)yyrealloc
(yyg->yy_buffer_stack,
num_to_alloc * sizeof(struct yy_buffer_state*)
, yyscanner);
if ( ! yyg->yy_buffer_stack )
YY_FATAL_ERROR( "out of dynamic memory in yyensure_buffer_stack()" );
memset(yyg->yy_buffer_stack + yyg->yy_buffer_stack_max, 0, grow_size * sizeof(struct yy_buffer_state*));
yyg->yy_buffer_stack_max = num_to_alloc;
}
}
YY_BUFFER_STATE yy_scan_buffer (char * base, yy_size_t size , yyscan_t yyscanner)
{
YY_BUFFER_STATE b;
if ( size < 2 ||
base[size-2] != YY_END_OF_BUFFER_CHAR ||
base[size-1] != YY_END_OF_BUFFER_CHAR )
return NULL;
b = (YY_BUFFER_STATE) yyalloc( sizeof( struct yy_buffer_state ) , yyscanner );
if ( ! b )
YY_FATAL_ERROR( "out of dynamic memory in yy_scan_buffer()" );
b->yy_buf_size = (int) (size - 2);
b->yy_buf_pos = b->yy_ch_buf = base;
b->yy_is_our_buffer = 0;
b->yy_input_file = NULL;
b->yy_n_chars = b->yy_buf_size;
b->yy_is_interactive = 0;
b->yy_at_bol = 1;
b->yy_fill_buffer = 0;
b->yy_buffer_status = YY_BUFFER_NEW;
yy_switch_to_buffer( b , yyscanner );
return b;
}
YY_BUFFER_STATE yy_scan_string (const char * yystr , yyscan_t yyscanner)
{
return yy_scan_bytes( yystr, (int) strlen(yystr) , yyscanner);
}
YY_BUFFER_STATE yy_scan_bytes (const char * yybytes, int _yybytes_len , yyscan_t yyscanner)
{
YY_BUFFER_STATE b;
char *buf;
yy_size_t n;
int i;
n = (yy_size_t) (_yybytes_len + 2);
buf = (char *) yyalloc( n , yyscanner );
if ( ! buf )
YY_FATAL_ERROR( "out of dynamic memory in yy_scan_bytes()" );
for ( i = 0; i < _yybytes_len; ++i )
buf[i] = yybytes[i];
buf[_yybytes_len] = buf[_yybytes_len+1] = YY_END_OF_BUFFER_CHAR;
b = yy_scan_buffer( buf, n , yyscanner);
if ( ! b )
YY_FATAL_ERROR( "bad buffer in yy_scan_bytes()" );
b->yy_is_our_buffer = 1;
return b;
}
#ifndef YY_EXIT_FAILURE
#define YY_EXIT_FAILURE 2
#endif
static void yynoreturn yy_fatal_error (const char* msg , yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
(void)yyg;
fprintf( stderr, "%s\n", msg );
exit( YY_EXIT_FAILURE );
}
#undef yyless
#define yyless(n) \
do \
{ \
\
int yyless_macro_arg = (n); \
YY_LESS_LINENO(yyless_macro_arg);\
yytext[yyleng] = yyg->yy_hold_char; \
yyg->yy_c_buf_p = yytext + yyless_macro_arg; \
yyg->yy_hold_char = *yyg->yy_c_buf_p; \
*yyg->yy_c_buf_p = '\0'; \
yyleng = yyless_macro_arg; \
} \
while ( 0 )
YY_EXTRA_TYPE yyget_extra (yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
return yyextra;
}
int yyget_lineno (yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
if (! YY_CURRENT_BUFFER)
return 0;
return yylineno;
}
int yyget_column (yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
if (! YY_CURRENT_BUFFER)
return 0;
return yycolumn;
}
FILE *yyget_in (yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
return yyin;
}
FILE *yyget_out (yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
return yyout;
}
int yyget_leng (yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
return yyleng;
}
char *yyget_text (yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
return yytext;
}
void yyset_extra (YY_EXTRA_TYPE user_defined , yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
yyextra = user_defined ;
}
void yyset_lineno (int _line_number , yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
if (! YY_CURRENT_BUFFER )
YY_FATAL_ERROR( "yyset_lineno called with no buffer" );
yylineno = _line_number;
}
void yyset_column (int _column_no , yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
if (! YY_CURRENT_BUFFER )
YY_FATAL_ERROR( "yyset_column called with no buffer" );
yycolumn = _column_no;
}
void yyset_in (FILE * _in_str , yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
yyin = _in_str ;
}
void yyset_out (FILE * _out_str , yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
yyout = _out_str ;
}
int yyget_debug (yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
return yy_flex_debug;
}
void yyset_debug (int _bdebug , yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
yy_flex_debug = _bdebug ;
}
YYSTYPE * yyget_lval (yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
return yylval;
}
void yyset_lval (YYSTYPE * yylval_param , yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
yylval = yylval_param;
}
int yylex_init(yyscan_t* ptr_yy_globals)
{
if (ptr_yy_globals == NULL){
errno = EINVAL;
return 1;
}
*ptr_yy_globals = (yyscan_t) yyalloc ( sizeof( struct yyguts_t ), NULL );
if (*ptr_yy_globals == NULL){
errno = ENOMEM;
return 1;
}
memset(*ptr_yy_globals,0x00,sizeof(struct yyguts_t));
return yy_init_globals ( *ptr_yy_globals );
}
int yylex_init_extra( YY_EXTRA_TYPE yy_user_defined, yyscan_t* ptr_yy_globals )
{
struct yyguts_t dummy_yyguts;
yyset_extra (yy_user_defined, &dummy_yyguts);
if (ptr_yy_globals == NULL){
errno = EINVAL;
return 1;
}
*ptr_yy_globals = (yyscan_t) yyalloc ( sizeof( struct yyguts_t ), &dummy_yyguts );
if (*ptr_yy_globals == NULL){
errno = ENOMEM;
return 1;
}
memset(*ptr_yy_globals,0x00,sizeof(struct yyguts_t));
yyset_extra (yy_user_defined, *ptr_yy_globals);
return yy_init_globals ( *ptr_yy_globals );
}
static int yy_init_globals (yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
yyg->yy_buffer_stack = NULL;
yyg->yy_buffer_stack_top = 0;
yyg->yy_buffer_stack_max = 0;
yyg->yy_c_buf_p = NULL;
yyg->yy_init = 0;
yyg->yy_start = 0;
yyg->yy_start_stack_ptr = 0;
yyg->yy_start_stack_depth = 0;
yyg->yy_start_stack = NULL;
#ifdef YY_STDINIT
yyin = stdin;
yyout = stdout;
#else
yyin = NULL;
yyout = NULL;
#endif
return 0;
}
int yylex_destroy (yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
while(YY_CURRENT_BUFFER){
yy_delete_buffer( YY_CURRENT_BUFFER , yyscanner );
YY_CURRENT_BUFFER_LVALUE = NULL;
yypop_buffer_state(yyscanner);
}
yyfree(yyg->yy_buffer_stack , yyscanner);
yyg->yy_buffer_stack = NULL;
yyfree( yyg->yy_start_stack , yyscanner );
yyg->yy_start_stack = NULL;
yy_init_globals( yyscanner);
yyfree ( yyscanner , yyscanner );
yyscanner = NULL;
return 0;
}
#ifndef yytext_ptr
static void yy_flex_strncpy (char* s1, const char * s2, int n , yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
(void)yyg;
int i;
for ( i = 0; i < n; ++i )
s1[i] = s2[i];
}
#endif
#ifdef YY_NEED_STRLEN
static int yy_flex_strlen (const char * s , yyscan_t yyscanner)
{
int n;
for ( n = 0; s[n]; ++n )
;
return n;
}
#endif
void *yyalloc (yy_size_t size , yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
(void)yyg;
return malloc(size);
}
void *yyrealloc (void * ptr, yy_size_t size , yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
(void)yyg;
return realloc(ptr, size);
}
void yyfree (void * ptr , yyscan_t yyscanner)
{
struct yyguts_t * yyg = (struct yyguts_t*)yyscanner;
(void)yyg;
free( (char *) ptr );
}
#define YYTABLES_NAME "yytables"
#line 166 "lib/route/cls/ematch_grammar.l"
]====],
            ["mcpp_generated/parsers/route/cls/ematch_grammar.h"] =
[====[
#ifndef ematch_HEADER_H
#define ematch_HEADER_H 1
#define ematch_IN_HEADER 1
#line 6 "lib/route/cls/ematch_grammar.h"
#include "nl-default.h"
#line 9 "lib/route/cls/ematch_grammar.h"
#define YY_INT_ALIGNED short int
#define FLEX_SCANNER
#define YY_FLEX_MAJOR_VERSION 2
#define YY_FLEX_MINOR_VERSION 6
#define YY_FLEX_SUBMINOR_VERSION 4
#if YY_FLEX_SUBMINOR_VERSION > 0
#define FLEX_BETA
#endif
#ifdef yy_create_buffer
#define ematch__create_buffer_ALREADY_DEFINED
#else
#define yy_create_buffer ematch__create_buffer
#endif
#ifdef yy_delete_buffer
#define ematch__delete_buffer_ALREADY_DEFINED
#else
#define yy_delete_buffer ematch__delete_buffer
#endif
#ifdef yy_scan_buffer
#define ematch__scan_buffer_ALREADY_DEFINED
#else
#define yy_scan_buffer ematch__scan_buffer
#endif
#ifdef yy_scan_string
#define ematch__scan_string_ALREADY_DEFINED
#else
#define yy_scan_string ematch__scan_string
#endif
#ifdef yy_scan_bytes
#define ematch__scan_bytes_ALREADY_DEFINED
#else
#define yy_scan_bytes ematch__scan_bytes
#endif
#ifdef yy_init_buffer
#define ematch__init_buffer_ALREADY_DEFINED
#else
#define yy_init_buffer ematch__init_buffer
#endif
#ifdef yy_flush_buffer
#define ematch__flush_buffer_ALREADY_DEFINED
#else
#define yy_flush_buffer ematch__flush_buffer
#endif
#ifdef yy_load_buffer_state
#define ematch__load_buffer_state_ALREADY_DEFINED
#else
#define yy_load_buffer_state ematch__load_buffer_state
#endif
#ifdef yy_switch_to_buffer
#define ematch__switch_to_buffer_ALREADY_DEFINED
#else
#define yy_switch_to_buffer ematch__switch_to_buffer
#endif
#ifdef yypush_buffer_state
#define ematch_push_buffer_state_ALREADY_DEFINED
#else
#define yypush_buffer_state ematch_push_buffer_state
#endif
#ifdef yypop_buffer_state
#define ematch_pop_buffer_state_ALREADY_DEFINED
#else
#define yypop_buffer_state ematch_pop_buffer_state
#endif
#ifdef yyensure_buffer_stack
#define ematch_ensure_buffer_stack_ALREADY_DEFINED
#else
#define yyensure_buffer_stack ematch_ensure_buffer_stack
#endif
#ifdef yylex
#define ematch_lex_ALREADY_DEFINED
#else
#define yylex ematch_lex
#endif
#ifdef yyrestart
#define ematch_restart_ALREADY_DEFINED
#else
#define yyrestart ematch_restart
#endif
#ifdef yylex_init
#define ematch_lex_init_ALREADY_DEFINED
#else
#define yylex_init ematch_lex_init
#endif
#ifdef yylex_init_extra
#define ematch_lex_init_extra_ALREADY_DEFINED
#else
#define yylex_init_extra ematch_lex_init_extra
#endif
#ifdef yylex_destroy
#define ematch_lex_destroy_ALREADY_DEFINED
#else
#define yylex_destroy ematch_lex_destroy
#endif
#ifdef yyget_debug
#define ematch_get_debug_ALREADY_DEFINED
#else
#define yyget_debug ematch_get_debug
#endif
#ifdef yyset_debug
#define ematch_set_debug_ALREADY_DEFINED
#else
#define yyset_debug ematch_set_debug
#endif
#ifdef yyget_extra
#define ematch_get_extra_ALREADY_DEFINED
#else
#define yyget_extra ematch_get_extra
#endif
#ifdef yyset_extra
#define ematch_set_extra_ALREADY_DEFINED
#else
#define yyset_extra ematch_set_extra
#endif
#ifdef yyget_in
#define ematch_get_in_ALREADY_DEFINED
#else
#define yyget_in ematch_get_in
#endif
#ifdef yyset_in
#define ematch_set_in_ALREADY_DEFINED
#else
#define yyset_in ematch_set_in
#endif
#ifdef yyget_out
#define ematch_get_out_ALREADY_DEFINED
#else
#define yyget_out ematch_get_out
#endif
#ifdef yyset_out
#define ematch_set_out_ALREADY_DEFINED
#else
#define yyset_out ematch_set_out
#endif
#ifdef yyget_leng
#define ematch_get_leng_ALREADY_DEFINED
#else
#define yyget_leng ematch_get_leng
#endif
#ifdef yyget_text
#define ematch_get_text_ALREADY_DEFINED
#else
#define yyget_text ematch_get_text
#endif
#ifdef yyget_lineno
#define ematch_get_lineno_ALREADY_DEFINED
#else
#define yyget_lineno ematch_get_lineno
#endif
#ifdef yyset_lineno
#define ematch_set_lineno_ALREADY_DEFINED
#else
#define yyset_lineno ematch_set_lineno
#endif
#ifdef yyget_column
#define ematch_get_column_ALREADY_DEFINED
#else
#define yyget_column ematch_get_column
#endif
#ifdef yyset_column
#define ematch_set_column_ALREADY_DEFINED
#else
#define yyset_column ematch_set_column
#endif
#ifdef yywrap
#define ematch_wrap_ALREADY_DEFINED
#else
#define yywrap ematch_wrap
#endif
#ifdef yyget_lval
#define ematch_get_lval_ALREADY_DEFINED
#else
#define yyget_lval ematch_get_lval
#endif
#ifdef yyset_lval
#define ematch_set_lval_ALREADY_DEFINED
#else
#define yyset_lval ematch_set_lval
#endif
#ifdef yyalloc
#define ematch_alloc_ALREADY_DEFINED
#else
#define yyalloc ematch_alloc
#endif
#ifdef yyrealloc
#define ematch_realloc_ALREADY_DEFINED
#else
#define yyrealloc ematch_realloc
#endif
#ifdef yyfree
#define ematch_free_ALREADY_DEFINED
#else
#define yyfree ematch_free
#endif
#include <stdio.h>
#include <string.h>
#include <errno.h>
#include <stdlib.h>
#ifndef FLEXINT_H
#define FLEXINT_H
#if defined (__STDC_VERSION__) && __STDC_VERSION__ >= 199901L
#ifndef __STDC_LIMIT_MACROS
#define __STDC_LIMIT_MACROS 1
#endif
#include <inttypes.h>
typedef int8_t flex_int8_t;
typedef uint8_t flex_uint8_t;
typedef int16_t flex_int16_t;
typedef uint16_t flex_uint16_t;
typedef int32_t flex_int32_t;
typedef uint32_t flex_uint32_t;
#else
typedef signed char flex_int8_t;
typedef short int flex_int16_t;
typedef int flex_int32_t;
typedef unsigned char flex_uint8_t;
typedef unsigned short int flex_uint16_t;
typedef unsigned int flex_uint32_t;
#ifndef INT8_MIN
#define INT8_MIN (-128)
#endif
#ifndef INT16_MIN
#define INT16_MIN (-32767-1)
#endif
#ifndef INT32_MIN
#define INT32_MIN (-2147483647-1)
#endif
#ifndef INT8_MAX
#define INT8_MAX (127)
#endif
#ifndef INT16_MAX
#define INT16_MAX (32767)
#endif
#ifndef INT32_MAX
#define INT32_MAX (2147483647)
#endif
#ifndef UINT8_MAX
#define UINT8_MAX (255U)
#endif
#ifndef UINT16_MAX
#define UINT16_MAX (65535U)
#endif
#ifndef UINT32_MAX
#define UINT32_MAX (4294967295U)
#endif
#ifndef SIZE_MAX
#define SIZE_MAX (~(size_t)0)
#endif
#endif
#endif
#define yyconst const
#if defined(__GNUC__) && __GNUC__ >= 3
#define yynoreturn __attribute__((__noreturn__))
#else
#define yynoreturn
#endif
#ifndef YY_TYPEDEF_YY_SCANNER_T
#define YY_TYPEDEF_YY_SCANNER_T
typedef void* yyscan_t;
#endif
#define yyin yyg->yyin_r
#define yyout yyg->yyout_r
#define yyextra yyg->yyextra_r
#define yyleng yyg->yyleng_r
#define yytext yyg->yytext_r
#define yylineno (YY_CURRENT_BUFFER_LVALUE->yy_bs_lineno)
#define yycolumn (YY_CURRENT_BUFFER_LVALUE->yy_bs_column)
#define yy_flex_debug yyg->yy_flex_debug_r
#ifndef YY_BUF_SIZE
#ifdef __ia64__
#define YY_BUF_SIZE 32768
#else
#define YY_BUF_SIZE 16384
#endif
#endif
#ifndef YY_TYPEDEF_YY_BUFFER_STATE
#define YY_TYPEDEF_YY_BUFFER_STATE
typedef struct yy_buffer_state *YY_BUFFER_STATE;
#endif
#ifndef YY_TYPEDEF_YY_SIZE_T
#define YY_TYPEDEF_YY_SIZE_T
typedef size_t yy_size_t;
#endif
#ifndef YY_STRUCT_YY_BUFFER_STATE
#define YY_STRUCT_YY_BUFFER_STATE
struct yy_buffer_state
{
FILE *yy_input_file;
char *yy_ch_buf;
char *yy_buf_pos;
int yy_buf_size;
int yy_n_chars;
int yy_is_our_buffer;
int yy_is_interactive;
int yy_at_bol;
int yy_bs_lineno;
int yy_bs_column;
int yy_fill_buffer;
int yy_buffer_status;
};
#endif
void yyrestart ( FILE *input_file , yyscan_t yyscanner );
void yy_switch_to_buffer ( YY_BUFFER_STATE new_buffer , yyscan_t yyscanner );
YY_BUFFER_STATE yy_create_buffer ( FILE *file, int size , yyscan_t yyscanner );
void yy_delete_buffer ( YY_BUFFER_STATE b , yyscan_t yyscanner );
void yy_flush_buffer ( YY_BUFFER_STATE b , yyscan_t yyscanner );
void yypush_buffer_state ( YY_BUFFER_STATE new_buffer , yyscan_t yyscanner );
void yypop_buffer_state ( yyscan_t yyscanner );
YY_BUFFER_STATE yy_scan_buffer ( char *base, yy_size_t size , yyscan_t yyscanner );
YY_BUFFER_STATE yy_scan_string ( const char *yy_str , yyscan_t yyscanner );
YY_BUFFER_STATE yy_scan_bytes ( const char *bytes, int len , yyscan_t yyscanner );
void *yyalloc ( yy_size_t , yyscan_t yyscanner );
void *yyrealloc ( void *, yy_size_t , yyscan_t yyscanner );
void yyfree ( void * , yyscan_t yyscanner );
#define ematch_wrap(yyscanner) ( 1)
#define YY_SKIP_YYWRAP
#define yytext_ptr yytext_r
#ifdef YY_HEADER_EXPORT_START_CONDITIONS
#define INITIAL 0
#define QUOTE 1
#endif
#ifndef YY_NO_UNISTD_H
#include <unistd.h>
#endif
#ifndef YY_EXTRA_TYPE
#define YY_EXTRA_TYPE void *
#endif
int yylex_init (yyscan_t* scanner);
int yylex_init_extra ( YY_EXTRA_TYPE user_defined, yyscan_t* scanner);
int yylex_destroy ( yyscan_t yyscanner );
int yyget_debug ( yyscan_t yyscanner );
void yyset_debug ( int debug_flag , yyscan_t yyscanner );
YY_EXTRA_TYPE yyget_extra ( yyscan_t yyscanner );
void yyset_extra ( YY_EXTRA_TYPE user_defined , yyscan_t yyscanner );
FILE *yyget_in ( yyscan_t yyscanner );
void yyset_in ( FILE * _in_str , yyscan_t yyscanner );
FILE *yyget_out ( yyscan_t yyscanner );
void yyset_out ( FILE * _out_str , yyscan_t yyscanner );
int yyget_leng ( yyscan_t yyscanner );
char *yyget_text ( yyscan_t yyscanner );
int yyget_lineno ( yyscan_t yyscanner );
void yyset_lineno ( int _line_number , yyscan_t yyscanner );
int yyget_column ( yyscan_t yyscanner );
void yyset_column ( int _column_no , yyscan_t yyscanner );
YYSTYPE * yyget_lval ( yyscan_t yyscanner );
void yyset_lval ( YYSTYPE * yylval_param , yyscan_t yyscanner );
#ifndef YY_SKIP_YYWRAP
#ifdef __cplusplus
extern "C" int yywrap ( yyscan_t yyscanner );
#else
extern int yywrap ( yyscan_t yyscanner );
#endif
#endif
#ifndef yytext_ptr
static void yy_flex_strncpy ( char *, const char *, int , yyscan_t yyscanner);
#endif
#ifdef YY_NEED_STRLEN
static int yy_flex_strlen ( const char * , yyscan_t yyscanner);
#endif
#ifndef YY_NO_INPUT
#endif
#ifndef YY_READ_BUF_SIZE
#ifdef __ia64__
#define YY_READ_BUF_SIZE 16384
#else
#define YY_READ_BUF_SIZE 8192
#endif
#endif
#ifndef YY_START_STACK_INCR
#define YY_START_STACK_INCR 25
#endif
#ifndef YY_DECL
#define YY_DECL_IS_OURS 1
extern int yylex \
(YYSTYPE * yylval_param , yyscan_t yyscanner);
#define YY_DECL int yylex \
(YYSTYPE * yylval_param , yyscan_t yyscanner)
#endif
#undef YY_NEW_FILE
#undef YY_FLUSH_BUFFER
#undef yy_set_bol
#undef yy_new_buffer
#undef yy_set_interactive
#undef YY_DO_BEFORE_ACTION
#ifdef YY_DECL_IS_OURS
#undef YY_DECL_IS_OURS
#undef YY_DECL
#endif
#ifndef ematch__create_buffer_ALREADY_DEFINED
#undef yy_create_buffer
#endif
#ifndef ematch__delete_buffer_ALREADY_DEFINED
#undef yy_delete_buffer
#endif
#ifndef ematch__scan_buffer_ALREADY_DEFINED
#undef yy_scan_buffer
#endif
#ifndef ematch__scan_string_ALREADY_DEFINED
#undef yy_scan_string
#endif
#ifndef ematch__scan_bytes_ALREADY_DEFINED
#undef yy_scan_bytes
#endif
#ifndef ematch__init_buffer_ALREADY_DEFINED
#undef yy_init_buffer
#endif
#ifndef ematch__flush_buffer_ALREADY_DEFINED
#undef yy_flush_buffer
#endif
#ifndef ematch__load_buffer_state_ALREADY_DEFINED
#undef yy_load_buffer_state
#endif
#ifndef ematch__switch_to_buffer_ALREADY_DEFINED
#undef yy_switch_to_buffer
#endif
#ifndef ematch_push_buffer_state_ALREADY_DEFINED
#undef yypush_buffer_state
#endif
#ifndef ematch_pop_buffer_state_ALREADY_DEFINED
#undef yypop_buffer_state
#endif
#ifndef ematch_ensure_buffer_stack_ALREADY_DEFINED
#undef yyensure_buffer_stack
#endif
#ifndef ematch_lex_ALREADY_DEFINED
#undef yylex
#endif
#ifndef ematch_restart_ALREADY_DEFINED
#undef yyrestart
#endif
#ifndef ematch_lex_init_ALREADY_DEFINED
#undef yylex_init
#endif
#ifndef ematch_lex_init_extra_ALREADY_DEFINED
#undef yylex_init_extra
#endif
#ifndef ematch_lex_destroy_ALREADY_DEFINED
#undef yylex_destroy
#endif
#ifndef ematch_get_debug_ALREADY_DEFINED
#undef yyget_debug
#endif
#ifndef ematch_set_debug_ALREADY_DEFINED
#undef yyset_debug
#endif
#ifndef ematch_get_extra_ALREADY_DEFINED
#undef yyget_extra
#endif
#ifndef ematch_set_extra_ALREADY_DEFINED
#undef yyset_extra
#endif
#ifndef ematch_get_in_ALREADY_DEFINED
#undef yyget_in
#endif
#ifndef ematch_set_in_ALREADY_DEFINED
#undef yyset_in
#endif
#ifndef ematch_get_out_ALREADY_DEFINED
#undef yyget_out
#endif
#ifndef ematch_set_out_ALREADY_DEFINED
#undef yyset_out
#endif
#ifndef ematch_get_leng_ALREADY_DEFINED
#undef yyget_leng
#endif
#ifndef ematch_get_text_ALREADY_DEFINED
#undef yyget_text
#endif
#ifndef ematch_get_lineno_ALREADY_DEFINED
#undef yyget_lineno
#endif
#ifndef ematch_set_lineno_ALREADY_DEFINED
#undef yyset_lineno
#endif
#ifndef ematch_get_column_ALREADY_DEFINED
#undef yyget_column
#endif
#ifndef ematch_set_column_ALREADY_DEFINED
#undef yyset_column
#endif
#ifndef ematch_wrap_ALREADY_DEFINED
#undef yywrap
#endif
#ifndef ematch_get_lval_ALREADY_DEFINED
#undef yyget_lval
#endif
#ifndef ematch_set_lval_ALREADY_DEFINED
#undef yyset_lval
#endif
#ifndef ematch_get_lloc_ALREADY_DEFINED
#undef yyget_lloc
#endif
#ifndef ematch_set_lloc_ALREADY_DEFINED
#undef yyset_lloc
#endif
#ifndef ematch_alloc_ALREADY_DEFINED
#undef yyalloc
#endif
#ifndef ematch_realloc_ALREADY_DEFINED
#undef yyrealloc
#endif
#ifndef ematch_free_ALREADY_DEFINED
#undef yyfree
#endif
#ifndef ematch_text_ALREADY_DEFINED
#undef yytext
#endif
#ifndef ematch_leng_ALREADY_DEFINED
#undef yyleng
#endif
#ifndef ematch_in_ALREADY_DEFINED
#undef yyin
#endif
#ifndef ematch_out_ALREADY_DEFINED
#undef yyout
#endif
#ifndef ematch__flex_debug_ALREADY_DEFINED
#undef yy_flex_debug
#endif
#ifndef ematch_lineno_ALREADY_DEFINED
#undef yylineno
#endif
#ifndef ematch_tables_fload_ALREADY_DEFINED
#undef yytables_fload
#endif
#ifndef ematch_tables_destroy_ALREADY_DEFINED
#undef yytables_destroy
#endif
#ifndef ematch_TABLES_NAME_ALREADY_DEFINED
#undef yyTABLES_NAME
#endif
#line 166 "lib/route/cls/ematch_grammar.l"

#line 718 "lib/route/cls/ematch_grammar.h"
#undef ematch_IN_HEADER
#endif
]====],
            ["mcpp_generated/parsers/route/cls/ematch_syntax.c"] =
[====[
/* Bison implementation for Yacc-like parsers in C

   Copyright (C) 1984, 1989-1990, 2000-2015, 2018-2021 Free Software Foundation,
   Inc.

   This program is free software: you can redistribute it and/or modify
   it under the terms of the GNU General Public License as published by
   the Free Software Foundation, either version 3 of the License, or
   (at your option) any later version.

   This program is distributed in the hope that it will be useful,
   but WITHOUT ANY WARRANTY; without even the implied warranty of
   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
   GNU General Public License for more details.

   You should have received a copy of the GNU General Public License
   along with this program.  If not, see <https://www.gnu.org/licenses/>.  */
#define YYBISON 30802
#define YYBISON_VERSION "3.8.2"
#define YYSKELETON_NAME "yacc.c"
#define YYPURE 1
#define YYPUSH 0
#define YYPULL 1
#define yyparse ematch_parse
#define yylex ematch_lex
#define yyerror ematch_error
#define yydebug ematch_debug
#define yynerrs ematch_nerrs
#line 6 "lib/route/cls/ematch_syntax.y"

#include "nl-default.h"

#include <linux/tc_ematch/tc_em_meta.h>
#include <linux/tc_ematch/tc_em_cmp.h>

#include <netlink/netlink.h>
#include <netlink/utils.h>
#include <netlink/route/pktloc.h>
#include <netlink/route/cls/ematch.h>
#include <netlink/route/cls/ematch/cmp.h>
#include <netlink/route/cls/ematch/nbyte.h>
#include <netlink/route/cls/ematch/text.h>
#include <netlink/route/cls/ematch/meta.h>

#include "nl-route.h"

#define META_ALLOC rtnl_meta_value_alloc_id
#define META_ID(name) TCF_META_ID_##name
#define META_INT TCF_META_TYPE_INT
#define META_VAR TCF_META_TYPE_VAR

#line 99 "lib/route/cls/ematch_syntax.c"
# ifndef YY_CAST
# ifdef __cplusplus
# define YY_CAST(Type, Val) static_cast<Type> (Val)
# define YY_REINTERPRET_CAST(Type, Val) reinterpret_cast<Type> (Val)
# else
# define YY_CAST(Type, Val) ((Type) (Val))
# define YY_REINTERPRET_CAST(Type, Val) ((Type) (Val))
# endif
# endif
# ifndef YY_NULLPTR
# if defined __cplusplus
# if 201103L <= __cplusplus
# define YY_NULLPTR nullptr
# else
# define YY_NULLPTR 0
# endif
# else
# define YY_NULLPTR ((void*)0)
# endif
# endif
#include "ematch_syntax.h"
enum yysymbol_kind_t
{
YYSYMBOL_YYEMPTY = -2,
YYSYMBOL_YYEOF = 0,
YYSYMBOL_YYerror = 1,
YYSYMBOL_YYUNDEF = 2,
YYSYMBOL_ERROR = 3,
YYSYMBOL_LOGIC = 4,
YYSYMBOL_NOT = 5,
YYSYMBOL_OPERAND = 6,
YYSYMBOL_NUMBER = 7,
YYSYMBOL_ALIGN = 8,
YYSYMBOL_LAYER = 9,
YYSYMBOL_KW_OPEN = 10,
YYSYMBOL_KW_CLOSE = 11,
YYSYMBOL_KW_PLUS = 12,
YYSYMBOL_KW_MASK = 13,
YYSYMBOL_KW_SHIFT = 14,
YYSYMBOL_KW_AT = 15,
YYSYMBOL_EMATCH_CMP = 16,
YYSYMBOL_EMATCH_NBYTE = 17,
YYSYMBOL_EMATCH_TEXT = 18,
YYSYMBOL_EMATCH_META = 19,
YYSYMBOL_KW_EQ = 20,
YYSYMBOL_KW_GT = 21,
YYSYMBOL_KW_LT = 22,
YYSYMBOL_KW_FROM = 23,
YYSYMBOL_KW_TO = 24,
YYSYMBOL_META_RANDOM = 25,
YYSYMBOL_META_LOADAVG_0 = 26,
YYSYMBOL_META_LOADAVG_1 = 27,
YYSYMBOL_META_LOADAVG_2 = 28,
YYSYMBOL_META_DEV = 29,
YYSYMBOL_META_PRIO = 30,
YYSYMBOL_META_PROTO = 31,
YYSYMBOL_META_PKTTYPE = 32,
YYSYMBOL_META_PKTLEN = 33,
YYSYMBOL_META_DATALEN = 34,
YYSYMBOL_META_MACLEN = 35,
YYSYMBOL_META_MARK = 36,
YYSYMBOL_META_TCINDEX = 37,
YYSYMBOL_META_RTCLASSID = 38,
YYSYMBOL_META_RTIIF = 39,
YYSYMBOL_META_SK_FAMILY = 40,
YYSYMBOL_META_SK_STATE = 41,
YYSYMBOL_META_SK_REUSE = 42,
YYSYMBOL_META_SK_REFCNT = 43,
YYSYMBOL_META_SK_RCVBUF = 44,
YYSYMBOL_META_SK_SNDBUF = 45,
YYSYMBOL_META_SK_SHUTDOWN = 46,
YYSYMBOL_META_SK_PROTO = 47,
YYSYMBOL_META_SK_TYPE = 48,
YYSYMBOL_META_SK_RMEM_ALLOC = 49,
YYSYMBOL_META_SK_WMEM_ALLOC = 50,
YYSYMBOL_META_SK_WMEM_QUEUED = 51,
YYSYMBOL_META_SK_RCV_QLEN = 52,
YYSYMBOL_META_SK_SND_QLEN = 53,
YYSYMBOL_META_SK_ERR_QLEN = 54,
YYSYMBOL_META_SK_FORWARD_ALLOCS = 55,
YYSYMBOL_META_SK_ALLOCS = 56,
YYSYMBOL_META_SK_ROUTE_CAPS = 57,
YYSYMBOL_META_SK_HASH = 58,
YYSYMBOL_META_SK_LINGERTIME = 59,
YYSYMBOL_META_SK_ACK_BACKLOG = 60,
YYSYMBOL_META_SK_MAX_ACK_BACKLOG = 61,
YYSYMBOL_META_SK_PRIO = 62,
YYSYMBOL_META_SK_RCVLOWAT = 63,
YYSYMBOL_META_SK_RCVTIMEO = 64,
YYSYMBOL_META_SK_SNDTIMEO = 65,
YYSYMBOL_META_SK_SENDMSG_OFF = 66,
YYSYMBOL_META_SK_WRITE_PENDING = 67,
YYSYMBOL_META_VLAN = 68,
YYSYMBOL_META_RXHASH = 69,
YYSYMBOL_META_DEVNAME = 70,
YYSYMBOL_META_SK_BOUND_IF = 71,
YYSYMBOL_STR = 72,
YYSYMBOL_QUOTED = 73,
YYSYMBOL_YYACCEPT = 74,
YYSYMBOL_input = 75,
YYSYMBOL_expr = 76,
YYSYMBOL_match = 77,
YYSYMBOL_ematch = 78,
YYSYMBOL_cmp_match = 79,
YYSYMBOL_cmp_expr = 80,
YYSYMBOL_text_from = 81,
YYSYMBOL_text_to = 82,
YYSYMBOL_meta_value = 83,
YYSYMBOL_meta_int_id = 84,
YYSYMBOL_meta_var_id = 85,
YYSYMBOL_pattern = 86,
YYSYMBOL_pktloc = 87,
YYSYMBOL_align = 88,
YYSYMBOL_mask = 89,
YYSYMBOL_shift = 90,
YYSYMBOL_operand = 91
};
typedef enum yysymbol_kind_t yysymbol_kind_t;
#line 59 "lib/route/cls/ematch_syntax.y"

extern int ematch_lex(YYSTYPE *, void *);

#define ematch_error yyerror
static void yyerror(void *scanner, char **errp, struct nl_list_head *root, const char *msg)
{
if (msg)
*errp = strdup(msg);
else
*errp = NULL;
}

#line 237 "lib/route/cls/ematch_syntax.c"
#ifdef short
# undef short
#endif
#ifndef __PTRDIFF_MAX__
# include <limits.h>
# if defined __STDC_VERSION__ && 199901 <= __STDC_VERSION__
# include <stdint.h>
# define YY_STDINT_H
# endif
#endif
#ifdef __INT_LEAST8_MAX__
typedef __INT_LEAST8_TYPE__ yytype_int8;
#elif defined YY_STDINT_H
typedef int_least8_t yytype_int8;
#else
typedef signed char yytype_int8;
#endif
#ifdef __INT_LEAST16_MAX__
typedef __INT_LEAST16_TYPE__ yytype_int16;
#elif defined YY_STDINT_H
typedef int_least16_t yytype_int16;
#else
typedef short yytype_int16;
#endif
#ifdef __hpux
# undef UINT_LEAST8_MAX
# undef UINT_LEAST16_MAX
# define UINT_LEAST8_MAX 255
# define UINT_LEAST16_MAX 65535
#endif
#if defined __UINT_LEAST8_MAX__ && __UINT_LEAST8_MAX__ <= __INT_MAX__
typedef __UINT_LEAST8_TYPE__ yytype_uint8;
#elif (!defined __UINT_LEAST8_MAX__ && defined YY_STDINT_H \
&& UINT_LEAST8_MAX <= INT_MAX)
typedef uint_least8_t yytype_uint8;
#elif !defined __UINT_LEAST8_MAX__ && UCHAR_MAX <= INT_MAX
typedef unsigned char yytype_uint8;
#else
typedef short yytype_uint8;
#endif
#if defined __UINT_LEAST16_MAX__ && __UINT_LEAST16_MAX__ <= __INT_MAX__
typedef __UINT_LEAST16_TYPE__ yytype_uint16;
#elif (!defined __UINT_LEAST16_MAX__ && defined YY_STDINT_H \
&& UINT_LEAST16_MAX <= INT_MAX)
typedef uint_least16_t yytype_uint16;
#elif !defined __UINT_LEAST16_MAX__ && USHRT_MAX <= INT_MAX
typedef unsigned short yytype_uint16;
#else
typedef int yytype_uint16;
#endif
#ifndef YYPTRDIFF_T
# if defined __PTRDIFF_TYPE__ && defined __PTRDIFF_MAX__
# define YYPTRDIFF_T __PTRDIFF_TYPE__
# define YYPTRDIFF_MAXIMUM __PTRDIFF_MAX__
# elif defined PTRDIFF_MAX
# ifndef ptrdiff_t
# include <stddef.h>
# endif
# define YYPTRDIFF_T ptrdiff_t
# define YYPTRDIFF_MAXIMUM PTRDIFF_MAX
# else
# define YYPTRDIFF_T long
# define YYPTRDIFF_MAXIMUM LONG_MAX
# endif
#endif
#ifndef YYSIZE_T
# ifdef __SIZE_TYPE__
# define YYSIZE_T __SIZE_TYPE__
# elif defined size_t
# define YYSIZE_T size_t
# elif defined __STDC_VERSION__ && 199901 <= __STDC_VERSION__
# include <stddef.h>
# define YYSIZE_T size_t
# else
# define YYSIZE_T unsigned
# endif
#endif
#define YYSIZE_MAXIMUM \
YY_CAST (YYPTRDIFF_T, \
(YYPTRDIFF_MAXIMUM < YY_CAST (YYSIZE_T, -1) \
? YYPTRDIFF_MAXIMUM \
: YY_CAST (YYSIZE_T, -1)))
#define YYSIZEOF(X) YY_CAST (YYPTRDIFF_T, sizeof (X))
typedef yytype_int8 yy_state_t;
typedef int yy_state_fast_t;
#ifndef YY_
# if defined YYENABLE_NLS && YYENABLE_NLS
# if ENABLE_NLS
# include <libintl.h>
# define YY_(Msgid) dgettext ("bison-runtime", Msgid)
# endif
# endif
# ifndef YY_
# define YY_(Msgid) Msgid
# endif
#endif
#ifndef YY_ATTRIBUTE_PURE
# if defined __GNUC__ && 2 < __GNUC__ + (96 <= __GNUC_MINOR__)
# define YY_ATTRIBUTE_PURE __attribute__ ((__pure__))
# else
# define YY_ATTRIBUTE_PURE
# endif
#endif
#ifndef YY_ATTRIBUTE_UNUSED
# if defined __GNUC__ && 2 < __GNUC__ + (7 <= __GNUC_MINOR__)
# define YY_ATTRIBUTE_UNUSED __attribute__ ((__unused__))
# else
# define YY_ATTRIBUTE_UNUSED
# endif
#endif
#if ! defined lint || defined __GNUC__
# define YY_USE(E) ((void) (E))
#else
# define YY_USE(E)
#endif
#if defined __GNUC__ && ! defined __ICC && 406 <= __GNUC__ * 100 + __GNUC_MINOR__
# if __GNUC__ * 100 + __GNUC_MINOR__ < 407
# define YY_IGNORE_MAYBE_UNINITIALIZED_BEGIN \
_Pragma ("GCC diagnostic push") \
_Pragma ("GCC diagnostic ignored \"-Wuninitialized\"")
# else
# define YY_IGNORE_MAYBE_UNINITIALIZED_BEGIN \
_Pragma ("GCC diagnostic push") \
_Pragma ("GCC diagnostic ignored \"-Wuninitialized\"") \
_Pragma ("GCC diagnostic ignored \"-Wmaybe-uninitialized\"")
# endif
# define YY_IGNORE_MAYBE_UNINITIALIZED_END \
_Pragma ("GCC diagnostic pop")
#else
# define YY_INITIAL_VALUE(Value) Value
#endif
#ifndef YY_IGNORE_MAYBE_UNINITIALIZED_BEGIN
# define YY_IGNORE_MAYBE_UNINITIALIZED_BEGIN
# define YY_IGNORE_MAYBE_UNINITIALIZED_END
#endif
#ifndef YY_INITIAL_VALUE
# define YY_INITIAL_VALUE(Value)
#endif
#if defined __cplusplus && defined __GNUC__ && ! defined __ICC && 6 <= __GNUC__
# define YY_IGNORE_USELESS_CAST_BEGIN \
_Pragma ("GCC diagnostic push") \
_Pragma ("GCC diagnostic ignored \"-Wuseless-cast\"")
# define YY_IGNORE_USELESS_CAST_END \
_Pragma ("GCC diagnostic pop")
#endif
#ifndef YY_IGNORE_USELESS_CAST_BEGIN
# define YY_IGNORE_USELESS_CAST_BEGIN
# define YY_IGNORE_USELESS_CAST_END
#endif
#define YY_ASSERT(E) ((void) (0 && (E)))
#if 1
# ifdef YYSTACK_USE_ALLOCA
# if YYSTACK_USE_ALLOCA
# ifdef __GNUC__
# define YYSTACK_ALLOC __builtin_alloca
# elif defined __BUILTIN_VA_ARG_INCR
# include <alloca.h>
# elif defined _AIX
# define YYSTACK_ALLOC __alloca
# elif defined _MSC_VER
# include <malloc.h>
# define alloca _alloca
# else
# define YYSTACK_ALLOC alloca
# if ! defined _ALLOCA_H && ! defined EXIT_SUCCESS
# include <stdlib.h>
# ifndef EXIT_SUCCESS
# define EXIT_SUCCESS 0
# endif
# endif
# endif
# endif
# endif
# ifdef YYSTACK_ALLOC
# define YYSTACK_FREE(Ptr) do { ; } while (0)
# ifndef YYSTACK_ALLOC_MAXIMUM
# define YYSTACK_ALLOC_MAXIMUM 4032
# endif
# else
# define YYSTACK_ALLOC YYMALLOC
# define YYSTACK_FREE YYFREE
# ifndef YYSTACK_ALLOC_MAXIMUM
# define YYSTACK_ALLOC_MAXIMUM YYSIZE_MAXIMUM
# endif
# if (defined __cplusplus && ! defined EXIT_SUCCESS \
&& ! ((defined YYMALLOC || defined malloc) \
&& (defined YYFREE || defined free)))
# include <stdlib.h>
# ifndef EXIT_SUCCESS
# define EXIT_SUCCESS 0
# endif
# endif
# ifndef YYMALLOC
# define YYMALLOC malloc
# if ! defined malloc && ! defined EXIT_SUCCESS
void *malloc (YYSIZE_T);
# endif
# endif
# ifndef YYFREE
# define YYFREE free
# if ! defined free && ! defined EXIT_SUCCESS
void free (void *);
# endif
# endif
# endif
#endif
#if (! defined yyoverflow \
&& (! defined __cplusplus \
|| (defined YYSTYPE_IS_TRIVIAL && YYSTYPE_IS_TRIVIAL)))
union yyalloc
{
yy_state_t yyss_alloc;
YYSTYPE yyvs_alloc;
};
# define YYSTACK_GAP_MAXIMUM (YYSIZEOF (union yyalloc) - 1)
# define YYSTACK_BYTES(N) \
((N) * (YYSIZEOF (yy_state_t) + YYSIZEOF (YYSTYPE)) \
+ YYSTACK_GAP_MAXIMUM)
# define YYCOPY_NEEDED 1
# define YYSTACK_RELOCATE(Stack_alloc, Stack) \
do \
{ \
YYPTRDIFF_T yynewbytes; \
YYCOPY (&yyptr->Stack_alloc, Stack, yysize); \
Stack = &yyptr->Stack_alloc; \
yynewbytes = yystacksize * YYSIZEOF (*Stack) + YYSTACK_GAP_MAXIMUM; \
yyptr += yynewbytes / YYSIZEOF (*yyptr); \
} \
while (0)
#endif
#if defined YYCOPY_NEEDED && YYCOPY_NEEDED
# ifndef YYCOPY
# if defined __GNUC__ && 1 < __GNUC__
# define YYCOPY(Dst, Src, Count) \
__builtin_memcpy (Dst, Src, YY_CAST (YYSIZE_T, (Count)) * sizeof (*(Src)))
# else
# define YYCOPY(Dst, Src, Count) \
do \
{ \
YYPTRDIFF_T yyi; \
for (yyi = 0; yyi < (Count); yyi++) \
(Dst)[yyi] = (Src)[yyi]; \
} \
while (0)
# endif
# endif
#endif
#define YYFINAL 26
#define YYLAST 138
#define YYNTOKENS 74
#define YYNNTS 18
#define YYNRULES 84
#define YYNSTATES 118
#define YYMAXUTOK 328
#define YYTRANSLATE(YYX) \
(0 <= (YYX) && (YYX) <= YYMAXUTOK \
? YY_CAST (yysymbol_kind_t, yytranslate[YYX]) \
: YYSYMBOL_YYUNDEF)
static const yytype_int8 yytranslate[] =
{
0, 2, 2, 2, 2, 2, 2, 2, 2, 2,
2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
2, 2, 2, 2, 2, 2, 1, 2, 3, 4,
5, 6, 7, 8, 9, 10, 11, 12, 13, 14,
15, 16, 17, 18, 19, 20, 21, 22, 23, 24,
25, 26, 27, 28, 29, 30, 31, 32, 33, 34,
35, 36, 37, 38, 39, 40, 41, 42, 43, 44,
45, 46, 47, 48, 49, 50, 51, 52, 53, 54,
55, 56, 57, 58, 59, 60, 61, 62, 63, 64,
65, 66, 67, 68, 69, 70, 71, 72, 73
};
#if YYDEBUG
static const yytype_int16 yyrline[] =
{
0, 158, 158, 160, 167, 171, 183, 188, 196, 211,
229, 256, 275, 303, 305, 310, 331, 332, 338, 339,
344, 346, 348, 350, 355, 356, 357, 358, 359, 360,
361, 362, 363, 364, 365, 366, 367, 368, 369, 370,
371, 372, 373, 374, 375, 376, 377, 378, 379, 380,
381, 382, 383, 384, 385, 386, 387, 388, 389, 390,
391, 392, 393, 394, 395, 396, 397, 398, 399, 403,
404, 411, 415, 444, 457, 483, 484, 486, 492, 493,
499, 500, 505, 507, 509
};
#endif
#define YY_ACCESSING_SYMBOL(State) YY_CAST (yysymbol_kind_t, yystos[State])
#if 1
static const char *yysymbol_name (yysymbol_kind_t yysymbol) YY_ATTRIBUTE_UNUSED;
static const char *const yytname[] =
{
"\"end of file\"", "error", "\"invalid token\"", "ERROR", "LOGIC",
"NOT", "OPERAND", "NUMBER", "ALIGN", "LAYER", "\"(\"", "\")\"", "\"+\"",
"\"mask\"", "\">>\"", "\"at\"", "\"cmp\"", "\"pattern\"", "\"text\"",
"\"meta\"", "\"=\"", "\">\"", "\"<\"", "\"from\"", "\"to\"",
"\"random\"", "\"loadavg_0\"", "\"loadavg_1\"", "\"loadavg_2\"",
"\"dev\"", "\"prio\"", "\"proto\"", "\"pkttype\"", "\"pktlen\"",
"\"datalen\"", "\"maclen\"", "\"mark\"", "\"tcindex\"", "\"rtclassid\"",
"\"rtiif\"", "\"sk_family\"", "\"sk_state\"", "\"sk_reuse\"",
"\"sk_refcnt\"", "\"sk_rcvbuf\"", "\"sk_sndbuf\"", "\"sk_shutdown\"",
"\"sk_proto\"", "\"sk_type\"", "\"sk_rmem_alloc\"", "\"sk_wmem_alloc\"",
"\"sk_wmem_queued\"", "\"sk_rcv_qlen\"", "\"sk_snd_qlen\"",
"\"sk_err_qlen\"", "\"sk_forward_allocs\"", "\"sk_allocs\"",
"\"sk_route_caps\"", "\"sk_hash\"", "\"sk_lingertime\"",
"\"sk_ack_backlog\"", "\"sk_max_ack_backlog\"", "\"sk_prio\"",
"\"sk_rcvlowat\"", "\"sk_rcvtimeo\"", "\"sk_sndtimeo\"",
"\"sk_sendmsg_off\"", "\"sk_write_pending\"", "\"vlan\"", "\"rxhash\"",
"\"devname\"", "\"sk_bound_if\"", "STR", "QUOTED", "$accept", "input",
"expr", "match", "ematch", "cmp_match", "cmp_expr", "text_from",
"text_to", "meta_value", "meta_int_id", "meta_var_id", "pattern",
"pktloc", "align", "mask", "shift", "operand", YY_NULLPTR
};
static const char *
yysymbol_name (yysymbol_kind_t yysymbol)
{
return yytname[yysymbol];
}
#endif
#define YYPACT_NINF (-63)
#define yypact_value_is_default(Yyn) \
((Yyn) == YYPACT_NINF)
#define YYTABLE_NINF (-76)
#define yytable_value_is_error(Yyn) \
0
static const yytype_int8 yypact[] =
{
-4, 15, -13, -8, 11, 10, 14, 25, 29, -63,
26, -63, 37, -63, -63, -63, 16, 33, -63, -63,
-63, 32, 1, 1, -28, 65, -63, 11, -63, -63,
-63, 38, 34, -63, 36, 28, -24, -63, -63, -63,
-63, -63, -63, -63, -63, -63, -63, -63, -63, -63,
-63, -63, -63, -63, -63, -63, -63, -63, -63, -63,
-63, -63, -63, -63, -63, -63, -63, -63, -63, -63,
-63, -63, -63, -63, -63, -63, -63, -63, -63, -63,
-63, -63, -63, -63, -63, -63, 16, 39, 39, -63,
-63, 43, -63, -62, 31, 65, 44, 42, -63, 42,
-63, -63, 41, 1, 35, 45, -63, 50, -63, -63,
-63, -63, 1, 47, -63, -63, -63, -63
};
static const yytype_int8 yydefact[] =
{
2, 75, 0, 0, 75, 0, 0, 0, 0, 73,
0, 3, 4, 7, 8, 14, 0, 0, 6, 77,
76, 0, 75, 75, 0, 0, 1, 75, 82, 83,
84, 0, 0, 12, 0, 0, 0, 21, 24, 25,
26, 27, 28, 29, 30, 31, 32, 33, 34, 35,
36, 37, 38, 39, 40, 41, 42, 43, 44, 45,
46, 47, 48, 49, 50, 51, 52, 53, 54, 55,
56, 57, 58, 59, 60, 61, 62, 63, 64, 65,
66, 67, 68, 69, 70, 20, 0, 80, 80, 5,
15, 0, 13, 0, 16, 0, 0, 78, 23, 78,
72, 71, 0, 75, 18, 0, 81, 0, 22, 74,
9, 17, 75, 0, 11, 79, 19, 10
};
static const yytype_int8 yypgoto[] =
{
-63, -63, 13, -63, 59, -63, 40, -63, -63, -34,
-63, -63, -63, -23, -63, -36, -22, -21
};
static const yytype_int8 yydefgoto[] =
{
0, 10, 11, 12, 13, 14, 15, 104, 113, 86,
87, 88, 102, 16, 17, 108, 97, 31
};
static const yytype_int8 yytable[] =
{
35, 1, 19, 2, 3, -75, 4, 20, 2, 3,
100, 101, 5, 6, 7, 8, 1, 21, 2, 3,
22, 4, 2, 3, 23, 4, 26, 5, 6, 7,
8, 5, 6, 7, 8, 24, 28, 29, 30, 25,
89, 27, 32, 33, 36, 90, 91, 92, 93, 94,
99, 106, 110, 96, 103, 107, 114, 115, 117, 112,
18, 105, 34, 109, 0, 95, 98, 0, 9, 0,
0, 0, 37, 9, 0, 0, 0, 0, 0, 0,
111, 0, 0, 9, 0, 0, 0, 9, 0, 116,
38, 39, 40, 41, 42, 43, 44, 45, 46, 47,
48, 49, 50, 51, 52, 53, 54, 55, 56, 57,
58, 59, 60, 61, 62, 63, 64, 65, 66, 67,
68, 69, 70, 71, 72, 73, 74, 75, 76, 77,
78, 79, 80, 81, 82, 83, 84, 0, 85
};
static const yytype_int8 yycheck[] =
{
23, 5, 15, 7, 8, 9, 10, 15, 7, 8,
72, 73, 16, 17, 18, 19, 5, 4, 7, 8,
10, 10, 7, 8, 10, 10, 0, 16, 17, 18,
19, 16, 17, 18, 19, 10, 20, 21, 22, 10,
27, 4, 9, 11, 72, 7, 12, 11, 20, 73,
7, 7, 11, 14, 23, 13, 11, 7, 11, 24,
1, 95, 22, 99, -1, 86, 88, -1, 72, -1,
-1, -1, 7, 72, -1, -1, -1, -1, -1, -1,
103, -1, -1, 72, -1, -1, -1, 72, -1, 112,
25, 26, 27, 28, 29, 30, 31, 32, 33, 34,
35, 36, 37, 38, 39, 40, 41, 42, 43, 44,
45, 46, 47, 48, 49, 50, 51, 52, 53, 54,
55, 56, 57, 58, 59, 60, 61, 62, 63, 64,
65, 66, 67, 68, 69, 70, 71, -1, 73
};
static const yytype_int8 yystos[] =
{
0, 5, 7, 8, 10, 16, 17, 18, 19, 72,
75, 76, 77, 78, 79, 80, 87, 88, 78, 15,
15, 76, 10, 10, 10, 10, 0, 4, 20, 21,
22, 91, 9, 11, 80, 87, 72, 7, 25, 26,
27, 28, 29, 30, 31, 32, 33, 34, 35, 36,
37, 38, 39, 40, 41, 42, 43, 44, 45, 46,
47, 48, 49, 50, 51, 52, 53, 54, 55, 56,
57, 58, 59, 60, 61, 62, 63, 64, 65, 66,
67, 68, 69, 70, 71, 73, 83, 84, 85, 76,
7, 12, 11, 20, 73, 91, 14, 90, 90, 7,
72, 73, 86, 23, 81, 83, 7, 13, 89, 89,
11, 87, 24, 82, 11, 7, 87, 11
};
static const yytype_int8 yyr1[] =
{
0, 74, 75, 75, 76, 76, 77, 77, 78, 78,
78, 78, 78, 79, 79, 80, 81, 81, 82, 82,
83, 83, 83, 83, 84, 84, 84, 84, 84, 84,
84, 84, 84, 84, 84, 84, 84, 84, 84, 84,
84, 84, 84, 84, 84, 84, 84, 84, 84, 84,
84, 84, 84, 84, 84, 84, 84, 84, 84, 84,
84, 84, 84, 84, 84, 84, 84, 84, 84, 85,
85, 86, 86, 87, 87, 88, 88, 88, 89, 89,
90, 90, 91, 91, 91
};
static const yytype_int8 yyr2[] =
{
0, 2, 0, 1, 1, 3, 2, 1, 1, 6,
7, 6, 3, 4, 1, 3, 0, 2, 0, 2,
1, 1, 3, 2, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 5, 0, 2, 2, 0, 2,
0, 2, 1, 1, 1
};
enum { YYENOMEM = -2 };
#define yyerrok (yyerrstatus = 0)
#define yyclearin (yychar = YYEMPTY)
#define YYACCEPT goto yyacceptlab
#define YYABORT goto yyabortlab
#define YYERROR goto yyerrorlab
#define YYNOMEM goto yyexhaustedlab
#define YYRECOVERING() (!!yyerrstatus)
#define YYBACKUP(Token, Value) \
do \
if (yychar == YYEMPTY) \
{ \
yychar = (Token); \
yylval = (Value); \
YYPOPSTACK (yylen); \
yystate = *yyssp; \
goto yybackup; \
} \
else \
{ \
yyerror (scanner, errp, root, YY_("syntax error: cannot back up")); \
YYERROR; \
} \
while (0)
#define YYERRCODE YYUNDEF
#if YYDEBUG
# ifndef YYFPRINTF
# include <stdio.h>
# define YYFPRINTF fprintf
# endif
# define YYDPRINTF(Args) \
do { \
if (yydebug) \
YYFPRINTF Args; \
} while (0)
# define YY_SYMBOL_PRINT(Title, Kind, Value, Location) \
do { \
if (yydebug) \
{ \
YYFPRINTF (stderr, "%s ", Title); \
yy_symbol_print (stderr, \
Kind, Value, scanner, errp, root); \
YYFPRINTF (stderr, "\n"); \
} \
} while (0)
static void
yy_symbol_value_print (FILE *yyo,
yysymbol_kind_t yykind, YYSTYPE const * const yyvaluep, void *scanner, char **errp, struct nl_list_head *root)
{
FILE *yyoutput = yyo;
YY_USE (yyoutput);
YY_USE (scanner);
YY_USE (errp);
YY_USE (root);
if (!yyvaluep)
return;
YY_IGNORE_MAYBE_UNINITIALIZED_BEGIN
YY_USE (yykind);
YY_IGNORE_MAYBE_UNINITIALIZED_END
}
static void
yy_symbol_print (FILE *yyo,
yysymbol_kind_t yykind, YYSTYPE const * const yyvaluep, void *scanner, char **errp, struct nl_list_head *root)
{
YYFPRINTF (yyo, "%s %s (",
yykind < YYNTOKENS ? "token" : "nterm", yysymbol_name (yykind));
yy_symbol_value_print (yyo, yykind, yyvaluep, scanner, errp, root);
YYFPRINTF (yyo, ")");
}
static void
yy_stack_print (yy_state_t *yybottom, yy_state_t *yytop)
{
YYFPRINTF (stderr, "Stack now");
for (; yybottom <= yytop; yybottom++)
{
int yybot = *yybottom;
YYFPRINTF (stderr, " %d", yybot);
}
YYFPRINTF (stderr, "\n");
}
# define YY_STACK_PRINT(Bottom, Top) \
do { \
if (yydebug) \
yy_stack_print ((Bottom), (Top)); \
} while (0)
static void
yy_reduce_print (yy_state_t *yyssp, YYSTYPE *yyvsp,
int yyrule, void *scanner, char **errp, struct nl_list_head *root)
{
int yylno = yyrline[yyrule];
int yynrhs = yyr2[yyrule];
int yyi;
YYFPRINTF (stderr, "Reducing stack by rule %d (line %d):\n",
yyrule - 1, yylno);
for (yyi = 0; yyi < yynrhs; yyi++)
{
YYFPRINTF (stderr, "   $%d = ", yyi + 1);
yy_symbol_print (stderr,
YY_ACCESSING_SYMBOL (+yyssp[yyi + 1 - yynrhs]),
&yyvsp[(yyi + 1) - (yynrhs)], scanner, errp, root);
YYFPRINTF (stderr, "\n");
}
}
# define YY_REDUCE_PRINT(Rule) \
do { \
if (yydebug) \
yy_reduce_print (yyssp, yyvsp, Rule, scanner, errp, root); \
} while (0)
int yydebug;
#else
# define YYDPRINTF(Args) ((void) 0)
# define YY_SYMBOL_PRINT(Title, Kind, Value, Location)
# define YY_STACK_PRINT(Bottom, Top)
# define YY_REDUCE_PRINT(Rule)
#endif
#ifndef YYINITDEPTH
# define YYINITDEPTH 200
#endif
#ifndef YYMAXDEPTH
# define YYMAXDEPTH 10000
#endif
typedef struct
{
yy_state_t *yyssp;
yysymbol_kind_t yytoken;
} yypcontext_t;
static int
yypcontext_expected_tokens (const yypcontext_t *yyctx,
yysymbol_kind_t yyarg[], int yyargn)
{
int yycount = 0;
int yyn = yypact[+*yyctx->yyssp];
if (!yypact_value_is_default (yyn))
{
int yyxbegin = yyn < 0 ? -yyn : 0;
int yychecklim = YYLAST - yyn + 1;
int yyxend = yychecklim < YYNTOKENS ? yychecklim : YYNTOKENS;
int yyx;
for (yyx = yyxbegin; yyx < yyxend; ++yyx)
if (yycheck[yyx + yyn] == yyx && yyx != YYSYMBOL_YYerror
&& !yytable_value_is_error (yytable[yyx + yyn]))
{
if (!yyarg)
++yycount;
else if (yycount == yyargn)
return 0;
else
yyarg[yycount++] = YY_CAST (yysymbol_kind_t, yyx);
}
}
if (yyarg && yycount == 0 && 0 < yyargn)
yyarg[0] = YYSYMBOL_YYEMPTY;
return yycount;
}
#ifndef yystrlen
# if defined __GLIBC__ && defined _STRING_H
# define yystrlen(S) (YY_CAST (YYPTRDIFF_T, strlen (S)))
# else
static YYPTRDIFF_T
yystrlen (const char *yystr)
{
YYPTRDIFF_T yylen;
for (yylen = 0; yystr[yylen]; yylen++)
continue;
return yylen;
}
# endif
#endif
#ifndef yystpcpy
# if defined __GLIBC__ && defined _STRING_H && defined _GNU_SOURCE
# define yystpcpy stpcpy
# else
static char *
yystpcpy (char *yydest, const char *yysrc)
{
char *yyd = yydest;
const char *yys = yysrc;
while ((*yyd++ = *yys++) != '\0')
continue;
return yyd - 1;
}
# endif
#endif
#ifndef yytnamerr
static YYPTRDIFF_T
yytnamerr (char *yyres, const char *yystr)
{
if (*yystr == '"')
{
YYPTRDIFF_T yyn = 0;
char const *yyp = yystr;
for (;;)
switch (*++yyp)
{
case '\'':
case ',':
goto do_not_strip_quotes;
case '\\':
if (*++yyp != '\\')
goto do_not_strip_quotes;
else
goto append;
append:
default:
if (yyres)
yyres[yyn] = *yyp;
yyn++;
break;
case '"':
if (yyres)
yyres[yyn] = '\0';
return yyn;
}
do_not_strip_quotes: ;
}
if (yyres)
return yystpcpy (yyres, yystr) - yyres;
else
return yystrlen (yystr);
}
#endif
static int
yy_syntax_error_arguments (const yypcontext_t *yyctx,
yysymbol_kind_t yyarg[], int yyargn)
{
int yycount = 0;
if (yyctx->yytoken != YYSYMBOL_YYEMPTY)
{
int yyn;
if (yyarg)
yyarg[yycount] = yyctx->yytoken;
++yycount;
yyn = yypcontext_expected_tokens (yyctx,
yyarg ? yyarg + 1 : yyarg, yyargn - 1);
if (yyn == YYENOMEM)
return YYENOMEM;
else
yycount += yyn;
}
return yycount;
}
static int
yysyntax_error (YYPTRDIFF_T *yymsg_alloc, char **yymsg,
const yypcontext_t *yyctx)
{
enum { YYARGS_MAX = 5 };
const char *yyformat = YY_NULLPTR;
yysymbol_kind_t yyarg[YYARGS_MAX];
YYPTRDIFF_T yysize = 0;
int yycount = yy_syntax_error_arguments (yyctx, yyarg, YYARGS_MAX);
if (yycount == YYENOMEM)
return YYENOMEM;
switch (yycount)
{
#define YYCASE_(N, S) \
case N: \
yyformat = S; \
break
default:
YYCASE_(0, YY_("syntax error"));
YYCASE_(1, YY_("syntax error, unexpected %s"));
YYCASE_(2, YY_("syntax error, unexpected %s, expecting %s"));
YYCASE_(3, YY_("syntax error, unexpected %s, expecting %s or %s"));
YYCASE_(4, YY_("syntax error, unexpected %s, expecting %s or %s or %s"));
YYCASE_(5, YY_("syntax error, unexpected %s, expecting %s or %s or %s or %s"));
#undef YYCASE_
}
yysize = yystrlen (yyformat) - 2 * yycount + 1;
{
int yyi;
for (yyi = 0; yyi < yycount; ++yyi)
{
YYPTRDIFF_T yysize1
= yysize + yytnamerr (YY_NULLPTR, yytname[yyarg[yyi]]);
if (yysize <= yysize1 && yysize1 <= YYSTACK_ALLOC_MAXIMUM)
yysize = yysize1;
else
return YYENOMEM;
}
}
if (*yymsg_alloc < yysize)
{
*yymsg_alloc = 2 * yysize;
if (! (yysize <= *yymsg_alloc
&& *yymsg_alloc <= YYSTACK_ALLOC_MAXIMUM))
*yymsg_alloc = YYSTACK_ALLOC_MAXIMUM;
return -1;
}
{
char *yyp = *yymsg;
int yyi = 0;
while ((*yyp = *yyformat) != '\0')
if (*yyp == '%' && yyformat[1] == 's' && yyi < yycount)
{
yyp += yytnamerr (yyp, yytname[yyarg[yyi++]]);
yyformat += 2;
}
else
{
++yyp;
++yyformat;
}
}
return 0;
}
static void
yydestruct (const char *yymsg,
yysymbol_kind_t yykind, YYSTYPE *yyvaluep, void *scanner, char **errp, struct nl_list_head *root)
{
YY_USE (yyvaluep);
YY_USE (scanner);
YY_USE (errp);
YY_USE (root);
if (!yymsg)
yymsg = "Deleting";
YY_SYMBOL_PRINT (yymsg, yykind, yyvaluep, yylocationp);
YY_IGNORE_MAYBE_UNINITIALIZED_BEGIN
switch (yykind)
{
case YYSYMBOL_STR:
#line 149 "lib/route/cls/ematch_syntax.y"
{ free(((*yyvaluep).s)); NL_DBG(2, "string destructor\n"); }
#line 1301 "lib/route/cls/ematch_syntax.c"
break;
case YYSYMBOL_QUOTED:
#line 151 "lib/route/cls/ematch_syntax.y"
{ free(((*yyvaluep).q).data); NL_DBG(2, "quoted destructor\n"); }
#line 1307 "lib/route/cls/ematch_syntax.c"
break;
case YYSYMBOL_text_from:
#line 150 "lib/route/cls/ematch_syntax.y"
{ rtnl_pktloc_put(((*yyvaluep).loc)); NL_DBG(2, "pktloc destructor\n"); }
#line 1313 "lib/route/cls/ematch_syntax.c"
break;
case YYSYMBOL_text_to:
#line 150 "lib/route/cls/ematch_syntax.y"
{ rtnl_pktloc_put(((*yyvaluep).loc)); NL_DBG(2, "pktloc destructor\n"); }
#line 1319 "lib/route/cls/ematch_syntax.c"
break;
case YYSYMBOL_meta_value:
#line 152 "lib/route/cls/ematch_syntax.y"
{ rtnl_meta_value_put(((*yyvaluep).mv)); NL_DBG(2, "meta value destructor\n"); }
#line 1325 "lib/route/cls/ematch_syntax.c"
break;
case YYSYMBOL_pattern:
#line 151 "lib/route/cls/ematch_syntax.y"
{ free(((*yyvaluep).q).data); NL_DBG(2, "quoted destructor\n"); }
#line 1331 "lib/route/cls/ematch_syntax.c"
break;
case YYSYMBOL_pktloc:
#line 150 "lib/route/cls/ematch_syntax.y"
{ rtnl_pktloc_put(((*yyvaluep).loc)); NL_DBG(2, "pktloc destructor\n"); }
#line 1337 "lib/route/cls/ematch_syntax.c"
break;
default:
break;
}
YY_IGNORE_MAYBE_UNINITIALIZED_END
}
int
yyparse (void *scanner, char **errp, struct nl_list_head *root)
{
int yychar;
YY_INITIAL_VALUE (static YYSTYPE yyval_default;)
YYSTYPE yylval YY_INITIAL_VALUE (= yyval_default);
int yynerrs = 0;
yy_state_fast_t yystate = 0;
int yyerrstatus = 0;
YYPTRDIFF_T yystacksize = YYINITDEPTH;
yy_state_t yyssa[YYINITDEPTH];
yy_state_t *yyss = yyssa;
yy_state_t *yyssp = yyss;
YYSTYPE yyvsa[YYINITDEPTH];
YYSTYPE *yyvs = yyvsa;
YYSTYPE *yyvsp = yyvs;
int yyn;
int yyresult;
yysymbol_kind_t yytoken = YYSYMBOL_YYEMPTY;
YYSTYPE yyval;
char yymsgbuf[128];
char *yymsg = yymsgbuf;
YYPTRDIFF_T yymsg_alloc = sizeof yymsgbuf;
#define YYPOPSTACK(N) (yyvsp -= (N), yyssp -= (N))
int yylen = 0;
YYDPRINTF ((stderr, "Starting parse\n"));
yychar = YYEMPTY;
goto yysetstate;
yynewstate:
yyssp++;
yysetstate:
YYDPRINTF ((stderr, "Entering state %d\n", yystate));
YY_ASSERT (0 <= yystate && yystate < YYNSTATES);
YY_IGNORE_USELESS_CAST_BEGIN
*yyssp = YY_CAST (yy_state_t, yystate);
YY_IGNORE_USELESS_CAST_END
YY_STACK_PRINT (yyss, yyssp);
if (yyss + yystacksize - 1 <= yyssp)
#if !defined yyoverflow && !defined YYSTACK_RELOCATE
YYNOMEM;
#else
{
YYPTRDIFF_T yysize = yyssp - yyss + 1;
# if defined yyoverflow
{
yy_state_t *yyss1 = yyss;
YYSTYPE *yyvs1 = yyvs;
yyoverflow (YY_("memory exhausted"),
&yyss1, yysize * YYSIZEOF (*yyssp),
&yyvs1, yysize * YYSIZEOF (*yyvsp),
&yystacksize);
yyss = yyss1;
yyvs = yyvs1;
}
# else
if (YYMAXDEPTH <= yystacksize)
YYNOMEM;
yystacksize *= 2;
if (YYMAXDEPTH < yystacksize)
yystacksize = YYMAXDEPTH;
{
yy_state_t *yyss1 = yyss;
union yyalloc *yyptr =
YY_CAST (union yyalloc *,
YYSTACK_ALLOC (YY_CAST (YYSIZE_T, YYSTACK_BYTES (yystacksize))));
if (! yyptr)
YYNOMEM;
YYSTACK_RELOCATE (yyss_alloc, yyss);
YYSTACK_RELOCATE (yyvs_alloc, yyvs);
# undef YYSTACK_RELOCATE
if (yyss1 != yyssa)
YYSTACK_FREE (yyss1);
}
# endif
yyssp = yyss + yysize - 1;
yyvsp = yyvs + yysize - 1;
YY_IGNORE_USELESS_CAST_BEGIN
YYDPRINTF ((stderr, "Stack size increased to %ld\n",
YY_CAST (long, yystacksize)));
YY_IGNORE_USELESS_CAST_END
if (yyss + yystacksize - 1 <= yyssp)
YYABORT;
}
#endif
if (yystate == YYFINAL)
YYACCEPT;
goto yybackup;
yybackup:
yyn = yypact[yystate];
if (yypact_value_is_default (yyn))
goto yydefault;
if (yychar == YYEMPTY)
{
YYDPRINTF ((stderr, "Reading a token\n"));
yychar = yylex (&yylval, scanner);
}
if (yychar <= YYEOF)
{
yychar = YYEOF;
yytoken = YYSYMBOL_YYEOF;
YYDPRINTF ((stderr, "Now at end of input.\n"));
}
else if (yychar == YYerror)
{
yychar = YYUNDEF;
yytoken = YYSYMBOL_YYerror;
goto yyerrlab1;
}
else
{
yytoken = YYTRANSLATE (yychar);
YY_SYMBOL_PRINT ("Next token is", yytoken, &yylval, &yylloc);
}
yyn += yytoken;
if (yyn < 0 || YYLAST < yyn || yycheck[yyn] != yytoken)
goto yydefault;
yyn = yytable[yyn];
if (yyn <= 0)
{
if (yytable_value_is_error (yyn))
goto yyerrlab;
yyn = -yyn;
goto yyreduce;
}
if (yyerrstatus)
yyerrstatus--;
YY_SYMBOL_PRINT ("Shifting", yytoken, &yylval, &yylloc);
yystate = yyn;
YY_IGNORE_MAYBE_UNINITIALIZED_BEGIN
*++yyvsp = yylval;
YY_IGNORE_MAYBE_UNINITIALIZED_END
yychar = YYEMPTY;
goto yynewstate;
yydefault:
yyn = yydefact[yystate];
if (yyn == 0)
goto yyerrlab;
goto yyreduce;
yyreduce:
yylen = yyr2[yyn];
yyval = yyvsp[1-yylen];
YY_REDUCE_PRINT (yyn);
switch (yyn)
{
case 3:
#line 161 "lib/route/cls/ematch_syntax.y"
{
nl_list_add_tail(root, &(yyvsp[0].e)->e_list);
}
#line 1618 "lib/route/cls/ematch_syntax.c"
break;
case 4:
#line 168 "lib/route/cls/ematch_syntax.y"
{
(yyval.e) = (yyvsp[0].e);
}
#line 1626 "lib/route/cls/ematch_syntax.c"
break;
case 5:
#line 172 "lib/route/cls/ematch_syntax.y"
{
rtnl_ematch_set_flags((yyvsp[-2].e), (yyvsp[-1].i));


nl_list_add_tail(&(yyvsp[-2].e)->e_list, &(yyvsp[0].e)->e_list);

(yyval.e) = (yyvsp[-2].e);
}
#line 1639 "lib/route/cls/ematch_syntax.c"
break;
case 6:
#line 184 "lib/route/cls/ematch_syntax.y"
{
rtnl_ematch_set_flags((yyvsp[0].e), TCF_EM_INVERT);
(yyval.e) = (yyvsp[0].e);
}
#line 1648 "lib/route/cls/ematch_syntax.c"
break;
case 7:
#line 189 "lib/route/cls/ematch_syntax.y"
{
(yyval.e) = (yyvsp[0].e);
}
#line 1656 "lib/route/cls/ematch_syntax.c"
break;
case 8:
#line 197 "lib/route/cls/ematch_syntax.y"
{
struct rtnl_ematch *e;

if (!(e = rtnl_ematch_alloc())) {
*errp = strdup("Unable to allocate ematch object");
YYABORT;
}

if (rtnl_ematch_set_kind(e, TCF_EM_CMP) < 0)
BUG();

rtnl_ematch_cmp_set(e, &(yyvsp[0].cmp));
(yyval.e) = e;
}
#line 1675 "lib/route/cls/ematch_syntax.c"
break;
case 9:
#line 212 "lib/route/cls/ematch_syntax.y"
{
struct rtnl_ematch *e;

if (!(e = rtnl_ematch_alloc())) {
*errp = strdup("Unable to allocate ematch object");
YYABORT;
}

if (rtnl_ematch_set_kind(e, TCF_EM_NBYTE) < 0)
BUG();

rtnl_ematch_nbyte_set_offset(e, (yyvsp[-3].loc)->layer, (yyvsp[-3].loc)->offset);
rtnl_pktloc_put((yyvsp[-3].loc));
rtnl_ematch_nbyte_set_pattern(e, (uint8_t *) (yyvsp[-1].q).data, (yyvsp[-1].q).index);

(yyval.e) = e;
}
#line 1697 "lib/route/cls/ematch_syntax.c"
break;
case 10:
#line 230 "lib/route/cls/ematch_syntax.y"
{
struct rtnl_ematch *e;

if (!(e = rtnl_ematch_alloc())) {
*errp = strdup("Unable to allocate ematch object");
YYABORT;
}

if (rtnl_ematch_set_kind(e, TCF_EM_TEXT) < 0)
BUG();

rtnl_ematch_text_set_algo(e, (yyvsp[-4].s));
rtnl_ematch_text_set_pattern(e, (yyvsp[-3].q).data, (yyvsp[-3].q).index);

if ((yyvsp[-2].loc)) {
rtnl_ematch_text_set_from(e, (yyvsp[-2].loc)->layer, (yyvsp[-2].loc)->offset);
rtnl_pktloc_put((yyvsp[-2].loc));
}

if ((yyvsp[-1].loc)) {
rtnl_ematch_text_set_to(e, (yyvsp[-1].loc)->layer, (yyvsp[-1].loc)->offset);
rtnl_pktloc_put((yyvsp[-1].loc));
}

(yyval.e) = e;
}
#line 1728 "lib/route/cls/ematch_syntax.c"
break;
case 11:
#line 257 "lib/route/cls/ematch_syntax.y"
{
struct rtnl_ematch *e;

if (!(e = rtnl_ematch_alloc())) {
*errp = strdup("Unable to allocate ematch object");
YYABORT;
}

if (rtnl_ematch_set_kind(e, TCF_EM_META) < 0)
BUG();

rtnl_ematch_meta_set_lvalue(e, (yyvsp[-3].mv));
rtnl_ematch_meta_set_rvalue(e, (yyvsp[-1].mv));
rtnl_ematch_meta_set_operand(e, (yyvsp[-2].i));

(yyval.e) = e;
}
#line 1750 "lib/route/cls/ematch_syntax.c"
break;
case 12:
#line 276 "lib/route/cls/ematch_syntax.y"
{
struct rtnl_ematch *e;

if (!(e = rtnl_ematch_alloc())) {
*errp = strdup("Unable to allocate ematch object");
YYABORT;
}

if (rtnl_ematch_set_kind(e, TCF_EM_CONTAINER) < 0)
BUG();


nl_list_add_tail(&e->e_childs, &(yyvsp[-1].e)->e_list);

(yyval.e) = e;
}
#line 1771 "lib/route/cls/ematch_syntax.c"
break;
case 13:
#line 304 "lib/route/cls/ematch_syntax.y"
{ (yyval.cmp) = (yyvsp[-1].cmp); }
#line 1777 "lib/route/cls/ematch_syntax.c"
break;
case 14:
#line 306 "lib/route/cls/ematch_syntax.y"
{ (yyval.cmp) = (yyvsp[0].cmp); }
#line 1783 "lib/route/cls/ematch_syntax.c"
break;
case 15:
#line 311 "lib/route/cls/ematch_syntax.y"
{
if ((yyvsp[-2].loc)->align == TCF_EM_ALIGN_U16 ||
(yyvsp[-2].loc)->align == TCF_EM_ALIGN_U32)
(yyval.cmp).flags = TCF_EM_CMP_TRANS;

memset(&(yyval.cmp), 0, sizeof((yyval.cmp)));

(yyval.cmp).mask = (yyvsp[-2].loc)->mask;
(yyval.cmp).off = (yyvsp[-2].loc)->offset;
(yyval.cmp).align = (yyvsp[-2].loc)->align;
(yyval.cmp).layer = (yyvsp[-2].loc)->layer;
(yyval.cmp).opnd = (yyvsp[-1].i);
(yyval.cmp).val = (yyvsp[0].i);

rtnl_pktloc_put((yyvsp[-2].loc));
}
#line 1804 "lib/route/cls/ematch_syntax.c"
break;
case 16:
#line 331 "lib/route/cls/ematch_syntax.y"
{ (yyval.loc) = NULL; }
#line 1810 "lib/route/cls/ematch_syntax.c"
break;
case 17:
#line 333 "lib/route/cls/ematch_syntax.y"
{ (yyval.loc) = (yyvsp[0].loc); }
#line 1816 "lib/route/cls/ematch_syntax.c"
break;
case 18:
#line 338 "lib/route/cls/ematch_syntax.y"
{ (yyval.loc) = NULL; }
#line 1822 "lib/route/cls/ematch_syntax.c"
break;
case 19:
#line 340 "lib/route/cls/ematch_syntax.y"
{ (yyval.loc) = (yyvsp[0].loc); }
#line 1828 "lib/route/cls/ematch_syntax.c"
break;
case 20:
#line 345 "lib/route/cls/ematch_syntax.y"
{ (yyval.mv) = rtnl_meta_value_alloc_var((yyvsp[0].q).data, (yyvsp[0].q).len); }
#line 1834 "lib/route/cls/ematch_syntax.c"
break;
case 21:
#line 347 "lib/route/cls/ematch_syntax.y"
{ (yyval.mv) = rtnl_meta_value_alloc_int((yyvsp[0].i)); }
#line 1840 "lib/route/cls/ematch_syntax.c"
break;
case 22:
#line 349 "lib/route/cls/ematch_syntax.y"
{ (yyval.mv) = META_ALLOC(META_INT, (yyvsp[-2].i), (yyvsp[-1].i), (yyvsp[0].i64)); }
#line 1846 "lib/route/cls/ematch_syntax.c"
break;
case 23:
#line 351 "lib/route/cls/ematch_syntax.y"
{ (yyval.mv) = META_ALLOC(META_VAR, (yyvsp[-1].i), (yyvsp[0].i), 0); }
#line 1852 "lib/route/cls/ematch_syntax.c"
break;
case 24:
#line 355 "lib/route/cls/ematch_syntax.y"
{ (yyval.i) = META_ID(RANDOM); }
#line 1858 "lib/route/cls/ematch_syntax.c"
break;
case 25:
#line 356 "lib/route/cls/ematch_syntax.y"
{ (yyval.i) = META_ID(LOADAVG_0); }
#line 1864 "lib/route/cls/ematch_syntax.c"
break;
case 26:
#line 357 "lib/route/cls/ematch_syntax.y"
{ (yyval.i) = META_ID(LOADAVG_1); }
#line 1870 "lib/route/cls/ematch_syntax.c"
break;
case 27:
#line 358 "lib/route/cls/ematch_syntax.y"
{ (yyval.i) = META_ID(LOADAVG_2); }
#line 1876 "lib/route/cls/ematch_syntax.c"
break;
case 28:
#line 359 "lib/route/cls/ematch_syntax.y"
{ (yyval.i) = META_ID(DEV); }
#line 1882 "lib/route/cls/ematch_syntax.c"
break;
case 29:
#line 360 "lib/route/cls/ematch_syntax.y"
{ (yyval.i) = META_ID(PRIORITY); }
#line 1888 "lib/route/cls/ematch_syntax.c"
break;
case 30:
#line 361 "lib/route/cls/ematch_syntax.y"
{ (yyval.i) = META_ID(PROTOCOL); }
#line 1894 "lib/route/cls/ematch_syntax.c"
break;
case 31:
#line 362 "lib/route/cls/ematch_syntax.y"
{ (yyval.i) = META_ID(PKTTYPE); }
#line 1900 "lib/route/cls/ematch_syntax.c"
break;
case 32:
#line 363 "lib/route/cls/ematch_syntax.y"
{ (yyval.i) = META_ID(PKTLEN); }
#line 1906 "lib/route/cls/ematch_syntax.c"
break;
case 33:
#line 364 "lib/route/cls/ematch_syntax.y"
{ (yyval.i) = META_ID(DATALEN); }
#line 1912 "lib/route/cls/ematch_syntax.c"
break;
case 34:
#line 365 "lib/route/cls/ematch_syntax.y"
{ (yyval.i) = META_ID(MACLEN); }
#line 1918 "lib/route/cls/ematch_syntax.c"
break;
case 35:
#line 366 "lib/route/cls/ematch_syntax.y"
{ (yyval.i) = META_ID(NFMARK); }
#line 1924 "lib/route/cls/ematch_syntax.c"
break;
case 36:
#line 367 "lib/route/cls/ematch_syntax.y"
{ (yyval.i) = META_ID(TCINDEX); }
#line 1930 "lib/route/cls/ematch_syntax.c"
break;
case 37:
#line 368 "lib/route/cls/ematch_syntax.y"
{ (yyval.i) = META_ID(RTCLASSID); }
#line 1936 "lib/route/cls/ematch_syntax.c"
break;
case 38:
#line 369 "lib/route/cls/ematch_syntax.y"
{ (yyval.i) = META_ID(RTIIF); }
#line 1942 "lib/route/cls/ematch_syntax.c"
break;
case 39:
#line 370 "lib/route/cls/ematch_syntax.y"
{ (yyval.i) = META_ID(SK_FAMILY); }
#line 1948 "lib/route/cls/ematch_syntax.c"
break;
case 40:
#line 371 "lib/route/cls/ematch_syntax.y"
{ (yyval.i) = META_ID(SK_STATE); }
#line 1954 "lib/route/cls/ematch_syntax.c"
break;
case 41:
#line 372 "lib/route/cls/ematch_syntax.y"
{ (yyval.i) = META_ID(SK_REUSE); }
#line 1960 "lib/route/cls/ematch_syntax.c"
break;
case 42:
#line 373 "lib/route/cls/ematch_syntax.y"
{ (yyval.i) = META_ID(SK_REFCNT); }
#line 1966 "lib/route/cls/ematch_syntax.c"
break;
case 43:
#line 374 "lib/route/cls/ematch_syntax.y"
{ (yyval.i) = META_ID(SK_RCVBUF); }
#line 1972 "lib/route/cls/ematch_syntax.c"
break;
case 44:
#line 375 "lib/route/cls/ematch_syntax.y"
{ (yyval.i) = META_ID(SK_SNDBUF); }
#line 1978 "lib/route/cls/ematch_syntax.c"
break;
case 45:
#line 376 "lib/route/cls/ematch_syntax.y"
{ (yyval.i) = META_ID(SK_SHUTDOWN); }
#line 1984 "lib/route/cls/ematch_syntax.c"
break;
case 46:
#line 377 "lib/route/cls/ematch_syntax.y"
{ (yyval.i) = META_ID(SK_PROTO); }
#line 1990 "lib/route/cls/ematch_syntax.c"
break;
case 47:
#line 378 "lib/route/cls/ematch_syntax.y"
{ (yyval.i) = META_ID(SK_TYPE); }
#line 1996 "lib/route/cls/ematch_syntax.c"
break;
case 48:
#line 379 "lib/route/cls/ematch_syntax.y"
{ (yyval.i) = META_ID(SK_RMEM_ALLOC); }
#line 2002 "lib/route/cls/ematch_syntax.c"
break;
case 49:
#line 380 "lib/route/cls/ematch_syntax.y"
{ (yyval.i) = META_ID(SK_WMEM_ALLOC); }
#line 2008 "lib/route/cls/ematch_syntax.c"
break;
case 50:
#line 381 "lib/route/cls/ematch_syntax.y"
{ (yyval.i) = META_ID(SK_WMEM_QUEUED); }
#line 2014 "lib/route/cls/ematch_syntax.c"
break;
case 51:
#line 382 "lib/route/cls/ematch_syntax.y"
{ (yyval.i) = META_ID(SK_RCV_QLEN); }
#line 2020 "lib/route/cls/ematch_syntax.c"
break;
case 52:
#line 383 "lib/route/cls/ematch_syntax.y"
{ (yyval.i) = META_ID(SK_SND_QLEN); }
#line 2026 "lib/route/cls/ematch_syntax.c"
break;
case 53:
#line 384 "lib/route/cls/ematch_syntax.y"
{ (yyval.i) = META_ID(SK_ERR_QLEN); }
#line 2032 "lib/route/cls/ematch_syntax.c"
break;
case 54:
#line 385 "lib/route/cls/ematch_syntax.y"
{ (yyval.i) = META_ID(SK_FORWARD_ALLOCS); }
#line 2038 "lib/route/cls/ematch_syntax.c"
break;
case 55:
#line 386 "lib/route/cls/ematch_syntax.y"
{ (yyval.i) = META_ID(SK_ALLOCS); }
#line 2044 "lib/route/cls/ematch_syntax.c"
break;
case 56:
#line 387 "lib/route/cls/ematch_syntax.y"
{ (yyval.i) = __TCF_META_ID_SK_ROUTE_CAPS; }
#line 2050 "lib/route/cls/ematch_syntax.c"
break;
case 57:
#line 388 "lib/route/cls/ematch_syntax.y"
{ (yyval.i) = META_ID(SK_HASH); }
#line 2056 "lib/route/cls/ematch_syntax.c"
break;
case 58:
#line 389 "lib/route/cls/ematch_syntax.y"
{ (yyval.i) = META_ID(SK_LINGERTIME); }
#line 2062 "lib/route/cls/ematch_syntax.c"
break;
case 59:
#line 390 "lib/route/cls/ematch_syntax.y"
{ (yyval.i) = META_ID(SK_ACK_BACKLOG); }
#line 2068 "lib/route/cls/ematch_syntax.c"
break;
case 60:
#line 391 "lib/route/cls/ematch_syntax.y"
{ (yyval.i) = META_ID(SK_MAX_ACK_BACKLOG); }
#line 2074 "lib/route/cls/ematch_syntax.c"
break;
case 61:
#line 392 "lib/route/cls/ematch_syntax.y"
{ (yyval.i) = META_ID(SK_PRIO); }
#line 2080 "lib/route/cls/ematch_syntax.c"
break;
case 62:
#line 393 "lib/route/cls/ematch_syntax.y"
{ (yyval.i) = META_ID(SK_RCVLOWAT); }
#line 2086 "lib/route/cls/ematch_syntax.c"
break;
case 63:
#line 394 "lib/route/cls/ematch_syntax.y"
{ (yyval.i) = META_ID(SK_RCVTIMEO); }
#line 2092 "lib/route/cls/ematch_syntax.c"
break;
case 64:
#line 395 "lib/route/cls/ematch_syntax.y"
{ (yyval.i) = META_ID(SK_SNDTIMEO); }
#line 2098 "lib/route/cls/ematch_syntax.c"
break;
case 65:
#line 396 "lib/route/cls/ematch_syntax.y"
{ (yyval.i) = META_ID(SK_SENDMSG_OFF); }
#line 2104 "lib/route/cls/ematch_syntax.c"
break;
case 66:
#line 397 "lib/route/cls/ematch_syntax.y"
{ (yyval.i) = META_ID(SK_WRITE_PENDING); }
#line 2110 "lib/route/cls/ematch_syntax.c"
break;
case 67:
#line 398 "lib/route/cls/ematch_syntax.y"
{ (yyval.i) = META_ID(VLAN_TAG); }
#line 2116 "lib/route/cls/ematch_syntax.c"
break;
case 68:
#line 399 "lib/route/cls/ematch_syntax.y"
{ (yyval.i) = META_ID(RXHASH); }
#line 2122 "lib/route/cls/ematch_syntax.c"
break;
case 69:
#line 403 "lib/route/cls/ematch_syntax.y"
{ (yyval.i) = META_ID(DEV); }
#line 2128 "lib/route/cls/ematch_syntax.c"
break;
case 70:
#line 404 "lib/route/cls/ematch_syntax.y"
{ (yyval.i) = META_ID(SK_BOUND_IF); }
#line 2134 "lib/route/cls/ematch_syntax.c"
break;
case 71:
#line 412 "lib/route/cls/ematch_syntax.y"
{
(yyval.q) = (yyvsp[0].q);
}
#line 2142 "lib/route/cls/ematch_syntax.c"
break;
case 72:
#line 416 "lib/route/cls/ematch_syntax.y"
{
struct nl_addr *addr;

if (nl_addr_parse((yyvsp[0].s), AF_UNSPEC, &addr) == 0) {
(yyval.q).len = nl_addr_get_len(addr);

(yyval.q).index = _NL_MIN((yyval.q).len, nl_addr_get_prefixlen(addr)/8);

if (!((yyval.q).data = calloc(1, (yyval.q).len))) {
nl_addr_put(addr);
YYABORT;
}

memcpy((yyval.q).data, nl_addr_get_binary_addr(addr), (yyval.q).len);
nl_addr_put(addr);
} else {
if (asprintf(errp, "invalid pattern \"%s\"", (yyvsp[0].s)) == -1)
*errp = NULL;
YYABORT;
}
}
#line 2168 "lib/route/cls/ematch_syntax.c"
break;
case 73:
#line 445 "lib/route/cls/ematch_syntax.y"
{
struct rtnl_pktloc *loc;

if (rtnl_pktloc_lookup((yyvsp[0].s), &loc) < 0) {
if (asprintf(errp, "Packet location \"%s\" not found", (yyvsp[0].s)) == -1)
*errp = NULL;
YYABORT;
}

(yyval.loc) = loc;
}
#line 2184 "lib/route/cls/ematch_syntax.c"
break;
case 74:
#line 458 "lib/route/cls/ematch_syntax.y"
{
struct rtnl_pktloc *loc;

if ((yyvsp[0].i64) && (!(yyvsp[-4].i) || (yyvsp[-4].i) > TCF_EM_ALIGN_U32)) {
*errp = strdup("mask only allowed for alignments u8|u16|u32");
YYABORT;
}

if (!(loc = rtnl_pktloc_alloc())) {
*errp = strdup("Unable to allocate packet location object");
YYABORT;
}

loc->name = strdup("<USER-DEFINED>");
loc->align = (yyvsp[-4].i);
loc->layer = (yyvsp[-3].i);
loc->offset = (yyvsp[-1].i);
loc->mask = (yyvsp[0].i64);

(yyval.loc) = loc;
}
#line 2210 "lib/route/cls/ematch_syntax.c"
break;
case 75:
#line 483 "lib/route/cls/ematch_syntax.y"
{ (yyval.i) = 0; }
#line 2216 "lib/route/cls/ematch_syntax.c"
break;
case 76:
#line 485 "lib/route/cls/ematch_syntax.y"
{ (yyval.i) = (yyvsp[-1].i); }
#line 2222 "lib/route/cls/ematch_syntax.c"
break;
case 77:
#line 487 "lib/route/cls/ematch_syntax.y"
{ (yyval.i) = (yyvsp[-1].i); }
#line 2228 "lib/route/cls/ematch_syntax.c"
break;
case 78:
#line 492 "lib/route/cls/ematch_syntax.y"
{ (yyval.i64) = 0; }
#line 2234 "lib/route/cls/ematch_syntax.c"
break;
case 79:
#line 494 "lib/route/cls/ematch_syntax.y"
{ (yyval.i64) = (yyvsp[0].i); }
#line 2240 "lib/route/cls/ematch_syntax.c"
break;
case 80:
#line 499 "lib/route/cls/ematch_syntax.y"
{ (yyval.i) = 0; }
#line 2246 "lib/route/cls/ematch_syntax.c"
break;
case 81:
#line 501 "lib/route/cls/ematch_syntax.y"
{ (yyval.i) = (yyvsp[0].i); }
#line 2252 "lib/route/cls/ematch_syntax.c"
break;
case 82:
#line 506 "lib/route/cls/ematch_syntax.y"
{ (yyval.i) = TCF_EM_OPND_EQ; }
#line 2258 "lib/route/cls/ematch_syntax.c"
break;
case 83:
#line 508 "lib/route/cls/ematch_syntax.y"
{ (yyval.i) = TCF_EM_OPND_GT; }
#line 2264 "lib/route/cls/ematch_syntax.c"
break;
case 84:
#line 510 "lib/route/cls/ematch_syntax.y"
{ (yyval.i) = TCF_EM_OPND_LT; }
#line 2270 "lib/route/cls/ematch_syntax.c"
break;
#line 2274 "lib/route/cls/ematch_syntax.c"
default: break;
}
YY_SYMBOL_PRINT ("-> $$ =", YY_CAST (yysymbol_kind_t, yyr1[yyn]), &yyval, &yyloc);
YYPOPSTACK (yylen);
yylen = 0;
*++yyvsp = yyval;
{
const int yylhs = yyr1[yyn] - YYNTOKENS;
const int yyi = yypgoto[yylhs] + *yyssp;
yystate = (0 <= yyi && yyi <= YYLAST && yycheck[yyi] == *yyssp
? yytable[yyi]
: yydefgoto[yylhs]);
}
goto yynewstate;
yyerrlab:
yytoken = yychar == YYEMPTY ? YYSYMBOL_YYEMPTY : YYTRANSLATE (yychar);
if (!yyerrstatus)
{
++yynerrs;
{
yypcontext_t yyctx
= {yyssp, yytoken};
char const *yymsgp = YY_("syntax error");
int yysyntax_error_status;
yysyntax_error_status = yysyntax_error (&yymsg_alloc, &yymsg, &yyctx);
if (yysyntax_error_status == 0)
yymsgp = yymsg;
else if (yysyntax_error_status == -1)
{
if (yymsg != yymsgbuf)
YYSTACK_FREE (yymsg);
yymsg = YY_CAST (char *,
YYSTACK_ALLOC (YY_CAST (YYSIZE_T, yymsg_alloc)));
if (yymsg)
{
yysyntax_error_status
= yysyntax_error (&yymsg_alloc, &yymsg, &yyctx);
yymsgp = yymsg;
}
else
{
yymsg = yymsgbuf;
yymsg_alloc = sizeof yymsgbuf;
yysyntax_error_status = YYENOMEM;
}
}
yyerror (scanner, errp, root, yymsgp);
if (yysyntax_error_status == YYENOMEM)
YYNOMEM;
}
}
if (yyerrstatus == 3)
{
if (yychar <= YYEOF)
{
if (yychar == YYEOF)
YYABORT;
}
else
{
yydestruct ("Error: discarding",
yytoken, &yylval, scanner, errp, root);
yychar = YYEMPTY;
}
}
goto yyerrlab1;
yyerrorlab:
if (0)
YYERROR;
++yynerrs;
YYPOPSTACK (yylen);
yylen = 0;
YY_STACK_PRINT (yyss, yyssp);
yystate = *yyssp;
goto yyerrlab1;
yyerrlab1:
yyerrstatus = 3;
for (;;)
{
yyn = yypact[yystate];
if (!yypact_value_is_default (yyn))
{
yyn += YYSYMBOL_YYerror;
if (0 <= yyn && yyn <= YYLAST && yycheck[yyn] == YYSYMBOL_YYerror)
{
yyn = yytable[yyn];
if (0 < yyn)
break;
}
}
if (yyssp == yyss)
YYABORT;
yydestruct ("Error: popping",
YY_ACCESSING_SYMBOL (yystate), yyvsp, scanner, errp, root);
YYPOPSTACK (1);
yystate = *yyssp;
YY_STACK_PRINT (yyss, yyssp);
}
YY_IGNORE_MAYBE_UNINITIALIZED_BEGIN
*++yyvsp = yylval;
YY_IGNORE_MAYBE_UNINITIALIZED_END
YY_SYMBOL_PRINT ("Shifting", YY_ACCESSING_SYMBOL (yyn), yyvsp, yylsp);
yystate = yyn;
goto yynewstate;
yyacceptlab:
yyresult = 0;
goto yyreturnlab;
yyabortlab:
yyresult = 1;
goto yyreturnlab;
yyexhaustedlab:
yyerror (scanner, errp, root, YY_("memory exhausted"));
yyresult = 2;
goto yyreturnlab;
yyreturnlab:
if (yychar != YYEMPTY)
{
yytoken = YYTRANSLATE (yychar);
yydestruct ("Cleanup: discarding lookahead",
yytoken, &yylval, scanner, errp, root);
}
YYPOPSTACK (yylen);
YY_STACK_PRINT (yyss, yyssp);
while (yyssp != yyss)
{
yydestruct ("Cleanup: popping",
YY_ACCESSING_SYMBOL (+*yyssp), yyvsp, scanner, errp, root);
YYPOPSTACK (1);
}
#ifndef yyoverflow
if (yyss != yyssa)
YYSTACK_FREE (yyss);
#endif
if (yymsg != yymsgbuf)
YYSTACK_FREE (yymsg);
return yyresult;
}
]====],
            ["mcpp_generated/parsers/route/cls/ematch_syntax.h"] =
[====[
/* Bison interface for Yacc-like parsers in C

   Copyright (C) 1984, 1989-1990, 2000-2015, 2018-2021 Free Software Foundation,
   Inc.

   This program is free software: you can redistribute it and/or modify
   it under the terms of the GNU General Public License as published by
   the Free Software Foundation, either version 3 of the License, or
   (at your option) any later version.

   This program is distributed in the hope that it will be useful,
   but WITHOUT ANY WARRANTY; without even the implied warranty of
   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
   GNU General Public License for more details.

   You should have received a copy of the GNU General Public License
   along with this program.  If not, see <https://www.gnu.org/licenses/>.  */
#ifndef YY_EMATCH_LIB_ROUTE_CLS_EMATCH_SYNTAX_H_INCLUDED
# define YY_EMATCH_LIB_ROUTE_CLS_EMATCH_SYNTAX_H_INCLUDED
#ifndef YYDEBUG
# define YYDEBUG 0
#endif
#if YYDEBUG
extern int ematch_debug;
#endif
#line 29 "lib/route/cls/ematch_syntax.y"


struct ematch_quoted {
char * data;
size_t len;
int index;
};


#line 59 "lib/route/cls/ematch_syntax.h"
#ifndef YYTOKENTYPE
# define YYTOKENTYPE
enum yytokentype
{
YYEMPTY = -2,
YYEOF = 0,
YYerror = 256,
YYUNDEF = 257,
ERROR = 258,
LOGIC = 259,
NOT = 260,
OPERAND = 261,
NUMBER = 262,
ALIGN = 263,
LAYER = 264,
KW_OPEN = 265,
KW_CLOSE = 266,
KW_PLUS = 267,
KW_MASK = 268,
KW_SHIFT = 269,
KW_AT = 270,
EMATCH_CMP = 271,
EMATCH_NBYTE = 272,
EMATCH_TEXT = 273,
EMATCH_META = 274,
KW_EQ = 275,
KW_GT = 276,
KW_LT = 277,
KW_FROM = 278,
KW_TO = 279,
META_RANDOM = 280,
META_LOADAVG_0 = 281,
META_LOADAVG_1 = 282,
META_LOADAVG_2 = 283,
META_DEV = 284,
META_PRIO = 285,
META_PROTO = 286,
META_PKTTYPE = 287,
META_PKTLEN = 288,
META_DATALEN = 289,
META_MACLEN = 290,
META_MARK = 291,
META_TCINDEX = 292,
META_RTCLASSID = 293,
META_RTIIF = 294,
META_SK_FAMILY = 295,
META_SK_STATE = 296,
META_SK_REUSE = 297,
META_SK_REFCNT = 298,
META_SK_RCVBUF = 299,
META_SK_SNDBUF = 300,
META_SK_SHUTDOWN = 301,
META_SK_PROTO = 302,
META_SK_TYPE = 303,
META_SK_RMEM_ALLOC = 304,
META_SK_WMEM_ALLOC = 305,
META_SK_WMEM_QUEUED = 306,
META_SK_RCV_QLEN = 307,
META_SK_SND_QLEN = 308,
META_SK_ERR_QLEN = 309,
META_SK_FORWARD_ALLOCS = 310,
META_SK_ALLOCS = 311,
META_SK_ROUTE_CAPS = 312,
META_SK_HASH = 313,
META_SK_LINGERTIME = 314,
META_SK_ACK_BACKLOG = 315,
META_SK_MAX_ACK_BACKLOG = 316,
META_SK_PRIO = 317,
META_SK_RCVLOWAT = 318,
META_SK_RCVTIMEO = 319,
META_SK_SNDTIMEO = 320,
META_SK_SENDMSG_OFF = 321,
META_SK_WRITE_PENDING = 322,
META_VLAN = 323,
META_RXHASH = 324,
META_DEVNAME = 325,
META_SK_BOUND_IF = 326,
STR = 327,
QUOTED = 328
};
typedef enum yytokentype yytoken_kind_t;
#endif
#if ! defined YYSTYPE && ! defined YYSTYPE_IS_DECLARED
union YYSTYPE
{
#line 48 "lib/route/cls/ematch_syntax.y"

struct tcf_em_cmp cmp;
struct ematch_quoted q;
struct rtnl_ematch * e;
struct rtnl_pktloc * loc;
struct rtnl_meta_value *mv;
uint32_t i;
uint64_t i64;
char * s;

#line 160 "lib/route/cls/ematch_syntax.h"
};
typedef union YYSTYPE YYSTYPE;
# define YYSTYPE_IS_TRIVIAL 1
# define YYSTYPE_IS_DECLARED 1
#endif
int ematch_parse (void *scanner, char **errp, struct nl_list_head *root);
#endif
]====],
        },
        -- A consumer sees include/ (<netlink/...>) alone.
        include_dirs         = {
            "*/include",
            "*/include/linux-private",
            "*/third_party/c-list/src",
            "*/lib/route",
            "mcpp_generated/private",
            "mcpp_generated/parsers/route",
            "mcpp_generated/parsers/route/cls",
        },
        private_include_dirs = {
            "*/include/linux-private",
            "*/third_party/c-list/src",
            "*/lib/route",
            "mcpp_generated/private",
            "mcpp_generated/parsers/route",
            "mcpp_generated/parsers/route/cls",
        },
        sources       = {
            "*/lib/addr.c",
            "*/lib/attr.c",
            "*/lib/cache.c",
            "*/lib/cache_mngr.c",
            "*/lib/cache_mngt.c",
            "*/lib/data.c",
            "*/lib/error.c",
            "*/lib/handlers.c",
            "*/lib/hash.c",
            "*/lib/hashtable.c",
            "*/lib/mpls.c",
            "*/lib/msg.c",
            "*/lib/nl.c",
            "*/lib/object.c",
            "*/lib/socket.c",
            "*/lib/utils.c",
            "*/lib/version.c",
            "*/lib/fib_lookup/lookup.c",
            "*/lib/fib_lookup/request.c",
            "*/lib/route/act.c",
            "*/lib/route/act/gact.c",
            "*/lib/route/act/mirred.c",
            "*/lib/route/act/nat.c",
            "*/lib/route/act/skbedit.c",
            "*/lib/route/act/vlan.c",
            "*/lib/route/addr.c",
            "*/lib/route/class.c",
            "*/lib/route/classid.c",
            "*/lib/route/cls.c",
            "*/lib/route/cls/basic.c",
            "*/lib/route/cls/cgroup.c",
            "*/lib/route/cls/ematch.c",
            "*/lib/route/cls/ematch/cmp.c",
            "*/lib/route/cls/ematch/container.c",
            "*/lib/route/cls/ematch/meta.c",
            "*/lib/route/cls/ematch/nbyte.c",
            "*/lib/route/cls/ematch/text.c",
            "*/lib/route/cls/flower.c",
            "*/lib/route/cls/fw.c",
            "*/lib/route/cls/mall.c",
            "*/lib/route/cls/police.c",
            "*/lib/route/cls/u32.c",
            "*/lib/route/link.c",
            "*/lib/route/link/api.c",
            "*/lib/route/link/bonding.c",
            "*/lib/route/link/bridge.c",
            "*/lib/route/link/bridge_info.c",
            "*/lib/route/link/can.c",
            "*/lib/route/link/dummy.c",
            "*/lib/route/link/geneve.c",
            "*/lib/route/link/ifb.c",
            "*/lib/route/link/inet.c",
            "*/lib/route/link/inet6.c",
            "*/lib/route/link/ip6gre.c",
            "*/lib/route/link/ip6tnl.c",
            "*/lib/route/link/ip6vti.c",
            "*/lib/route/link/ipgre.c",
            "*/lib/route/link/ipip.c",
            "*/lib/route/link/ipvlan.c",
            "*/lib/route/link/ipvti.c",
            "*/lib/route/link/macsec.c",
            "*/lib/route/link/macvlan.c",
            "*/lib/route/link/ppp.c",
            "*/lib/route/link/sit.c",
            "*/lib/route/link/sriov.c",
            "*/lib/route/link/team.c",
            "*/lib/route/link/veth.c",
            "*/lib/route/link/vlan.c",
            "*/lib/route/link/vrf.c",
            "*/lib/route/link/vxlan.c",
            "*/lib/route/link/xfrmi.c",
            "*/lib/route/mdb.c",
            "*/lib/route/neigh.c",
            "*/lib/route/neightbl.c",
            "*/lib/route/netconf.c",
            "*/lib/route/nexthop.c",
            "*/lib/route/nexthop_encap.c",
            "*/lib/route/nh.c",
            "*/lib/route/nh_encap_ila.c",
            "*/lib/route/nh_encap_ip.c",
            "*/lib/route/nh_encap_ip6.c",
            "*/lib/route/nh_encap_mpls.c",
            "*/lib/route/pktloc.c",
            "*/lib/route/qdisc.c",
            "*/lib/route/qdisc/blackhole.c",
            "*/lib/route/qdisc/cbq.c",
            "*/lib/route/qdisc/dsmark.c",
            "*/lib/route/qdisc/fifo.c",
            "*/lib/route/qdisc/fq_codel.c",
            "*/lib/route/qdisc/hfsc.c",
            "*/lib/route/qdisc/htb.c",
            "*/lib/route/qdisc/ingress.c",
            "*/lib/route/qdisc/mqprio.c",
            "*/lib/route/qdisc/netem.c",
            "*/lib/route/qdisc/plug.c",
            "*/lib/route/qdisc/prio.c",
            "*/lib/route/qdisc/red.c",
            "*/lib/route/qdisc/sfq.c",
            "*/lib/route/qdisc/tbf.c",
            "*/lib/route/route.c",
            "*/lib/route/route_obj.c",
            "*/lib/route/route_utils.c",
            "*/lib/route/rtnl.c",
            "*/lib/route/rule.c",
            "*/lib/route/tc.c",
            "*/lib/idiag/idiag.c",
            "*/lib/idiag/idiag_meminfo_obj.c",
            "*/lib/idiag/idiag_msg_obj.c",
            "*/lib/idiag/idiag_req_obj.c",
            "*/lib/idiag/idiag_vegasinfo_obj.c",
            "*/lib/genl/ctrl.c",
            "*/lib/genl/family.c",
            "*/lib/genl/genl.c",
            "*/lib/genl/mngt.c",
            "*/lib/netfilter/ct.c",
            "*/lib/netfilter/ct_obj.c",
            "*/lib/netfilter/exp.c",
            "*/lib/netfilter/exp_obj.c",
            "*/lib/netfilter/log.c",
            "*/lib/netfilter/log_msg.c",
            "*/lib/netfilter/log_msg_obj.c",
            "*/lib/netfilter/log_obj.c",
            "*/lib/netfilter/netfilter.c",
            "*/lib/netfilter/nfnl.c",
            "*/lib/netfilter/queue.c",
            "*/lib/netfilter/queue_msg.c",
            "*/lib/netfilter/queue_msg_obj.c",
            "*/lib/netfilter/queue_obj.c",
            "*/lib/xfrm/ae.c",
            "*/lib/xfrm/lifetime.c",
            "*/lib/xfrm/sa.c",
            "*/lib/xfrm/selector.c",
            "*/lib/xfrm/sp.c",
            "*/lib/xfrm/template.c",
            "mcpp_generated/parsers/route/pktloc_grammar.c",
            "mcpp_generated/parsers/route/pktloc_syntax.c",
            "mcpp_generated/parsers/route/cls/ematch_grammar.c",
            "mcpp_generated/parsers/route/cls/ematch_syntax.c",
        },
        ldflags       = { "-pthread" },
        targets       = { nl = { kind = "lib" } },
        deps          = {},
    },
}
