-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- Form B pure-C in-graph source build for nghttp3 (HTTP/3 & QPACK).
--
-- Official GitHub release tarballs bundle the `sfparse` submodule alongside the
-- 31 core C translation units under `lib/`. Generating `nghttp3/version.h` and
-- a portable `config.h` via `generated_files` eliminates any CMake/autotools
-- step and supports Linux (glibc/musl), macOS, Windows, Android, and iOS.
--
-- `staticlib` (implied by `default`) propagates `NGHTTP3_STATICLIB` to both
-- nghttp3's own TUs and consumers so Windows headers omit `__declspec(dllimport)`.
--
-- GLOBAL only: the CN mirror under mcpp-res is a maintainer step; the plain
-- string form is what the lint allows until then (docs/cn-mirror.md).
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "nghttp3",
    description = "HTTP/3 and QPACK library written in C (native in-graph static build)",
    licenses    = { "MIT" },
    repo        = "https://github.com/ngtcp2/nghttp3",
    type        = "package",

    xpm = {
        linux = {
            ["1.19.0"] = {
                url    = {
                    GLOBAL = "https://github.com/ngtcp2/nghttp3/releases/download/v1.19.0/nghttp3-1.19.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/nghttp3/releases/download/1.19.0/nghttp3-1.19.0.tar.gz",
                },
                sha256 = "0dc9a55d38ca04c282524bfecdc5e31d393a4bb430200263dd06a87801a150af",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language      = "c++23",
        import_std    = false,
        c_standard    = "c11",
        -- mcpp does not pass c_standard to cl.exe (mcpp#695): the sources use _Generic (C11).
        target_cfg    = {
            ["cfg(compiler = \"msvc\")"] = { cflags = { "/std:c17" } },
        },
        -- private_include_dirs: the directories of the package's own build, which its consumers do not search.
        include_dirs         = { "*/lib/includes", "mcpp_generated/include", "mcpp_generated" },
        private_include_dirs = { "mcpp_generated" },
        license_files = { "*/COPYING" },
        cflags        = {
            "-DHAVE_CONFIG_H",
            "-DBUILDING_NGHTTP3",
        },
        generated_files = {
            ["mcpp_generated/include/nghttp3/version.h"] = [==[
#ifndef NGHTTP3_VERSION_H
#define NGHTTP3_VERSION_H
#define NGHTTP3_VERSION "1.19.0"
#define NGHTTP3_VERSION_NUM 0x011300
#endif /* !defined(NGHTTP3_VERSION_H) */
]==],
            ["mcpp_generated/config.h"] = [==[
#ifndef MCPP_NGHTTP3_CONFIG_H
#define MCPP_NGHTTP3_CONFIG_H
#if defined(_WIN32)
#  if defined(_MSC_VER)
#    include <BaseTsd.h>
#    ifndef ssize_t
#      define ssize_t SSIZE_T
#    endif
#  endif
#else
#  define HAVE_ARPA_INET_H 1
#  define HAVE_UNISTD_H 1
#endif
#define HAVE_DECL_BE64TOH 0
#define HAVE_DECL_BSWAP_64 0
#if defined(__BYTE_ORDER__) && __BYTE_ORDER__ == __ORDER_BIG_ENDIAN__
#  define WORDS_BIGENDIAN 1
#endif
#endif /* MCPP_NGHTTP3_CONFIG_H */
]==],
        },
        sources       = {
            "*/lib/*.c",
            "*/lib/sfparse/sfparse.c",
        },
        features      = {
            ["default"]   = { implies = { "staticlib" } },
            ["staticlib"] = { defines = { "NGHTTP3_STATICLIB" } },
        },
        targets       = { ["nghttp3"] = { kind = "lib" } },
        deps          = {},
    },
}
