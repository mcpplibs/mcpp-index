-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- Form B pure-C in-graph source build for ngtcp2 (RFC 9000 QUIC transport).
--
-- Compiles all 46 core C translation units under `lib/` inside mcpp's build
-- graph with a generated `ngtcp2/version.h` and portable `config.h`, requiring
-- no CMake or autotools and supporting Linux (glibc/musl), macOS, Windows,
-- Android, and iOS.
--
-- `staticlib` (implied by `default`) propagates `NGTCP2_STATICLIB` to both
-- ngtcp2's own TUs and consumers so Windows headers omit `__declspec(dllimport)`.
--
-- GLOBAL only: the CN mirror under mcpp-res is a maintainer step; the plain
-- string form is what the lint allows until then (docs/cn-mirror.md).
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "ngtcp2",
    description = "RFC 9000 QUIC protocol implementation in C (native in-graph static build)",
    licenses    = { "MIT" },
    repo        = "https://github.com/ngtcp2/ngtcp2",
    type        = "package",

    xpm = {
        linux = {
            ["1.26.0"] = {
                url    = {
                    GLOBAL = "https://github.com/ngtcp2/ngtcp2/releases/download/v1.26.0/ngtcp2-1.26.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/ngtcp2/releases/download/1.26.0/ngtcp2-1.26.0.tar.gz",
                },
                sha256 = "85174d674e7f8fd911a827c6e483fd417b21b1f54d7853dac464cee446c8d35f",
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
        include_dirs         = {
            "*/lib/includes",
            "*/crypto/includes",
            "*/lib",
            "*/crypto",
            "mcpp_generated/include",
            "mcpp_generated",
        },
        private_include_dirs = { "*/lib", "*/crypto", "mcpp_generated" },
        license_files = { "*/COPYING" },
        cflags        = {
            "-DHAVE_CONFIG_H",
            "-DBUILDING_NGTCP2",
        },
        generated_files = {
            ["mcpp_generated/include/ngtcp2/version.h"] = [==[
#ifndef NGTCP2_VERSION_H
#define NGTCP2_VERSION_H
#define NGTCP2_VERSION "1.26.0"
#define NGTCP2_VERSION_NUM 0x011a00
#endif /* !defined(NGTCP2_VERSION_H) */
]==],
            ["mcpp_generated/config.h"] = [==[
#ifndef MCPP_NGTCP2_CONFIG_H
#define MCPP_NGTCP2_CONFIG_H
#if defined(_WIN32)
#  if defined(_MSC_VER)
#    include <BaseTsd.h>
#    ifndef ssize_t
#      define ssize_t SSIZE_T
#    endif
#  endif
#else
#  define HAVE_ARPA_INET_H 1
#  define HAVE_NETINET_IN_H 1
#  define HAVE_NETINET_IP_H 1
#  define HAVE_UNISTD_H 1
#endif
#define HAVE_DECL_BE64TOH 0
#define HAVE_DECL_BSWAP_64 0
#if defined(__BYTE_ORDER__) && __BYTE_ORDER__ == __ORDER_BIG_ENDIAN__
#  define WORDS_BIGENDIAN 1
#endif
#endif /* MCPP_NGTCP2_CONFIG_H */
]==],
        },
        sources       = {
            "*/lib/*.c",
        },
        features      = {
            ["default"]   = { implies = { "staticlib" } },
            ["staticlib"] = { defines = { "NGTCP2_STATICLIB" } },
            ["openssl"] = {
                implies = { "staticlib" },
                sources = { "*/crypto/shared.c", "*/crypto/ossl/ossl.c" },
                deps = { ["compat.openssl"] = "~3.5.9" },
            },
        },
        targets       = { ["ngtcp2"] = { kind = "lib" } },
        deps          = {},

        windows = {
            -- By name, not `-l`: cl.exe's link.exe does not read ldflags of that form.
            runtime = { libraries = { "ws2_32" } },
        },
    },
}
