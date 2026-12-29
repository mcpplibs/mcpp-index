-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- libsodium 1.0.22 from its release archive: every C source under src/libsodium, the configuration
-- upstream's own build.zig writes (the same macros, per OS and architecture), the version header its
-- MSVC build ships (builds/msvc/version.h; configure would write the same from version.h.in), but for
-- its include of "sodium/export.h": it is not beside export.h here, and a consumer has only the public
-- directory on its path.
--
-- Left out on purpose: the assembly (.S: curve25519's sandy2x, salsa20's xmm6), and with it
-- HAVE_AMD64_ASM and HAVE_AVX_ASM, so the C implementations serve; upstream's runtime dispatch still
-- picks the SSE2/SSSE3/SSE4.1/AVX2/AVX-512 and AES-NI code on x86_64 (HAVE_*INTRIN_H; each such file
-- turns its instructions on for itself with `#pragma GCC target` or `#pragma clang attribute`, so no
-- -m flag reaches the baseline code) and the ARMv8 crypto code on aarch64 (HAVE_ARMCRYPTO). On the
-- Web (wasm32-emscripten) the portable code serves and randomness is the browser's
-- crypto.getRandomValues (or node's crypto), as upstream's randombytes.c has it.
package = {
    spec = "1",
    namespace = "compat",
    name = "libsodium",
    description = "libsodium: modern, easy-to-use cryptography (Ed25519, X25519, ChaCha20-Poly1305, AEGIS, BLAKE2b, Argon2)",
    licenses = {"ISC"},
    repo = "https://github.com/jedisct1/libsodium",
    type = "package",

    xpm = {
        linux = {
            ["1.0.22"] = {
                url    = {
                    GLOBAL = "https://github.com/jedisct1/libsodium/releases/download/1.0.22-RELEASE/libsodium-1.0.22.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/libsodium/releases/download/1.0.22/libsodium-1.0.22.tar.gz",
                },
                sha256 = "adbdd8f16149e81ac6078a03aca6fc03b592b89ef7b5ed83841c086191be3349",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                -- 2: openkal: random numbers by getrandom, threads.
                revision = 2,
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language = "c++23",
        import_std = false,
        c_standard = "gnu11",
        license_files = { "*/LICENSE" },
        -- <sodium.h> and <sodium/*.h>, the version header beside them. The sources include their headers
        -- as "core.h", "private/common.h" and "version.h": those two directories are the package's own (in
        -- both lists, as compat.libgit2 and compat.thorvg have it), not a consumer's.
        include_dirs = {
            "mcpp_generated/include", "*/src/libsodium/include",
            "mcpp_generated/include/sodium", "*/src/libsodium/include/sodium",
        },
        private_include_dirs = { "mcpp_generated/include/sodium", "*/src/libsodium/include/sodium" },
        sources = { "*/src/libsodium/**/*.c" },
        generated_files = {
            ["mcpp_generated/include/sodium/version.h"] = [==[
#ifndef sodium_version_H
#define sodium_version_H

#include "sodium/export.h"

#define SODIUM_VERSION_STRING "1.0.22"

#define SODIUM_LIBRARY_VERSION_MAJOR 26
#define SODIUM_LIBRARY_VERSION_MINOR 4


#ifdef __cplusplus
extern "C" {
#endif

SODIUM_EXPORT
const char *sodium_version_string(void);

SODIUM_EXPORT
int         sodium_library_version_major(void);

SODIUM_EXPORT
int         sodium_library_version_minor(void);

SODIUM_EXPORT
int         sodium_library_minimal(void);

#ifdef __cplusplus
}
#endif

#endif
]==],
        },
        -- upstream's flags (build.zig): signed overflow wraps, no strict aliasing; every target is
        -- little-endian.
        cflags = {
            "-fno-strict-aliasing", "-fno-strict-overflow", "-fwrapv", "-fvisibility=hidden",
            "-DCONFIGURED=1", "-DNATIVE_LITTLE_ENDIAN=1", "-DHAVE_INTTYPES_H=1", "-DHAVE_STDINT_H=1",
            "-DSODIUM_STATIC=1",
        },
        -- A static library: <sodium/export.h> must not ask for dllimport on Windows.
        features = {
            ["default"] = { implies = { "static" } },
            ["static"] = { defines = { "SODIUM_STATIC=1" } },
        },
        target_cfg = {
            -- The 128-bit integer of GCC and Clang: cl.exe has none.
            ["cfg(not(compiler = \"msvc\"))"] = { cflags = { "-DHAVE_TI_MODE=1" } },
            ["cfg(arch = \"x86_64\")"] = {
                cflags = {
                    "-DHAVE_CPUID=1", "-DHAVE_MMINTRIN_H=1", "-DHAVE_EMMINTRIN_H=1", "-DHAVE_PMMINTRIN_H=1",
                    "-DHAVE_TMMINTRIN_H=1", "-DHAVE_SMMINTRIN_H=1", "-DHAVE_AVXINTRIN_H=1",
                    "-DHAVE_AVX2INTRIN_H=1", "-DHAVE_AVX512FINTRIN_H=1", "-DHAVE_WMMINTRIN_H=1",
                    "-DHAVE_RDRAND=1",
                },
            },
            ["cfg(arch = \"aarch64\")"] = {
                cflags = { "-DHAVE_ARMCRYPTO=1" },
            },
            ["cfg(os = \"emscripten\")"] = {
                cflags = { "-DHAVE_CLOCK_GETTIME=1", "-DHAVE_NANOSLEEP=1", "-DHAVE_POSIX_MEMALIGN=1",
                           "-DHAVE_SYS_PARAM_H=1" },
            },
            -- Linux proper: the platform table `linux` reaches the emscripten target too, which has no
            -- <sys/auxv.h>, no mlock and no threads by default.
            ["cfg(all(linux, not(os = \"emscripten\")))"] = {
                cflags = {
                    "-D_GNU_SOURCE=1", "-DTLS=_Thread_local", "-DHAVE_ATOMIC_OPS=1", "-DHAVE_C11_MEMORY_FENCES=1",
                    "-DHAVE_GCC_MEMORY_FENCES=1", "-DHAVE_CLOCK_GETTIME=1", "-DHAVE_GETPID=1", "-DHAVE_MADVISE=1",
                    "-DHAVE_MLOCK=1", "-DHAVE_MMAP=1", "-DHAVE_MPROTECT=1", "-DHAVE_NANOSLEEP=1",
                    "-DHAVE_POSIX_MEMALIGN=1", "-DHAVE_PTHREAD=1", "-DHAVE_PTHREAD_PRIO_INHERIT=1", "-DHAVE_RAISE=1",
                    "-DHAVE_SYSCONF=1", "-DHAVE_SYS_AUXV_H=1", "-DHAVE_SYS_MMAN_H=1", "-DHAVE_SYS_PARAM_H=1",
                    "-DHAVE_SYS_RANDOM_H=1",
                },
                ldflags = { "-lpthread" },
            },
        },
        macosx = {
            cflags = {
                "-DTLS=_Thread_local", "-DHAVE_ATOMIC_OPS=1", "-DHAVE_C11_MEMORY_FENCES=1",
                "-DHAVE_GCC_MEMORY_FENCES=1", "-DHAVE_ARC4RANDOM=1", "-DHAVE_ARC4RANDOM_BUF=1",
                "-DHAVE_CLOCK_GETTIME=1", "-DHAVE_GETENTROPY=1", "-DHAVE_GETPID=1", "-DHAVE_MADVISE=1",
                "-DHAVE_MEMSET_S=1", "-DHAVE_MLOCK=1", "-DHAVE_MMAP=1", "-DHAVE_MPROTECT=1",
                "-DHAVE_NANOSLEEP=1", "-DHAVE_POSIX_MEMALIGN=1", "-DHAVE_PTHREAD=1",
                "-DHAVE_PTHREAD_PRIO_INHERIT=1", "-DHAVE_RAISE=1", "-DHAVE_SYSCONF=1", "-DHAVE_SYS_MMAN_H=1",
                "-DHAVE_SYS_PARAM_H=1", "-DHAVE_SYS_RANDOM_H=1",
            },
        },
        -- An ok image (openkal SPEC 12) runs on systems without /dev/urandom, which libsodium opened here for want of
        -- anything else: sodium_init() ended the program on Windows, silently. openkal-musl has getrandom(), and its
        -- threads are in the C library.
        openkal = {
            cflags = {
                "-D_GNU_SOURCE=1", "-DTLS=_Thread_local", "-DHAVE_ATOMIC_OPS=1", "-DHAVE_C11_MEMORY_FENCES=1",
                "-DHAVE_GCC_MEMORY_FENCES=1", "-DHAVE_CLOCK_GETTIME=1", "-DHAVE_GETPID=1",
                "-DHAVE_LINUX_COMPATIBLE_GETRANDOM=1", "-DHAVE_NANOSLEEP=1", "-DHAVE_POSIX_MEMALIGN=1",
                "-DHAVE_PTHREAD=1", "-DHAVE_RAISE=1", "-DHAVE_SYS_PARAM_H=1", "-DHAVE_SYS_RANDOM_H=1",
            },
        },
        -- The Universal CRT has no <sys/param.h> (MinGW's does): utils.c includes it only when told to.
        windows = {
            cflags = { "-DHAVE_RAISE=1" },
            -- randombytes: RtlGenRandom (SystemFunction036) in advapi32.
            runtime = { libraries = { "advapi32" } },
        },
        targets = { libsodium = { kind = "lib" } },
        deps = {},
    },
}
