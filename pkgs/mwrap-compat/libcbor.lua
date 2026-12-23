-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.libcbor — libcbor 0.15.2, CBOR (RFC 8949) encoding and decoding in C (MIT). The two headers that
-- upstream's CMake generates are fixed here with its default values; the pretty printer is included.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "libcbor",
    description = "libcbor, CBOR (RFC 8949) protocol implementation in C (static)",
    licenses    = { "MIT" },
    repo        = "https://github.com/PJK/libcbor",
    type        = "package",

    xpm = {
        linux = {
            ["0.15.2"] = {
                url    = {
                    GLOBAL = "https://github.com/PJK/libcbor/archive/refs/tags/v0.15.2.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/libcbor/releases/download/0.15.2/libcbor-0.15.2.tar.gz",
                },
                sha256 = "e11834e757f856d28a4a576611cf6fc3c8cdbcc8be0398900bebe700dbf17008",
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
        c_standard      = "c99",
        license_files   = { "*/LICENSE.md" },
        include_dirs    = { "*/src", "mcpp_generated/include" },
        generated_files = {
            ["mcpp_generated/include/cbor/configuration.h"] = [==[
#ifndef LIBCBOR_CONFIGURATION_H
#define LIBCBOR_CONFIGURATION_H

#define CBOR_MAJOR_VERSION 0
#define CBOR_MINOR_VERSION 15
#define CBOR_PATCH_VERSION 2

#define CBOR_BUFFER_GROWTH 2
#define CBOR_MAX_STACK_SIZE 2048
#define CBOR_MAX_UNCHECKED_DECLARED_SIZE 16
#define CBOR_PRETTY_PRINTER 1

#if defined(_MSC_VER) && !defined(__clang__)
#define CBOR_RESTRICT_SPECIFIER
#else
#define CBOR_RESTRICT_SPECIFIER restrict
#endif

#if defined(__BYTE_ORDER__) && __BYTE_ORDER__ == __ORDER_BIG_ENDIAN__ && !defined(IS_BIG_ENDIAN)
#define IS_BIG_ENDIAN
#endif

#endif
]==],
            -- What CMake's generate_export_header writes for a static library.
            ["mcpp_generated/include/cbor/cbor_export.h"] = [==[
#ifndef CBOR_EXPORT_H
#define CBOR_EXPORT_H
#define CBOR_EXPORT
#define CBOR_NO_EXPORT
#endif
]==],
        },
        sources         = {
            "*/src/allocators.c",
            "*/src/cbor.c",
            "*/src/cbor/arrays.c",
            "*/src/cbor/bytestrings.c",
            "*/src/cbor/callbacks.c",
            "*/src/cbor/common.c",
            "*/src/cbor/encoding.c",
            "*/src/cbor/floats_ctrls.c",
            "*/src/cbor/ints.c",
            "*/src/cbor/maps.c",
            "*/src/cbor/serialization.c",
            "*/src/cbor/streaming.c",
            "*/src/cbor/strings.c",
            "*/src/cbor/tags.c",
            "*/src/cbor/internal/builder_callbacks.c",
            "*/src/cbor/internal/encoders.c",
            "*/src/cbor/internal/loaders.c",
            "*/src/cbor/internal/memory_utils.c",
            "*/src/cbor/internal/stack.c",
            "*/src/cbor/internal/unicode.c",
        },
        linux           = {
            ldflags = { "-lm" },
        },
        windows         = {
            cflags = { "-D_CRT_SECURE_NO_WARNINGS" },
        },
        targets         = { ["cbor"] = { kind = "lib" } },
        deps            = {},
        -- mcpp does not pass c_standard to cl.exe.
        target_cfg      = { ["cfg(compiler = \"msvc\")"] = { cflags = { "/std:c17" } } },
    },
}
