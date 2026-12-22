-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
package = {
    spec = "1",
    namespace = "compat",
    name = "nghttp2",
    description = "HTTP/2 framing and HPACK library",
    licenses = { "MIT" },
    repo = "https://github.com/nghttp2/nghttp2",
    type = "package",
    xpm = {
        linux = {
            ["1.71.0"] = {
                url = {
                    GLOBAL = "https://github.com/nghttp2/nghttp2/releases/download/v1.71.0/nghttp2-1.71.0.tar.xz",
                    CN     = "https://gitcode.com/mcpp-res/nghttp2/releases/download/1.71.0/nghttp2-1.71.0.tar.xz",
                },
                sha256 = "c0f55121d88650e4b9227aec28cebaf664d2417ca60fe70be0f8d38829f52116",
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },
    mcpp = {
        language = "c++23",
        import_std = false,
        c_standard = "c11",
        include_dirs = { "mcpp_generated/include", "*/lib/includes/nghttp2" },
        generated_files = {
            ["mcpp_generated/include/nghttp2/nghttp2.h"] = [==[
#pragma once
#if defined(__cplusplus)
// nghttp2.h includes C standard headers inside extern "C"; pre-include them
// here so GCC 16 libstdc++ declarations keep C++ language linkage with import std.
#  include <stdlib.h>
#  include <inttypes.h>
#  include <sys/types.h>
#  include <stdarg.h>
#  include <stddef.h>
#endif
#if defined(_MSC_VER)
// Match the pointer-sized ssize_t used by Windows consumers such as curl.
#  include <BaseTsd.h>
#  ifndef BUILDING_NGHTTP2
#    pragma push_macro("ssize_t")
#  endif
#  undef ssize_t
#  define ssize_t SSIZE_T
#endif
#include <nghttp2.h>
#if defined(_MSC_VER) && !defined(BUILDING_NGHTTP2)
#  pragma pop_macro("ssize_t")
#endif
]==],
            ["mcpp_generated/include/nghttp2/nghttp2ver.h"] = "#include <nghttp2ver.h>\n",
        },
        license_files = { "*/COPYING", "*/lib/sfparse.h" },
        sources = { "*/lib/nghttp2_*.c", "*/lib/sfparse.c" },
        cflags = {
            "-DBUILDING_NGHTTP2", "-DNGHTTP2_STATICLIB",
            -- nghttp3 also ships sfparse. Keep this embedded copy private to nghttp2.
            "-Dsfparse_parser_init=nghttp2_sfparse_parser_init",
            "-Dsfparse_parser_dict=nghttp2_sfparse_parser_dict",
            "-Dsfparse_parser_list=nghttp2_sfparse_parser_list",
            "-Dsfparse_parser_item=nghttp2_sfparse_parser_item",
            "-Dsfparse_parser_param=nghttp2_sfparse_parser_param",
            "-Dsfparse_parser_inner_list=nghttp2_sfparse_parser_inner_list",
            "-Dsfparse_unescape=nghttp2_sfparse_unescape",
            "-Dsfparse_base64decode=nghttp2_sfparse_base64decode",
            "-Dsfparse_pctdecode=nghttp2_sfparse_pctdecode",
        },
        features = {
            ["default"] = { implies = { "staticlib" } },
            ["staticlib"] = { defines = { "NGHTTP2_STATICLIB" } },
        },
        targets = { ["nghttp2"] = { kind = "lib" } },
        linux = { cflags = { "-D_POSIX_C_SOURCE=200809L", "-DHAVE_ARPA_INET_H", "-DHAVE_NETINET_IN_H",
                              "-DHAVE_CLOCK_GETTIME", "-DHAVE_DECL_CLOCK_MONOTONIC=1" } },
        macosx = { cflags = { "-DHAVE_ARPA_INET_H", "-DHAVE_NETINET_IN_H", "-DHAVE_CLOCK_GETTIME",
                               "-DHAVE_DECL_CLOCK_MONOTONIC=1" } },
        windows = { cflags = { "-DHAVE_WINDOWS_H", "-DHAVE_GETTICKCOUNT64" } },
    },
}
