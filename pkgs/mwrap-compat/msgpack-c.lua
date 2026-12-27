-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.msgpack-c — MessagePack for C 7.0.2 (BSL-1.0, static library).
--
-- Upstream's CMake configures cmake/sysdep.h.in and cmake/pack_template.h.in solely by
-- substituting @MSGPACK_ENDIAN_BIG_BYTE@ and @MSGPACK_ENDIAN_LITTLE_BYTE@ inside #ifndef
-- guards. Forwarding headers under mcpp_generated/msgpack/ define those endianness macros
-- from the compiler's __BYTE_ORDER__ and define MSGPACK_DLLEXPORT empty for static linking
-- before including the upstream templates.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "msgpack-c",
    description = "MessagePack for C 7.0.2 — binary serialization library (BSL-1.0, static)",
    licenses    = { "BSL-1.0" },
    repo        = "https://github.com/msgpack/msgpack-c",
    type        = "package",

    xpm = {
        linux = {
            ["7.0.2"] = {
                url    = "https://github.com/msgpack/msgpack-c/releases/download/c-7.0.2/msgpack-c-7.0.2.tar.gz",
                sha256 = "6ae50f69612871aa01de76bec904165cd2a2fc30ff9f653f2f60a663c5c1a86c",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language        = "c++23",
        import_std      = false,
        c_standard      = "c99",
        license_files   = { "*/LICENSE_1_0.txt", "*/NOTICE" },
        -- include/msgpack/{pack.h,zone.h,...} use #include "pack_template.h" / "sysdep.h",
        -- so mcpp_generated/msgpack is included alongside mcpp_generated.
        include_dirs    = { "*/include", "mcpp_generated", "mcpp_generated/msgpack" },
        generated_files = {
            ["mcpp_generated/msgpack/sysdep.h"] = [==[
#ifndef MSGPACK_ENDIAN_BIG_BYTE
#  if defined(__BYTE_ORDER__) && __BYTE_ORDER__ == __ORDER_BIG_ENDIAN__
#    define MSGPACK_ENDIAN_BIG_BYTE 1
#    define MSGPACK_ENDIAN_LITTLE_BYTE 0
#  else
#    define MSGPACK_ENDIAN_BIG_BYTE 0
#    define MSGPACK_ENDIAN_LITTLE_BYTE 1
#  endif
#endif
#ifndef MSGPACK_DLLEXPORT
#  define MSGPACK_DLLEXPORT
#endif
#include "../../msgpack-c-7.0.2/cmake/sysdep.h.in"
]==],
            ["mcpp_generated/msgpack/pack_template.h"] = [==[
#ifndef MSGPACK_ENDIAN_BIG_BYTE
#  if defined(__BYTE_ORDER__) && __BYTE_ORDER__ == __ORDER_BIG_ENDIAN__
#    define MSGPACK_ENDIAN_BIG_BYTE 1
#    define MSGPACK_ENDIAN_LITTLE_BYTE 0
#  else
#    define MSGPACK_ENDIAN_BIG_BYTE 0
#    define MSGPACK_ENDIAN_LITTLE_BYTE 1
#  endif
#endif
#include "../../msgpack-c-7.0.2/cmake/pack_template.h.in"
]==],
        },
        sources         = {
            "*/src/objectc.c",
            "*/src/unpack.c",
            "*/src/version.c",
            "*/src/vrefbuffer.c",
            "*/src/zone.c",
        },
        linux           = { cflags = { "-fPIC" } },
        macosx          = { cflags = { "-fPIC" } },
        windows         = { cflags = { "-D_CRT_SECURE_NO_WARNINGS" } },
        targets         = { ["msgpack-c"] = { kind = "lib" } },
        deps            = {},
    },
}
