-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- Snappy, Google's fast compressor, built as upstream's CMakeLists.txt builds its library: snappy.cc,
-- snappy-c.cc, snappy-sinksource.cc and snappy-stubs-internal.cc with HAVE_CONFIG_H. The two headers CMake
-- generates are written here with the platform decided by the preprocessor:
--   snappy-stubs-public.h (public): <sys/uio.h> except on Windows, where the header declares snappy::iovec.
--   config.h (private): the compiler builtins on GCC and Clang; the SIMD paths the compiler's target already
--   has (upstream tests the default flags the same way): none on plain x86-64, NEON on AArch64 with GCC or
--   Clang. The RISC-V vector paths are left off. No zlib, LZO or LZ4: only upstream's tests use them.
-- Consumers get upstream's installed headers only (snappy.h, snappy-c.h, snappy-sinksource.h and
-- snappy-stubs-public.h): the source root is private and the three in it are forwarded.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "snappy",
    description = "Snappy 1.3.1, a fast compressor and decompressor (static)",
    licenses    = { "BSD-3-Clause" },
    repo        = "https://github.com/google/snappy",
    type        = "package",

    xpm = {
        linux = {
            ["1.3.1"] = {
                url = {
                    GLOBAL = "https://github.com/google/snappy/archive/refs/tags/1.3.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res-1/snappy/releases/download/1.3.1/snappy-1.3.1.tar.gz",
                },
                sha256 = "893f708a0bf4b5529d555ffcee390e940e932fcf90261f682604475a76cd0247",
                -- 1: added CN mirror (gitcode mcpp-res-1); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language      = "c++23",
        import_std    = false,
        license_files = { "*/COPYING" },
        generated_files = {
            ["mcpp_generated/include/snappy.h"] =
                '#include "../../snappy-1.3.1/snappy.h"\n',
            ["mcpp_generated/include/snappy-c.h"] =
                '#include "../../snappy-1.3.1/snappy-c.h"\n',
            ["mcpp_generated/include/snappy-sinksource.h"] =
                '#include "../../snappy-1.3.1/snappy-sinksource.h"\n',
            ["mcpp_generated/include/snappy-stubs-public.h"] = [[
#ifndef THIRD_PARTY_SNAPPY_OPENSOURCE_SNAPPY_STUBS_PUBLIC_H_
#define THIRD_PARTY_SNAPPY_OPENSOURCE_SNAPPY_STUBS_PUBLIC_H_

#include <cstddef>

#if !defined(_WIN32)
#include <sys/uio.h>
#endif

#define SNAPPY_MAJOR 1
#define SNAPPY_MINOR 3
#define SNAPPY_PATCHLEVEL 1
#define SNAPPY_VERSION \
    ((SNAPPY_MAJOR << 16) | (SNAPPY_MINOR << 8) | SNAPPY_PATCHLEVEL)

namespace snappy {

#if defined(_WIN32)
struct iovec {
  void* iov_base;
  size_t iov_len;
};
#endif

}  // namespace snappy

#endif  // THIRD_PARTY_SNAPPY_OPENSOURCE_SNAPPY_STUBS_PUBLIC_H_
]],
            ["mcpp_generated/config/config.h"] = [[
#ifndef THIRD_PARTY_SNAPPY_OPENSOURCE_CMAKE_CONFIG_H_
#define THIRD_PARTY_SNAPPY_OPENSOURCE_CMAKE_CONFIG_H_

#if defined(__GNUC__) || defined(__clang__)
#define HAVE_ATTRIBUTE_ALWAYS_INLINE 1
#define HAVE_BUILTIN_CTZ 1
#define HAVE_BUILTIN_EXPECT 1
#define HAVE_BUILTIN_PREFETCH 1
#endif

#define HAVE_LIBLZO2 0
#define HAVE_LIBZ 0
#define HAVE_LIBLZ4 0

#if defined(_WIN32)
#define HAVE_WINDOWS_H 1
#else
#define HAVE_FUNC_MMAP 1
#define HAVE_FUNC_SYSCONF 1
#define HAVE_SYS_MMAN_H 1
#define HAVE_SYS_RESOURCE_H 1
#define HAVE_SYS_TIME_H 1
#define HAVE_SYS_UIO_H 1
#define HAVE_UNISTD_H 1
#endif

#if defined(__SSSE3__)
#define SNAPPY_HAVE_SSSE3 1
#else
#define SNAPPY_HAVE_SSSE3 0
#endif
#if defined(__SSE4_2__)
#define SNAPPY_HAVE_X86_CRC32 1
#else
#define SNAPPY_HAVE_X86_CRC32 0
#endif
#if defined(__BMI2__)
#define SNAPPY_HAVE_BMI2 1
#else
#define SNAPPY_HAVE_BMI2 0
#endif
#if defined(__aarch64__) && defined(__ARM_NEON)
#define SNAPPY_HAVE_NEON 1
#else
#define SNAPPY_HAVE_NEON 0
#endif
#if SNAPPY_HAVE_NEON && defined(__ARM_FEATURE_CRC32)
#define SNAPPY_HAVE_NEON_CRC32 1
#else
#define SNAPPY_HAVE_NEON_CRC32 0
#endif
#define SNAPPY_RVV_1 0
#define SNAPPY_RVV_0_7 0

#if defined(__BYTE_ORDER__) && __BYTE_ORDER__ == __ORDER_BIG_ENDIAN__
#define SNAPPY_IS_BIG_ENDIAN 1
#else
#define SNAPPY_IS_BIG_ENDIAN 0
#endif

#endif  // THIRD_PARTY_SNAPPY_OPENSOURCE_CMAKE_CONFIG_H_
]],
        },
        include_dirs         = { "mcpp_generated/include", "mcpp_generated/config", "*" },
        private_include_dirs = { "mcpp_generated/config", "*" },
        sources       = {
            "*/snappy.cc",
            "*/snappy-c.cc",
            "*/snappy-sinksource.cc",
            "*/snappy-stubs-internal.cc",
        },
        cxxflags      = { "-DHAVE_CONFIG_H" },
        targets       = { snappy = { kind = "lib" } },
        deps          = {},
    },
}
