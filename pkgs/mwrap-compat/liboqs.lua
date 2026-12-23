-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- compat.liboqs — liboqs 0.17.0 (MIT for the library; the algorithms' own licences are in their directories).
-- The portable build of upstream's CMake (OQS_OPT_TARGET=generic, OQS_DIST_BUILD=OFF): the reference and
-- "clean" C implementations of every algorithm upstream enables by default, no assembly and no run-time CPU
-- dispatch. AES and SHA-2 are OpenSSL's (compat.openssl), upstream's default on Linux and macOS, used on
-- Windows too; SHA-3 is the XKCP code liboqs carries. As upstream's build, BIKE and SDitH are not built for
-- Windows. The stateful signatures (XMSS, LMS) are off, as upstream's default.
--
-- The library's internal functions with names such as sha2_256, sha3, shake or keccak_f1600 get the prefix
-- oqs_x_ (mcpp_generated/rename/), so that no other library's name meets them. XKCP's KeccakP1600_* keep theirs:
-- its headers redefine those names themselves.
--
-- A file upstream compiles more than once, with different definitions, is compiled here once per variant
-- through a generated file that includes the variant's definitions (mcpp_generated/v/) and then the file.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "liboqs",
    description = "liboqs, quantum-safe key encapsulation and signature algorithms (static, portable code)",
    licenses    = { "MIT" },
    repo        = "https://github.com/open-quantum-safe/liboqs",
    type        = "package",

    xpm = {
        linux = {
            ["0.17.0"] = {
                url    = {
                    GLOBAL = "https://github.com/open-quantum-safe/liboqs/archive/refs/tags/0.17.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/liboqs/releases/download/0.17.0/liboqs-0.17.0.tar.gz",
                },
                sha256 = "1f80061524a1db057e18197492cb5dc7aeea6210d24050fb314e2c94c22e11e7",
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
        c_standard      = "gnu11",
        license_files   = { "*/LICENSE.txt" },
        include_dirs    = { "mcpp_generated/include", "mcpp_generated/rename" },
        private_include_dirs = { "mcpp_generated/rename" },
        deps            = { ["compat.openssl"] = "~3.5.9" },
        generated_files = {
            ["mcpp_generated/win/int128.c"] = [==[
/* SQIsign divides 128-bit integers. Clang calls __udivti3 and __umodti3 for that, which are in its own runtime
   library; a program for Windows is not linked with it. Binary long division, for this target only. */
#if defined(_WIN32) && defined(__clang__) && defined(__SIZEOF_INT128__)
typedef unsigned __int128 mcpp_u128;

static mcpp_u128 mcpp_udivmod128(mcpp_u128 value, mcpp_u128 divisor, mcpp_u128 *remainder) {
    mcpp_u128 quotient = 0;
    mcpp_u128 rest = 0;
    int bit;
    for (bit = 127; bit >= 0; --bit) {
        rest = (rest << 1) | ((value >> bit) & 1);
        if (rest >= divisor) {
            rest -= divisor;
            quotient |= (mcpp_u128)1 << bit;
        }
    }
    if (remainder) *remainder = rest;
    return quotient;
}

mcpp_u128 __udivti3(mcpp_u128 value, mcpp_u128 divisor) { return mcpp_udivmod128(value, divisor, 0); }

mcpp_u128 __umodti3(mcpp_u128 value, mcpp_u128 divisor) {
    mcpp_u128 rest = 0;
    mcpp_udivmod128(value, divisor, &rest);
    return rest;
}
#else
typedef int mcpp_int128_is_not_needed;
#endif
]==],
            ["mcpp_generated/include/oqs/aes.h"] = [==[
#include "../../../liboqs-0.17.0/src/common/aes/aes.h"
]==],
            ["mcpp_generated/include/oqs/aes_ops.h"] = [==[
#include "../../../liboqs-0.17.0/src/common/aes/aes_ops.h"
]==],
            ["mcpp_generated/include/oqs/common.h"] = [==[
#include "../../../liboqs-0.17.0/src/common/common.h"
]==],
            ["mcpp_generated/include/oqs/kem.h"] = [==[
#include "../../../liboqs-0.17.0/src/kem/kem.h"
]==],
            ["mcpp_generated/include/oqs/kem_bike.h"] = [==[
#include "../../../liboqs-0.17.0/src/kem/bike/kem_bike.h"
]==],
            ["mcpp_generated/include/oqs/kem_frodokem.h"] = [==[
#include "../../../liboqs-0.17.0/src/kem/frodokem/kem_frodokem.h"
]==],
            ["mcpp_generated/include/oqs/kem_hqc.h"] = [==[
#include "../../../liboqs-0.17.0/src/kem/hqc/kem_hqc.h"
]==],
            ["mcpp_generated/include/oqs/kem_kyber.h"] = [==[
#include "../../../liboqs-0.17.0/src/kem/kyber/kem_kyber.h"
]==],
            ["mcpp_generated/include/oqs/kem_ml_kem.h"] = [==[
#include "../../../liboqs-0.17.0/src/kem/ml_kem/kem_ml_kem.h"
]==],
            ["mcpp_generated/include/oqs/kem_ntru.h"] = [==[
#include "../../../liboqs-0.17.0/src/kem/ntru/kem_ntru.h"
]==],
            ["mcpp_generated/include/oqs/kem_ntruprime.h"] = [==[
#include "../../../liboqs-0.17.0/src/kem/ntruprime/kem_ntruprime.h"
]==],
            ["mcpp_generated/include/oqs/oqs.h"] = [==[
#include "../../../liboqs-0.17.0/src/oqs.h"
]==],
            ["mcpp_generated/include/oqs/rand.h"] = [==[
#include "../../../liboqs-0.17.0/src/common/rand/rand.h"
]==],
            ["mcpp_generated/include/oqs/sha2.h"] = [==[
#include "../../../liboqs-0.17.0/src/common/sha2/sha2.h"
]==],
            ["mcpp_generated/include/oqs/sha2_ops.h"] = [==[
#include "../../../liboqs-0.17.0/src/common/sha2/sha2_ops.h"
]==],
            ["mcpp_generated/include/oqs/sha3.h"] = [==[
#include "../../../liboqs-0.17.0/src/common/sha3/sha3.h"
]==],
            ["mcpp_generated/include/oqs/sha3_ops.h"] = [==[
#include "../../../liboqs-0.17.0/src/common/sha3/sha3_ops.h"
]==],
            ["mcpp_generated/include/oqs/sha3x4.h"] = [==[
#include "../../../liboqs-0.17.0/src/common/sha3/sha3x4.h"
]==],
            ["mcpp_generated/include/oqs/sha3x4_ops.h"] = [==[
#include "../../../liboqs-0.17.0/src/common/sha3/sha3x4_ops.h"
]==],
            ["mcpp_generated/include/oqs/sig.h"] = [==[
#include "../../../liboqs-0.17.0/src/sig/sig.h"
]==],
            ["mcpp_generated/include/oqs/sig_cross.h"] = [==[
#include "../../../liboqs-0.17.0/src/sig/cross/sig_cross.h"
]==],
            ["mcpp_generated/include/oqs/sig_faest.h"] = [==[
#include "../../../liboqs-0.17.0/src/sig/faest/sig_faest.h"
]==],
            ["mcpp_generated/include/oqs/sig_falcon.h"] = [==[
#include "../../../liboqs-0.17.0/src/sig/falcon/sig_falcon.h"
]==],
            ["mcpp_generated/include/oqs/sig_mayo.h"] = [==[
#include "../../../liboqs-0.17.0/src/sig/mayo/sig_mayo.h"
]==],
            ["mcpp_generated/include/oqs/sig_ml_dsa.h"] = [==[
#include "../../../liboqs-0.17.0/src/sig/ml_dsa/sig_ml_dsa.h"
]==],
            ["mcpp_generated/include/oqs/sig_mqom.h"] = [==[
#include "../../../liboqs-0.17.0/src/sig/mqom/sig_mqom.h"
]==],
            ["mcpp_generated/include/oqs/sig_qruov.h"] = [==[
#include "../../../liboqs-0.17.0/src/sig/qruov/sig_qruov.h"
]==],
            ["mcpp_generated/include/oqs/sig_sdith.h"] = [==[
#include "../../../liboqs-0.17.0/src/sig/sdith/sig_sdith.h"
]==],
            ["mcpp_generated/include/oqs/sig_slh_dsa.h"] = [==[
#include "../../../liboqs-0.17.0/src/sig/slh_dsa/sig_slh_dsa.h"
]==],
            ["mcpp_generated/include/oqs/sig_snova.h"] = [==[
#include "../../../liboqs-0.17.0/src/sig/snova/sig_snova.h"
]==],
            ["mcpp_generated/include/oqs/sig_sqisign.h"] = [==[
#include "../../../liboqs-0.17.0/src/sig/sqisign/sig_sqisign.h"
]==],
            ["mcpp_generated/include/oqs/sig_stfl.h"] = [==[
#include "../../../liboqs-0.17.0/src/sig_stfl/sig_stfl.h"
]==],
            ["mcpp_generated/include/oqs/sig_uov.h"] = [==[
#include "../../../liboqs-0.17.0/src/sig/uov/sig_uov.h"
]==],
            ["mcpp_generated/include/oqs/oqsconfig.h"] = [==[
// SPDX-License-Identifier: MIT
// What liboqs's CMake writes for a portable build (OQS_OPT_TARGET=generic, OQS_DIST_BUILD=OFF) with
// OpenSSL for AES and SHA-2; the lines that differ between platforms are under their conditions.
// SPDX-License-Identifier: MIT

/** 
 * Version of liboqs as a string. Equivalent to {MAJOR}.{MINOR}.{PATCH}{PRE_RELEASE} 
 */
#define OQS_VERSION_TEXT "0.17.0"
/** 
 * Version levels of liboqs as integers.
 */
#define OQS_VERSION_MAJOR 0
#define OQS_VERSION_MINOR 17
#define OQS_VERSION_PATCH 0
/** 
 * OQS_VERSION_PRE_RELEASE is defined if this is a pre-release version of liboqs, otherwise it is undefined.
 * Examples: "-dev" or "-rc1".
 */
/* #undef OQS_VERSION_PRE_RELEASE */

#if defined(_WIN32)
#define OQS_COMPILE_BUILD_TARGET "generic-Windows"
#elif defined(__APPLE__)
#define OQS_COMPILE_BUILD_TARGET "generic-Darwin"
#else
#define OQS_COMPILE_BUILD_TARGET "generic-Linux"
#endif
/* #undef OQS_DIST_BUILD */
/* #undef OQS_DIST_X86_64_BUILD */
/* #undef OQS_DIST_X86_BUILD */
/* #undef OQS_DIST_ARM64_V8_BUILD */
/* #undef OQS_DIST_ARM32_V7_BUILD */
/* #undef OQS_DIST_PPC64LE_BUILD */
/* #undef OQS_DEBUG_BUILD */
#if defined(__x86_64__) || defined(_M_X64)
#define ARCH_X86_64 1
#endif
#if defined(__aarch64__) || defined(_M_ARM64)
#define ARCH_ARM64v8 1
#endif
/* #undef ARCH_ARM32v7 */
/* #undef BUILD_SHARED_LIBS */
#define OQS_BUILD_ONLY_LIB 1
#define OQS_OPT_TARGET "generic"
/* #undef USE_COVERAGE */
/* #undef USE_SANITIZER */
#define CMAKE_BUILD_TYPE "Release"

#define OQS_USE_OPENSSL 1
#define OQS_USE_AES_OPENSSL 1
#define OQS_USE_SHA2_OPENSSL 1
/* #undef OQS_USE_SHA3_OPENSSL */
/* #undef OQS_DLOPEN_OPENSSL */
/* #undef OQS_OPENSSL_CRYPTO_SONAME */

/* #undef OQS_EMBEDDED_BUILD */
/* #undef OQS_MEMOPT_BUILD */

#if !defined(_WIN32)
#define OQS_USE_PTHREADS 1
#endif

/* #undef OQS_USE_ADX_INSTRUCTIONS */
/* #undef OQS_USE_AES_INSTRUCTIONS */
/* #undef OQS_USE_AVX_INSTRUCTIONS */
/* #undef OQS_USE_AVX2_INSTRUCTIONS */
/* #undef OQS_USE_AVX512_INSTRUCTIONS */
/* #undef OQS_USE_BMI1_INSTRUCTIONS */
/* #undef OQS_USE_BMI2_INSTRUCTIONS */
/* #undef OQS_USE_PCLMULQDQ_INSTRUCTIONS */
/* #undef OQS_USE_VPCLMULQDQ_INSTRUCTIONS */
/* #undef OQS_USE_POPCNT_INSTRUCTIONS */
#if defined(__x86_64__) || defined(_M_X64)
#define OQS_USE_SSE_INSTRUCTIONS 1
#endif
#if defined(__x86_64__) || defined(_M_X64)
#define OQS_USE_SSE2_INSTRUCTIONS 1
#endif
/* #undef OQS_USE_SSE3_INSTRUCTIONS */

/* #undef OQS_USE_ARM_AES_INSTRUCTIONS */
/* #undef OQS_USE_ARM_SHA2_INSTRUCTIONS */
/* #undef OQS_USE_ARM_SHA3_INSTRUCTIONS */
/* #undef OQS_USE_ARM_NEON_INSTRUCTIONS */

/* #undef OQS_SPEED_USE_ARM_PMU */

/* #undef OQS_ENABLE_TEST_CONSTANT_TIME_VALGRIND */
/* #undef OQS_ENABLE_TEST_CONSTANT_TIME_MEMSAN */
/* #undef OQS_ENABLE_TEST_CONSTANT_TIME */

/* #undef OQS_ENABLE_SHA3_xkcp_low_avx2 */
/* #undef OQS_USE_SHA3_AVX512VL */

#define OQS_USE_CUPQC 0
#define OQS_USE_ICICLE 0

#if !defined(_WIN32)
#define OQS_ENABLE_KEM_BIKE 1
#endif
#if !defined(_WIN32)
#define OQS_ENABLE_KEM_bike_l1 1
#endif
#if !defined(_WIN32)
#define OQS_ENABLE_KEM_bike_l3 1
#endif
#if !defined(_WIN32)
#define OQS_ENABLE_KEM_bike_l5 1
#endif

#define OQS_ENABLE_KEM_FRODOKEM 1
#define OQS_ENABLE_KEM_frodokem_640_aes 1
#define OQS_ENABLE_KEM_frodokem_640_shake 1
#define OQS_ENABLE_KEM_frodokem_976_aes 1
#define OQS_ENABLE_KEM_frodokem_976_shake 1
#define OQS_ENABLE_KEM_frodokem_1344_aes 1
#define OQS_ENABLE_KEM_frodokem_1344_shake 1
#define OQS_ENABLE_KEM_efrodokem_640_aes 1
#define OQS_ENABLE_KEM_efrodokem_640_shake 1
#define OQS_ENABLE_KEM_efrodokem_976_aes 1
#define OQS_ENABLE_KEM_efrodokem_976_shake 1
#define OQS_ENABLE_KEM_efrodokem_1344_aes 1
#define OQS_ENABLE_KEM_efrodokem_1344_shake 1

#define OQS_ENABLE_KEM_NTRUPRIME 1
#define OQS_ENABLE_KEM_ntruprime_sntrup761 1

#define OQS_ENABLE_KEM_NTRU 1
#define OQS_ENABLE_KEM_ntru_hps2048509 1
/* #undef OQS_ENABLE_KEM_ntru_hps2048509_avx2 */
#define OQS_ENABLE_KEM_ntru_hps2048677 1
/* #undef OQS_ENABLE_KEM_ntru_hps2048677_avx2 */
#define OQS_ENABLE_KEM_ntru_hps4096821 1
/* #undef OQS_ENABLE_KEM_ntru_hps4096821_avx2 */
#define OQS_ENABLE_KEM_ntru_hps40961229 1
#define OQS_ENABLE_KEM_ntru_hrss701 1
/* #undef OQS_ENABLE_KEM_ntru_hrss701_avx2 */
#define OQS_ENABLE_KEM_ntru_hrss1373 1

///// OQS_COPY_FROM_UPSTREAM_FRAGMENT_ADD_ALG_ENABLE_DEFINES_START

/* #undef OQS_ENABLE_KEM_CLASSIC_MCELIECE */
/* #undef OQS_ENABLE_KEM_classic_mceliece_348864 */
/* #undef OQS_ENABLE_KEM_classic_mceliece_348864_avx2 */
/* #undef OQS_ENABLE_KEM_classic_mceliece_348864f */
/* #undef OQS_ENABLE_KEM_classic_mceliece_348864f_avx2 */
/* #undef OQS_ENABLE_KEM_classic_mceliece_460896 */
/* #undef OQS_ENABLE_KEM_classic_mceliece_460896_avx2 */
/* #undef OQS_ENABLE_KEM_classic_mceliece_460896f */
/* #undef OQS_ENABLE_KEM_classic_mceliece_460896f_avx2 */
/* #undef OQS_ENABLE_KEM_classic_mceliece_6688128 */
/* #undef OQS_ENABLE_KEM_classic_mceliece_6688128_avx2 */
/* #undef OQS_ENABLE_KEM_classic_mceliece_6688128f */
/* #undef OQS_ENABLE_KEM_classic_mceliece_6688128f_avx2 */
/* #undef OQS_ENABLE_KEM_classic_mceliece_6960119 */
/* #undef OQS_ENABLE_KEM_classic_mceliece_6960119_avx2 */
/* #undef OQS_ENABLE_KEM_classic_mceliece_6960119f */
/* #undef OQS_ENABLE_KEM_classic_mceliece_6960119f_avx2 */
/* #undef OQS_ENABLE_KEM_classic_mceliece_8192128 */
/* #undef OQS_ENABLE_KEM_classic_mceliece_8192128_avx2 */
/* #undef OQS_ENABLE_KEM_classic_mceliece_8192128f */
/* #undef OQS_ENABLE_KEM_classic_mceliece_8192128f_avx2 */

#define OQS_ENABLE_KEM_HQC 1
#define OQS_ENABLE_KEM_hqc_1 1
/* #undef OQS_ENABLE_KEM_hqc_1_x86_64 */
#define OQS_ENABLE_KEM_hqc_3 1
/* #undef OQS_ENABLE_KEM_hqc_3_x86_64 */
#define OQS_ENABLE_KEM_hqc_5 1
/* #undef OQS_ENABLE_KEM_hqc_5_x86_64 */

#define OQS_ENABLE_KEM_KYBER 1
#define OQS_ENABLE_KEM_kyber_512 1
/* #undef OQS_ENABLE_KEM_kyber_512_avx2 */
/* #undef OQS_ENABLE_KEM_kyber_512_aarch64 */
#define OQS_ENABLE_KEM_kyber_768 1
/* #undef OQS_ENABLE_KEM_kyber_768_avx2 */
/* #undef OQS_ENABLE_KEM_kyber_768_aarch64 */
#define OQS_ENABLE_KEM_kyber_1024 1
/* #undef OQS_ENABLE_KEM_kyber_1024_avx2 */
/* #undef OQS_ENABLE_KEM_kyber_1024_aarch64 */

#define OQS_ENABLE_KEM_ML_KEM 1
#define OQS_ENABLE_KEM_ml_kem_512 1
/* #undef OQS_ENABLE_KEM_ml_kem_512_x86_64 */
/* #undef OQS_ENABLE_KEM_ml_kem_512_aarch64 */
/* #undef OQS_ENABLE_KEM_ml_kem_512_cuda */
/* #undef OQS_ENABLE_KEM_ml_kem_512_icicle_cuda */
#define OQS_ENABLE_KEM_ml_kem_768 1
/* #undef OQS_ENABLE_KEM_ml_kem_768_x86_64 */
/* #undef OQS_ENABLE_KEM_ml_kem_768_aarch64 */
/* #undef OQS_ENABLE_KEM_ml_kem_768_cuda */
/* #undef OQS_ENABLE_KEM_ml_kem_768_icicle_cuda */
#define OQS_ENABLE_KEM_ml_kem_1024 1
/* #undef OQS_ENABLE_KEM_ml_kem_1024_x86_64 */
/* #undef OQS_ENABLE_KEM_ml_kem_1024_aarch64 */
/* #undef OQS_ENABLE_KEM_ml_kem_1024_cuda */
/* #undef OQS_ENABLE_KEM_ml_kem_1024_icicle_cuda */

#define OQS_ENABLE_SIG_ML_DSA 1
#define OQS_ENABLE_SIG_ml_dsa_44 1
/* #undef OQS_ENABLE_SIG_ml_dsa_44_x86_64 */
/* #undef OQS_ENABLE_SIG_ml_dsa_44_aarch64 */
#define OQS_ENABLE_SIG_ml_dsa_65 1
/* #undef OQS_ENABLE_SIG_ml_dsa_65_x86_64 */
/* #undef OQS_ENABLE_SIG_ml_dsa_65_aarch64 */
#define OQS_ENABLE_SIG_ml_dsa_87 1
/* #undef OQS_ENABLE_SIG_ml_dsa_87_x86_64 */
/* #undef OQS_ENABLE_SIG_ml_dsa_87_aarch64 */
#define OQS_ENABLE_SIG_ml_dsa_44_extmu 1
/* #undef OQS_ENABLE_SIG_ml_dsa_44_extmu_x86_64 */
/* #undef OQS_ENABLE_SIG_ml_dsa_44_extmu_aarch64 */
#define OQS_ENABLE_SIG_ml_dsa_65_extmu 1
/* #undef OQS_ENABLE_SIG_ml_dsa_65_extmu_x86_64 */
/* #undef OQS_ENABLE_SIG_ml_dsa_65_extmu_aarch64 */
#define OQS_ENABLE_SIG_ml_dsa_87_extmu 1
/* #undef OQS_ENABLE_SIG_ml_dsa_87_extmu_x86_64 */
/* #undef OQS_ENABLE_SIG_ml_dsa_87_extmu_aarch64 */

#define OQS_ENABLE_SIG_FALCON 1
#define OQS_ENABLE_SIG_falcon_512 1
/* #undef OQS_ENABLE_SIG_falcon_512_avx2 */
/* #undef OQS_ENABLE_SIG_falcon_512_aarch64 */
#define OQS_ENABLE_SIG_falcon_1024 1
/* #undef OQS_ENABLE_SIG_falcon_1024_avx2 */
/* #undef OQS_ENABLE_SIG_falcon_1024_aarch64 */
#define OQS_ENABLE_SIG_falcon_padded_512 1
/* #undef OQS_ENABLE_SIG_falcon_padded_512_avx2 */
/* #undef OQS_ENABLE_SIG_falcon_padded_512_aarch64 */
#define OQS_ENABLE_SIG_falcon_padded_1024 1
/* #undef OQS_ENABLE_SIG_falcon_padded_1024_avx2 */
/* #undef OQS_ENABLE_SIG_falcon_padded_1024_aarch64 */

#define OQS_ENABLE_SIG_MAYO 1
#define OQS_ENABLE_SIG_mayo_1 1
/* #undef OQS_ENABLE_SIG_mayo_1_avx2 */
/* #undef OQS_ENABLE_SIG_mayo_1_neon */
#define OQS_ENABLE_SIG_mayo_2 1
/* #undef OQS_ENABLE_SIG_mayo_2_avx2 */
/* #undef OQS_ENABLE_SIG_mayo_2_neon */
#define OQS_ENABLE_SIG_mayo_3 1
/* #undef OQS_ENABLE_SIG_mayo_3_avx2 */
/* #undef OQS_ENABLE_SIG_mayo_3_neon */
#define OQS_ENABLE_SIG_mayo_5 1
/* #undef OQS_ENABLE_SIG_mayo_5_avx2 */
/* #undef OQS_ENABLE_SIG_mayo_5_neon */

#define OQS_ENABLE_SIG_CROSS 1
#define OQS_ENABLE_SIG_cross_rsdp_128_balanced 1
/* #undef OQS_ENABLE_SIG_cross_rsdp_128_balanced_avx2 */
#define OQS_ENABLE_SIG_cross_rsdp_128_fast 1
/* #undef OQS_ENABLE_SIG_cross_rsdp_128_fast_avx2 */
#define OQS_ENABLE_SIG_cross_rsdp_128_small 1
/* #undef OQS_ENABLE_SIG_cross_rsdp_128_small_avx2 */
#define OQS_ENABLE_SIG_cross_rsdp_192_balanced 1
/* #undef OQS_ENABLE_SIG_cross_rsdp_192_balanced_avx2 */
#define OQS_ENABLE_SIG_cross_rsdp_192_fast 1
/* #undef OQS_ENABLE_SIG_cross_rsdp_192_fast_avx2 */
#define OQS_ENABLE_SIG_cross_rsdp_192_small 1
/* #undef OQS_ENABLE_SIG_cross_rsdp_192_small_avx2 */
#define OQS_ENABLE_SIG_cross_rsdp_256_balanced 1
/* #undef OQS_ENABLE_SIG_cross_rsdp_256_balanced_avx2 */
#define OQS_ENABLE_SIG_cross_rsdp_256_fast 1
/* #undef OQS_ENABLE_SIG_cross_rsdp_256_fast_avx2 */
#define OQS_ENABLE_SIG_cross_rsdp_256_small 1
/* #undef OQS_ENABLE_SIG_cross_rsdp_256_small_avx2 */
#define OQS_ENABLE_SIG_cross_rsdpg_128_balanced 1
/* #undef OQS_ENABLE_SIG_cross_rsdpg_128_balanced_avx2 */
#define OQS_ENABLE_SIG_cross_rsdpg_128_fast 1
/* #undef OQS_ENABLE_SIG_cross_rsdpg_128_fast_avx2 */
#define OQS_ENABLE_SIG_cross_rsdpg_128_small 1
/* #undef OQS_ENABLE_SIG_cross_rsdpg_128_small_avx2 */
#define OQS_ENABLE_SIG_cross_rsdpg_192_balanced 1
/* #undef OQS_ENABLE_SIG_cross_rsdpg_192_balanced_avx2 */
#define OQS_ENABLE_SIG_cross_rsdpg_192_fast 1
/* #undef OQS_ENABLE_SIG_cross_rsdpg_192_fast_avx2 */
#define OQS_ENABLE_SIG_cross_rsdpg_192_small 1
/* #undef OQS_ENABLE_SIG_cross_rsdpg_192_small_avx2 */
#define OQS_ENABLE_SIG_cross_rsdpg_256_balanced 1
/* #undef OQS_ENABLE_SIG_cross_rsdpg_256_balanced_avx2 */
#define OQS_ENABLE_SIG_cross_rsdpg_256_fast 1
/* #undef OQS_ENABLE_SIG_cross_rsdpg_256_fast_avx2 */
#define OQS_ENABLE_SIG_cross_rsdpg_256_small 1
/* #undef OQS_ENABLE_SIG_cross_rsdpg_256_small_avx2 */

#define OQS_ENABLE_SIG_QRUOV 1
#define OQS_ENABLE_SIG_qruov_1q7L10aes 1
/* #undef OQS_ENABLE_SIG_qruov_1q7L10aes_opt */
/* #undef OQS_ENABLE_SIG_qruov_1q7L10aes_avx2 */
#define OQS_ENABLE_SIG_qruov_1q7L10shake 1
/* #undef OQS_ENABLE_SIG_qruov_1q7L10shake_opt */
/* #undef OQS_ENABLE_SIG_qruov_1q7L10shake_avx2 */
#define OQS_ENABLE_SIG_qruov_1q31L3aes 1
/* #undef OQS_ENABLE_SIG_qruov_1q31L3aes_opt */
/* #undef OQS_ENABLE_SIG_qruov_1q31L3aes_avx2 */
#define OQS_ENABLE_SIG_qruov_1q31L3shake 1
/* #undef OQS_ENABLE_SIG_qruov_1q31L3shake_opt */
/* #undef OQS_ENABLE_SIG_qruov_1q31L3shake_avx2 */
#define OQS_ENABLE_SIG_qruov_1q31L10aes 1
/* #undef OQS_ENABLE_SIG_qruov_1q31L10aes_opt */
/* #undef OQS_ENABLE_SIG_qruov_1q31L10aes_avx2 */
#define OQS_ENABLE_SIG_qruov_1q31L10shake 1
/* #undef OQS_ENABLE_SIG_qruov_1q31L10shake_opt */
/* #undef OQS_ENABLE_SIG_qruov_1q31L10shake_avx2 */
#define OQS_ENABLE_SIG_qruov_1q127L3aes 1
/* #undef OQS_ENABLE_SIG_qruov_1q127L3aes_opt */
/* #undef OQS_ENABLE_SIG_qruov_1q127L3aes_avx2 */
#define OQS_ENABLE_SIG_qruov_1q127L3shake 1
/* #undef OQS_ENABLE_SIG_qruov_1q127L3shake_opt */
/* #undef OQS_ENABLE_SIG_qruov_1q127L3shake_avx2 */
#define OQS_ENABLE_SIG_qruov_1q127L10aes 1
/* #undef OQS_ENABLE_SIG_qruov_1q127L10aes_opt */
/* #undef OQS_ENABLE_SIG_qruov_1q127L10aes_avx2 */
#define OQS_ENABLE_SIG_qruov_1q127L10shake 1
/* #undef OQS_ENABLE_SIG_qruov_1q127L10shake_opt */
/* #undef OQS_ENABLE_SIG_qruov_1q127L10shake_avx2 */
#define OQS_ENABLE_SIG_qruov_3q7L10aes 1
/* #undef OQS_ENABLE_SIG_qruov_3q7L10aes_opt */
/* #undef OQS_ENABLE_SIG_qruov_3q7L10aes_avx2 */
#define OQS_ENABLE_SIG_qruov_3q7L10shake 1
/* #undef OQS_ENABLE_SIG_qruov_3q7L10shake_opt */
/* #undef OQS_ENABLE_SIG_qruov_3q7L10shake_avx2 */
#define OQS_ENABLE_SIG_qruov_3q31L3aes 1
/* #undef OQS_ENABLE_SIG_qruov_3q31L3aes_opt */
/* #undef OQS_ENABLE_SIG_qruov_3q31L3aes_avx2 */
#define OQS_ENABLE_SIG_qruov_3q31L3shake 1
/* #undef OQS_ENABLE_SIG_qruov_3q31L3shake_opt */
/* #undef OQS_ENABLE_SIG_qruov_3q31L3shake_avx2 */
#define OQS_ENABLE_SIG_qruov_3q31L10aes 1
/* #undef OQS_ENABLE_SIG_qruov_3q31L10aes_opt */
/* #undef OQS_ENABLE_SIG_qruov_3q31L10aes_avx2 */
#define OQS_ENABLE_SIG_qruov_3q31L10shake 1
/* #undef OQS_ENABLE_SIG_qruov_3q31L10shake_opt */
/* #undef OQS_ENABLE_SIG_qruov_3q31L10shake_avx2 */
#define OQS_ENABLE_SIG_qruov_3q127L3aes 1
/* #undef OQS_ENABLE_SIG_qruov_3q127L3aes_opt */
/* #undef OQS_ENABLE_SIG_qruov_3q127L3aes_avx2 */
#define OQS_ENABLE_SIG_qruov_3q127L3shake 1
/* #undef OQS_ENABLE_SIG_qruov_3q127L3shake_opt */
/* #undef OQS_ENABLE_SIG_qruov_3q127L3shake_avx2 */
#define OQS_ENABLE_SIG_qruov_3q127L10aes 1
/* #undef OQS_ENABLE_SIG_qruov_3q127L10aes_opt */
/* #undef OQS_ENABLE_SIG_qruov_3q127L10aes_avx2 */
#define OQS_ENABLE_SIG_qruov_3q127L10shake 1
/* #undef OQS_ENABLE_SIG_qruov_3q127L10shake_opt */
/* #undef OQS_ENABLE_SIG_qruov_3q127L10shake_avx2 */
#define OQS_ENABLE_SIG_qruov_5q7L10aes 1
/* #undef OQS_ENABLE_SIG_qruov_5q7L10aes_opt */
/* #undef OQS_ENABLE_SIG_qruov_5q7L10aes_avx2 */
#define OQS_ENABLE_SIG_qruov_5q7L10shake 1
/* #undef OQS_ENABLE_SIG_qruov_5q7L10shake_opt */
/* #undef OQS_ENABLE_SIG_qruov_5q7L10shake_avx2 */
#define OQS_ENABLE_SIG_qruov_5q31L3aes 1
/* #undef OQS_ENABLE_SIG_qruov_5q31L3aes_opt */
/* #undef OQS_ENABLE_SIG_qruov_5q31L3aes_avx2 */
#define OQS_ENABLE_SIG_qruov_5q31L3shake 1
/* #undef OQS_ENABLE_SIG_qruov_5q31L3shake_opt */
/* #undef OQS_ENABLE_SIG_qruov_5q31L3shake_avx2 */
#define OQS_ENABLE_SIG_qruov_5q31L10aes 1
/* #undef OQS_ENABLE_SIG_qruov_5q31L10aes_opt */
/* #undef OQS_ENABLE_SIG_qruov_5q31L10aes_avx2 */
#define OQS_ENABLE_SIG_qruov_5q31L10shake 1
/* #undef OQS_ENABLE_SIG_qruov_5q31L10shake_opt */
/* #undef OQS_ENABLE_SIG_qruov_5q31L10shake_avx2 */
#define OQS_ENABLE_SIG_qruov_5q127L3aes 1
/* #undef OQS_ENABLE_SIG_qruov_5q127L3aes_opt */
/* #undef OQS_ENABLE_SIG_qruov_5q127L3aes_avx2 */
#define OQS_ENABLE_SIG_qruov_5q127L3shake 1
/* #undef OQS_ENABLE_SIG_qruov_5q127L3shake_opt */
/* #undef OQS_ENABLE_SIG_qruov_5q127L3shake_avx2 */
#define OQS_ENABLE_SIG_qruov_5q127L10aes 1
/* #undef OQS_ENABLE_SIG_qruov_5q127L10aes_opt */
/* #undef OQS_ENABLE_SIG_qruov_5q127L10aes_avx2 */
#define OQS_ENABLE_SIG_qruov_5q127L10shake 1
/* #undef OQS_ENABLE_SIG_qruov_5q127L10shake_opt */
/* #undef OQS_ENABLE_SIG_qruov_5q127L10shake_avx2 */

#define OQS_ENABLE_SIG_UOV 1
#define OQS_ENABLE_SIG_uov_ov_Is 1
/* #undef OQS_ENABLE_SIG_uov_ov_Is_neon */
/* #undef OQS_ENABLE_SIG_uov_ov_Is_avx2 */
#define OQS_ENABLE_SIG_uov_ov_Ip 1
/* #undef OQS_ENABLE_SIG_uov_ov_Ip_neon */
/* #undef OQS_ENABLE_SIG_uov_ov_Ip_avx2 */
#define OQS_ENABLE_SIG_uov_ov_III 1
/* #undef OQS_ENABLE_SIG_uov_ov_III_neon */
/* #undef OQS_ENABLE_SIG_uov_ov_III_avx2 */
#define OQS_ENABLE_SIG_uov_ov_V 1
/* #undef OQS_ENABLE_SIG_uov_ov_V_neon */
/* #undef OQS_ENABLE_SIG_uov_ov_V_avx2 */
#define OQS_ENABLE_SIG_uov_ov_Is_pkc 1
/* #undef OQS_ENABLE_SIG_uov_ov_Is_pkc_neon */
/* #undef OQS_ENABLE_SIG_uov_ov_Is_pkc_avx2 */
#define OQS_ENABLE_SIG_uov_ov_Ip_pkc 1
/* #undef OQS_ENABLE_SIG_uov_ov_Ip_pkc_neon */
/* #undef OQS_ENABLE_SIG_uov_ov_Ip_pkc_avx2 */
#define OQS_ENABLE_SIG_uov_ov_III_pkc 1
/* #undef OQS_ENABLE_SIG_uov_ov_III_pkc_neon */
/* #undef OQS_ENABLE_SIG_uov_ov_III_pkc_avx2 */
#define OQS_ENABLE_SIG_uov_ov_V_pkc 1
/* #undef OQS_ENABLE_SIG_uov_ov_V_pkc_neon */
/* #undef OQS_ENABLE_SIG_uov_ov_V_pkc_avx2 */
#define OQS_ENABLE_SIG_uov_ov_Is_pkc_skc 1
/* #undef OQS_ENABLE_SIG_uov_ov_Is_pkc_skc_neon */
/* #undef OQS_ENABLE_SIG_uov_ov_Is_pkc_skc_avx2 */
#define OQS_ENABLE_SIG_uov_ov_Ip_pkc_skc 1
/* #undef OQS_ENABLE_SIG_uov_ov_Ip_pkc_skc_neon */
/* #undef OQS_ENABLE_SIG_uov_ov_Ip_pkc_skc_avx2 */
#define OQS_ENABLE_SIG_uov_ov_III_pkc_skc 1
/* #undef OQS_ENABLE_SIG_uov_ov_III_pkc_skc_neon */
/* #undef OQS_ENABLE_SIG_uov_ov_III_pkc_skc_avx2 */
#define OQS_ENABLE_SIG_uov_ov_V_pkc_skc 1
/* #undef OQS_ENABLE_SIG_uov_ov_V_pkc_skc_neon */
/* #undef OQS_ENABLE_SIG_uov_ov_V_pkc_skc_avx2 */

#define OQS_ENABLE_SIG_SNOVA 1
#define OQS_ENABLE_SIG_snova_SNOVA_I_K 1
/* #undef OQS_ENABLE_SIG_snova_SNOVA_I_K_memopt */
/* #undef OQS_ENABLE_SIG_snova_SNOVA_I_K_avx2 */
/* #undef OQS_ENABLE_SIG_snova_SNOVA_I_K_neon */
#define OQS_ENABLE_SIG_snova_SNOVA_I_K_AES 1
/* #undef OQS_ENABLE_SIG_snova_SNOVA_I_K_AES_memopt */
/* #undef OQS_ENABLE_SIG_snova_SNOVA_I_K_AES_avx2 */
/* #undef OQS_ENABLE_SIG_snova_SNOVA_I_K_AES_neon */
#define OQS_ENABLE_SIG_snova_SNOVA_I_B 1
/* #undef OQS_ENABLE_SIG_snova_SNOVA_I_B_memopt */
/* #undef OQS_ENABLE_SIG_snova_SNOVA_I_B_avx2 */
/* #undef OQS_ENABLE_SIG_snova_SNOVA_I_B_neon */
#define OQS_ENABLE_SIG_snova_SNOVA_I_B_AES 1
/* #undef OQS_ENABLE_SIG_snova_SNOVA_I_B_AES_memopt */
/* #undef OQS_ENABLE_SIG_snova_SNOVA_I_B_AES_avx2 */
/* #undef OQS_ENABLE_SIG_snova_SNOVA_I_B_AES_neon */
#define OQS_ENABLE_SIG_snova_SNOVA_I_S 1
/* #undef OQS_ENABLE_SIG_snova_SNOVA_I_S_memopt */
/* #undef OQS_ENABLE_SIG_snova_SNOVA_I_S_avx2 */
/* #undef OQS_ENABLE_SIG_snova_SNOVA_I_S_neon */
#define OQS_ENABLE_SIG_snova_SNOVA_I_S_AES 1
/* #undef OQS_ENABLE_SIG_snova_SNOVA_I_S_AES_memopt */
/* #undef OQS_ENABLE_SIG_snova_SNOVA_I_S_AES_avx2 */
/* #undef OQS_ENABLE_SIG_snova_SNOVA_I_S_AES_neon */
#define OQS_ENABLE_SIG_snova_SNOVA_III_K 1
/* #undef OQS_ENABLE_SIG_snova_SNOVA_III_K_memopt */
/* #undef OQS_ENABLE_SIG_snova_SNOVA_III_K_avx2 */
/* #undef OQS_ENABLE_SIG_snova_SNOVA_III_K_neon */
#define OQS_ENABLE_SIG_snova_SNOVA_III_K_AES 1
/* #undef OQS_ENABLE_SIG_snova_SNOVA_III_K_AES_memopt */
/* #undef OQS_ENABLE_SIG_snova_SNOVA_III_K_AES_avx2 */
/* #undef OQS_ENABLE_SIG_snova_SNOVA_III_K_AES_neon */
#define OQS_ENABLE_SIG_snova_SNOVA_III_B 1
/* #undef OQS_ENABLE_SIG_snova_SNOVA_III_B_memopt */
/* #undef OQS_ENABLE_SIG_snova_SNOVA_III_B_avx2 */
/* #undef OQS_ENABLE_SIG_snova_SNOVA_III_B_neon */
#define OQS_ENABLE_SIG_snova_SNOVA_III_B_AES 1
/* #undef OQS_ENABLE_SIG_snova_SNOVA_III_B_AES_memopt */
/* #undef OQS_ENABLE_SIG_snova_SNOVA_III_B_AES_avx2 */
/* #undef OQS_ENABLE_SIG_snova_SNOVA_III_B_AES_neon */
#define OQS_ENABLE_SIG_snova_SNOVA_III_S 1
/* #undef OQS_ENABLE_SIG_snova_SNOVA_III_S_memopt */
/* #undef OQS_ENABLE_SIG_snova_SNOVA_III_S_avx2 */
/* #undef OQS_ENABLE_SIG_snova_SNOVA_III_S_neon */
#define OQS_ENABLE_SIG_snova_SNOVA_III_S_AES 1
/* #undef OQS_ENABLE_SIG_snova_SNOVA_III_S_AES_memopt */
/* #undef OQS_ENABLE_SIG_snova_SNOVA_III_S_AES_avx2 */
/* #undef OQS_ENABLE_SIG_snova_SNOVA_III_S_AES_neon */
#define OQS_ENABLE_SIG_snova_SNOVA_V_K 1
/* #undef OQS_ENABLE_SIG_snova_SNOVA_V_K_memopt */
/* #undef OQS_ENABLE_SIG_snova_SNOVA_V_K_avx2 */
/* #undef OQS_ENABLE_SIG_snova_SNOVA_V_K_neon */
#define OQS_ENABLE_SIG_snova_SNOVA_V_K_AES 1
/* #undef OQS_ENABLE_SIG_snova_SNOVA_V_K_AES_memopt */
/* #undef OQS_ENABLE_SIG_snova_SNOVA_V_K_AES_avx2 */
/* #undef OQS_ENABLE_SIG_snova_SNOVA_V_K_AES_neon */
#define OQS_ENABLE_SIG_snova_SNOVA_V_B 1
/* #undef OQS_ENABLE_SIG_snova_SNOVA_V_B_memopt */
/* #undef OQS_ENABLE_SIG_snova_SNOVA_V_B_avx2 */
/* #undef OQS_ENABLE_SIG_snova_SNOVA_V_B_neon */
#define OQS_ENABLE_SIG_snova_SNOVA_V_B_AES 1
/* #undef OQS_ENABLE_SIG_snova_SNOVA_V_B_AES_memopt */
/* #undef OQS_ENABLE_SIG_snova_SNOVA_V_B_AES_avx2 */
/* #undef OQS_ENABLE_SIG_snova_SNOVA_V_B_AES_neon */
#define OQS_ENABLE_SIG_snova_SNOVA_V_S 1
/* #undef OQS_ENABLE_SIG_snova_SNOVA_V_S_memopt */
/* #undef OQS_ENABLE_SIG_snova_SNOVA_V_S_avx2 */
/* #undef OQS_ENABLE_SIG_snova_SNOVA_V_S_neon */
#define OQS_ENABLE_SIG_snova_SNOVA_V_S_AES 1
/* #undef OQS_ENABLE_SIG_snova_SNOVA_V_S_AES_memopt */
/* #undef OQS_ENABLE_SIG_snova_SNOVA_V_S_AES_avx2 */
/* #undef OQS_ENABLE_SIG_snova_SNOVA_V_S_AES_neon */

#define OQS_ENABLE_SIG_MQOM 1
#define OQS_ENABLE_SIG_mqom_mqom3_cat1_gf16_fast_ct 1
/* #undef OQS_ENABLE_SIG_mqom_mqom3_cat1_gf16_fast_ct_memopt */
/* #undef OQS_ENABLE_SIG_mqom_mqom3_cat1_gf16_fast_ct_avx2 */
/* #undef OQS_ENABLE_SIG_mqom_mqom3_cat1_gf16_fast_ct_neon */
#define OQS_ENABLE_SIG_mqom_mqom3_cat1_gf16_fast_ot 1
/* #undef OQS_ENABLE_SIG_mqom_mqom3_cat1_gf16_fast_ot_memopt */
/* #undef OQS_ENABLE_SIG_mqom_mqom3_cat1_gf16_fast_ot_avx2 */
/* #undef OQS_ENABLE_SIG_mqom_mqom3_cat1_gf16_fast_ot_neon */
#define OQS_ENABLE_SIG_mqom_mqom3_cat1_gf16_short_ct 1
/* #undef OQS_ENABLE_SIG_mqom_mqom3_cat1_gf16_short_ct_memopt */
/* #undef OQS_ENABLE_SIG_mqom_mqom3_cat1_gf16_short_ct_avx2 */
/* #undef OQS_ENABLE_SIG_mqom_mqom3_cat1_gf16_short_ct_neon */
#define OQS_ENABLE_SIG_mqom_mqom3_cat1_gf16_short_ot 1
/* #undef OQS_ENABLE_SIG_mqom_mqom3_cat1_gf16_short_ot_memopt */
/* #undef OQS_ENABLE_SIG_mqom_mqom3_cat1_gf16_short_ot_avx2 */
/* #undef OQS_ENABLE_SIG_mqom_mqom3_cat1_gf16_short_ot_neon */
#define OQS_ENABLE_SIG_mqom_mqom3_cat1_gf2_shorter_ct 1
/* #undef OQS_ENABLE_SIG_mqom_mqom3_cat1_gf2_shorter_ct_memopt */
/* #undef OQS_ENABLE_SIG_mqom_mqom3_cat1_gf2_shorter_ct_avx2 */
/* #undef OQS_ENABLE_SIG_mqom_mqom3_cat1_gf2_shorter_ct_neon */
#define OQS_ENABLE_SIG_mqom_mqom3_cat1_gf2_shorter_ot 1
/* #undef OQS_ENABLE_SIG_mqom_mqom3_cat1_gf2_shorter_ot_memopt */
/* #undef OQS_ENABLE_SIG_mqom_mqom3_cat1_gf2_shorter_ot_avx2 */
/* #undef OQS_ENABLE_SIG_mqom_mqom3_cat1_gf2_shorter_ot_neon */
#define OQS_ENABLE_SIG_mqom_mqom3_cat3_gf16_fast_ct 1
/* #undef OQS_ENABLE_SIG_mqom_mqom3_cat3_gf16_fast_ct_memopt */
/* #undef OQS_ENABLE_SIG_mqom_mqom3_cat3_gf16_fast_ct_avx2 */
/* #undef OQS_ENABLE_SIG_mqom_mqom3_cat3_gf16_fast_ct_neon */
#define OQS_ENABLE_SIG_mqom_mqom3_cat3_gf16_fast_ot 1
/* #undef OQS_ENABLE_SIG_mqom_mqom3_cat3_gf16_fast_ot_memopt */
/* #undef OQS_ENABLE_SIG_mqom_mqom3_cat3_gf16_fast_ot_avx2 */
/* #undef OQS_ENABLE_SIG_mqom_mqom3_cat3_gf16_fast_ot_neon */
#define OQS_ENABLE_SIG_mqom_mqom3_cat3_gf16_short_ct 1
/* #undef OQS_ENABLE_SIG_mqom_mqom3_cat3_gf16_short_ct_memopt */
/* #undef OQS_ENABLE_SIG_mqom_mqom3_cat3_gf16_short_ct_avx2 */
/* #undef OQS_ENABLE_SIG_mqom_mqom3_cat3_gf16_short_ct_neon */
#define OQS_ENABLE_SIG_mqom_mqom3_cat3_gf16_short_ot 1
/* #undef OQS_ENABLE_SIG_mqom_mqom3_cat3_gf16_short_ot_memopt */
/* #undef OQS_ENABLE_SIG_mqom_mqom3_cat3_gf16_short_ot_avx2 */
/* #undef OQS_ENABLE_SIG_mqom_mqom3_cat3_gf16_short_ot_neon */
#define OQS_ENABLE_SIG_mqom_mqom3_cat3_gf2_shorter_ct 1
/* #undef OQS_ENABLE_SIG_mqom_mqom3_cat3_gf2_shorter_ct_memopt */
/* #undef OQS_ENABLE_SIG_mqom_mqom3_cat3_gf2_shorter_ct_avx2 */
/* #undef OQS_ENABLE_SIG_mqom_mqom3_cat3_gf2_shorter_ct_neon */
#define OQS_ENABLE_SIG_mqom_mqom3_cat3_gf2_shorter_ot 1
/* #undef OQS_ENABLE_SIG_mqom_mqom3_cat3_gf2_shorter_ot_memopt */
/* #undef OQS_ENABLE_SIG_mqom_mqom3_cat3_gf2_shorter_ot_avx2 */
/* #undef OQS_ENABLE_SIG_mqom_mqom3_cat3_gf2_shorter_ot_neon */
#define OQS_ENABLE_SIG_mqom_mqom3_cat5_gf16_fast_ct 1
/* #undef OQS_ENABLE_SIG_mqom_mqom3_cat5_gf16_fast_ct_memopt */
/* #undef OQS_ENABLE_SIG_mqom_mqom3_cat5_gf16_fast_ct_avx2 */
/* #undef OQS_ENABLE_SIG_mqom_mqom3_cat5_gf16_fast_ct_neon */
#define OQS_ENABLE_SIG_mqom_mqom3_cat5_gf16_fast_ot 1
/* #undef OQS_ENABLE_SIG_mqom_mqom3_cat5_gf16_fast_ot_memopt */
/* #undef OQS_ENABLE_SIG_mqom_mqom3_cat5_gf16_fast_ot_avx2 */
/* #undef OQS_ENABLE_SIG_mqom_mqom3_cat5_gf16_fast_ot_neon */
#define OQS_ENABLE_SIG_mqom_mqom3_cat5_gf16_short_ct 1
/* #undef OQS_ENABLE_SIG_mqom_mqom3_cat5_gf16_short_ct_memopt */
/* #undef OQS_ENABLE_SIG_mqom_mqom3_cat5_gf16_short_ct_avx2 */
/* #undef OQS_ENABLE_SIG_mqom_mqom3_cat5_gf16_short_ct_neon */
#define OQS_ENABLE_SIG_mqom_mqom3_cat5_gf16_short_ot 1
/* #undef OQS_ENABLE_SIG_mqom_mqom3_cat5_gf16_short_ot_memopt */
/* #undef OQS_ENABLE_SIG_mqom_mqom3_cat5_gf16_short_ot_avx2 */
/* #undef OQS_ENABLE_SIG_mqom_mqom3_cat5_gf16_short_ot_neon */
#define OQS_ENABLE_SIG_mqom_mqom3_cat5_gf2_shorter_ct 1
/* #undef OQS_ENABLE_SIG_mqom_mqom3_cat5_gf2_shorter_ct_memopt */
/* #undef OQS_ENABLE_SIG_mqom_mqom3_cat5_gf2_shorter_ct_avx2 */
/* #undef OQS_ENABLE_SIG_mqom_mqom3_cat5_gf2_shorter_ct_neon */
#define OQS_ENABLE_SIG_mqom_mqom3_cat5_gf2_shorter_ot 1
/* #undef OQS_ENABLE_SIG_mqom_mqom3_cat5_gf2_shorter_ot_memopt */
/* #undef OQS_ENABLE_SIG_mqom_mqom3_cat5_gf2_shorter_ot_avx2 */
/* #undef OQS_ENABLE_SIG_mqom_mqom3_cat5_gf2_shorter_ot_neon */

#if !defined(_WIN32)
#define OQS_ENABLE_SIG_SDITH 1
#endif
#if !defined(_WIN32)
#define OQS_ENABLE_SIG_sdith_l1_gf2_short 1
#endif
/* #undef OQS_ENABLE_SIG_sdith_l1_gf2_short_avx2 */
#if !defined(_WIN32)
#define OQS_ENABLE_SIG_sdith_l1_gf2_short_cipherpow 1
#endif
/* #undef OQS_ENABLE_SIG_sdith_l1_gf2_short_cipherpow_avx2 */
#if !defined(_WIN32)
#define OQS_ENABLE_SIG_sdith_l1_gf2_fast 1
#endif
/* #undef OQS_ENABLE_SIG_sdith_l1_gf2_fast_avx2 */
#if !defined(_WIN32)
#define OQS_ENABLE_SIG_sdith_l1_gf2_fast_cipherpow 1
#endif
/* #undef OQS_ENABLE_SIG_sdith_l1_gf2_fast_cipherpow_avx2 */
#if !defined(_WIN32)
#define OQS_ENABLE_SIG_sdith_l3_gf2_short 1
#endif
/* #undef OQS_ENABLE_SIG_sdith_l3_gf2_short_avx2 */
#if !defined(_WIN32)
#define OQS_ENABLE_SIG_sdith_l3_gf2_short_cipherpow 1
#endif
/* #undef OQS_ENABLE_SIG_sdith_l3_gf2_short_cipherpow_avx2 */
#if !defined(_WIN32)
#define OQS_ENABLE_SIG_sdith_l3_gf2_fast 1
#endif
/* #undef OQS_ENABLE_SIG_sdith_l3_gf2_fast_avx2 */
#if !defined(_WIN32)
#define OQS_ENABLE_SIG_sdith_l3_gf2_fast_cipherpow 1
#endif
/* #undef OQS_ENABLE_SIG_sdith_l3_gf2_fast_cipherpow_avx2 */
#if !defined(_WIN32)
#define OQS_ENABLE_SIG_sdith_l5_gf2_short 1
#endif
/* #undef OQS_ENABLE_SIG_sdith_l5_gf2_short_avx2 */
#if !defined(_WIN32)
#define OQS_ENABLE_SIG_sdith_l5_gf2_short_cipherpow 1
#endif
/* #undef OQS_ENABLE_SIG_sdith_l5_gf2_short_cipherpow_avx2 */
#if !defined(_WIN32)
#define OQS_ENABLE_SIG_sdith_l5_gf2_fast 1
#endif
/* #undef OQS_ENABLE_SIG_sdith_l5_gf2_fast_avx2 */
#if !defined(_WIN32)
#define OQS_ENABLE_SIG_sdith_l5_gf2_fast_cipherpow 1
#endif
/* #undef OQS_ENABLE_SIG_sdith_l5_gf2_fast_cipherpow_avx2 */

#define OQS_ENABLE_SIG_SQISIGN 1
#define OQS_ENABLE_SIG_sqisign_p324_3 1
/* #undef OQS_ENABLE_SIG_sqisign_p324_3_broadwell */
/* #undef OQS_ENABLE_SIG_sqisign_p324_3_arm64 */
#define OQS_ENABLE_SIG_sqisign_p500_27 1
/* #undef OQS_ENABLE_SIG_sqisign_p500_27_broadwell */
/* #undef OQS_ENABLE_SIG_sqisign_p500_27_arm64 */
#define OQS_ENABLE_SIG_sqisign_p664_17 1
/* #undef OQS_ENABLE_SIG_sqisign_p664_17_broadwell */
/* #undef OQS_ENABLE_SIG_sqisign_p664_17_arm64 */

#define OQS_ENABLE_SIG_FAEST 1
#define OQS_ENABLE_SIG_faest_128s 1
#define OQS_ENABLE_SIG_faest_128f 1
#define OQS_ENABLE_SIG_faest_em_128s 1
#define OQS_ENABLE_SIG_faest_em_128f 1
#define OQS_ENABLE_SIG_faest_192s 1
#define OQS_ENABLE_SIG_faest_192f 1
#define OQS_ENABLE_SIG_faest_em_192s 1
#define OQS_ENABLE_SIG_faest_em_192f 1
#define OQS_ENABLE_SIG_faest_256s 1
#define OQS_ENABLE_SIG_faest_256f 1
#define OQS_ENABLE_SIG_faest_em_256s 1
#define OQS_ENABLE_SIG_faest_em_256f 1
///// OQS_COPY_FROM_UPSTREAM_FRAGMENT_ADD_ALG_ENABLE_DEFINES_END
///// OQS_COPY_FROM_SLH_DSA_FRAGMENT_ADD_ALG_ENABLE_DEFINES_START
#define OQS_ENABLE_SIG_SLH_DSA 1
#define OQS_ENABLE_SIG_slh_dsa_pure_sha2_128s 1
#define OQS_ENABLE_SIG_slh_dsa_pure_sha2_128f 1
#define OQS_ENABLE_SIG_slh_dsa_pure_sha2_192s 1
#define OQS_ENABLE_SIG_slh_dsa_pure_sha2_192f 1
#define OQS_ENABLE_SIG_slh_dsa_pure_sha2_256s 1
#define OQS_ENABLE_SIG_slh_dsa_pure_sha2_256f 1
#define OQS_ENABLE_SIG_slh_dsa_pure_shake_128s 1
#define OQS_ENABLE_SIG_slh_dsa_pure_shake_128f 1
#define OQS_ENABLE_SIG_slh_dsa_pure_shake_192s 1
#define OQS_ENABLE_SIG_slh_dsa_pure_shake_192f 1
#define OQS_ENABLE_SIG_slh_dsa_pure_shake_256s 1
#define OQS_ENABLE_SIG_slh_dsa_pure_shake_256f 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_224_prehash_sha2_128s 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_224_prehash_sha2_128f 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_224_prehash_sha2_192s 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_224_prehash_sha2_192f 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_224_prehash_sha2_256s 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_224_prehash_sha2_256f 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_224_prehash_shake_128s 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_224_prehash_shake_128f 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_224_prehash_shake_192s 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_224_prehash_shake_192f 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_224_prehash_shake_256s 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_224_prehash_shake_256f 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_256_prehash_sha2_128s 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_256_prehash_sha2_128f 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_256_prehash_sha2_192s 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_256_prehash_sha2_192f 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_256_prehash_sha2_256s 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_256_prehash_sha2_256f 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_256_prehash_shake_128s 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_256_prehash_shake_128f 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_256_prehash_shake_192s 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_256_prehash_shake_192f 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_256_prehash_shake_256s 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_256_prehash_shake_256f 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_384_prehash_sha2_128s 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_384_prehash_sha2_128f 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_384_prehash_sha2_192s 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_384_prehash_sha2_192f 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_384_prehash_sha2_256s 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_384_prehash_sha2_256f 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_384_prehash_shake_128s 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_384_prehash_shake_128f 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_384_prehash_shake_192s 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_384_prehash_shake_192f 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_384_prehash_shake_256s 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_384_prehash_shake_256f 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_512_prehash_sha2_128s 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_512_prehash_sha2_128f 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_512_prehash_sha2_192s 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_512_prehash_sha2_192f 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_512_prehash_sha2_256s 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_512_prehash_sha2_256f 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_512_prehash_shake_128s 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_512_prehash_shake_128f 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_512_prehash_shake_192s 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_512_prehash_shake_192f 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_512_prehash_shake_256s 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_512_prehash_shake_256f 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_512_224_prehash_sha2_128s 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_512_224_prehash_sha2_128f 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_512_224_prehash_sha2_192s 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_512_224_prehash_sha2_192f 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_512_224_prehash_sha2_256s 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_512_224_prehash_sha2_256f 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_512_224_prehash_shake_128s 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_512_224_prehash_shake_128f 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_512_224_prehash_shake_192s 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_512_224_prehash_shake_192f 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_512_224_prehash_shake_256s 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_512_224_prehash_shake_256f 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_512_256_prehash_sha2_128s 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_512_256_prehash_sha2_128f 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_512_256_prehash_sha2_192s 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_512_256_prehash_sha2_192f 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_512_256_prehash_sha2_256s 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_512_256_prehash_sha2_256f 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_512_256_prehash_shake_128s 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_512_256_prehash_shake_128f 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_512_256_prehash_shake_192s 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_512_256_prehash_shake_192f 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_512_256_prehash_shake_256s 1
#define OQS_ENABLE_SIG_slh_dsa_sha2_512_256_prehash_shake_256f 1
#define OQS_ENABLE_SIG_slh_dsa_sha3_224_prehash_sha2_128s 1
#define OQS_ENABLE_SIG_slh_dsa_sha3_224_prehash_sha2_128f 1
#define OQS_ENABLE_SIG_slh_dsa_sha3_224_prehash_sha2_192s 1
#define OQS_ENABLE_SIG_slh_dsa_sha3_224_prehash_sha2_192f 1
#define OQS_ENABLE_SIG_slh_dsa_sha3_224_prehash_sha2_256s 1
#define OQS_ENABLE_SIG_slh_dsa_sha3_224_prehash_sha2_256f 1
#define OQS_ENABLE_SIG_slh_dsa_sha3_224_prehash_shake_128s 1
#define OQS_ENABLE_SIG_slh_dsa_sha3_224_prehash_shake_128f 1
#define OQS_ENABLE_SIG_slh_dsa_sha3_224_prehash_shake_192s 1
#define OQS_ENABLE_SIG_slh_dsa_sha3_224_prehash_shake_192f 1
#define OQS_ENABLE_SIG_slh_dsa_sha3_224_prehash_shake_256s 1
#define OQS_ENABLE_SIG_slh_dsa_sha3_224_prehash_shake_256f 1
#define OQS_ENABLE_SIG_slh_dsa_sha3_256_prehash_sha2_128s 1
#define OQS_ENABLE_SIG_slh_dsa_sha3_256_prehash_sha2_128f 1
#define OQS_ENABLE_SIG_slh_dsa_sha3_256_prehash_sha2_192s 1
#define OQS_ENABLE_SIG_slh_dsa_sha3_256_prehash_sha2_192f 1
#define OQS_ENABLE_SIG_slh_dsa_sha3_256_prehash_sha2_256s 1
#define OQS_ENABLE_SIG_slh_dsa_sha3_256_prehash_sha2_256f 1
#define OQS_ENABLE_SIG_slh_dsa_sha3_256_prehash_shake_128s 1
#define OQS_ENABLE_SIG_slh_dsa_sha3_256_prehash_shake_128f 1
#define OQS_ENABLE_SIG_slh_dsa_sha3_256_prehash_shake_192s 1
#define OQS_ENABLE_SIG_slh_dsa_sha3_256_prehash_shake_192f 1
#define OQS_ENABLE_SIG_slh_dsa_sha3_256_prehash_shake_256s 1
#define OQS_ENABLE_SIG_slh_dsa_sha3_256_prehash_shake_256f 1
#define OQS_ENABLE_SIG_slh_dsa_sha3_384_prehash_sha2_128s 1
#define OQS_ENABLE_SIG_slh_dsa_sha3_384_prehash_sha2_128f 1
#define OQS_ENABLE_SIG_slh_dsa_sha3_384_prehash_sha2_192s 1
#define OQS_ENABLE_SIG_slh_dsa_sha3_384_prehash_sha2_192f 1
#define OQS_ENABLE_SIG_slh_dsa_sha3_384_prehash_sha2_256s 1
#define OQS_ENABLE_SIG_slh_dsa_sha3_384_prehash_sha2_256f 1
#define OQS_ENABLE_SIG_slh_dsa_sha3_384_prehash_shake_128s 1
#define OQS_ENABLE_SIG_slh_dsa_sha3_384_prehash_shake_128f 1
#define OQS_ENABLE_SIG_slh_dsa_sha3_384_prehash_shake_192s 1
#define OQS_ENABLE_SIG_slh_dsa_sha3_384_prehash_shake_192f 1
#define OQS_ENABLE_SIG_slh_dsa_sha3_384_prehash_shake_256s 1
#define OQS_ENABLE_SIG_slh_dsa_sha3_384_prehash_shake_256f 1
#define OQS_ENABLE_SIG_slh_dsa_sha3_512_prehash_sha2_128s 1
#define OQS_ENABLE_SIG_slh_dsa_sha3_512_prehash_sha2_128f 1
#define OQS_ENABLE_SIG_slh_dsa_sha3_512_prehash_sha2_192s 1
#define OQS_ENABLE_SIG_slh_dsa_sha3_512_prehash_sha2_192f 1
#define OQS_ENABLE_SIG_slh_dsa_sha3_512_prehash_sha2_256s 1
#define OQS_ENABLE_SIG_slh_dsa_sha3_512_prehash_sha2_256f 1
#define OQS_ENABLE_SIG_slh_dsa_sha3_512_prehash_shake_128s 1
#define OQS_ENABLE_SIG_slh_dsa_sha3_512_prehash_shake_128f 1
#define OQS_ENABLE_SIG_slh_dsa_sha3_512_prehash_shake_192s 1
#define OQS_ENABLE_SIG_slh_dsa_sha3_512_prehash_shake_192f 1
#define OQS_ENABLE_SIG_slh_dsa_sha3_512_prehash_shake_256s 1
#define OQS_ENABLE_SIG_slh_dsa_sha3_512_prehash_shake_256f 1
#define OQS_ENABLE_SIG_slh_dsa_shake_128_prehash_sha2_128s 1
#define OQS_ENABLE_SIG_slh_dsa_shake_128_prehash_sha2_128f 1
#define OQS_ENABLE_SIG_slh_dsa_shake_128_prehash_sha2_192s 1
#define OQS_ENABLE_SIG_slh_dsa_shake_128_prehash_sha2_192f 1
#define OQS_ENABLE_SIG_slh_dsa_shake_128_prehash_sha2_256s 1
#define OQS_ENABLE_SIG_slh_dsa_shake_128_prehash_sha2_256f 1
#define OQS_ENABLE_SIG_slh_dsa_shake_128_prehash_shake_128s 1
#define OQS_ENABLE_SIG_slh_dsa_shake_128_prehash_shake_128f 1
#define OQS_ENABLE_SIG_slh_dsa_shake_128_prehash_shake_192s 1
#define OQS_ENABLE_SIG_slh_dsa_shake_128_prehash_shake_192f 1
#define OQS_ENABLE_SIG_slh_dsa_shake_128_prehash_shake_256s 1
#define OQS_ENABLE_SIG_slh_dsa_shake_128_prehash_shake_256f 1
#define OQS_ENABLE_SIG_slh_dsa_shake_256_prehash_sha2_128s 1
#define OQS_ENABLE_SIG_slh_dsa_shake_256_prehash_sha2_128f 1
#define OQS_ENABLE_SIG_slh_dsa_shake_256_prehash_sha2_192s 1
#define OQS_ENABLE_SIG_slh_dsa_shake_256_prehash_sha2_192f 1
#define OQS_ENABLE_SIG_slh_dsa_shake_256_prehash_sha2_256s 1
#define OQS_ENABLE_SIG_slh_dsa_shake_256_prehash_sha2_256f 1
#define OQS_ENABLE_SIG_slh_dsa_shake_256_prehash_shake_128s 1
#define OQS_ENABLE_SIG_slh_dsa_shake_256_prehash_shake_128f 1
#define OQS_ENABLE_SIG_slh_dsa_shake_256_prehash_shake_192s 1
#define OQS_ENABLE_SIG_slh_dsa_shake_256_prehash_shake_192f 1
#define OQS_ENABLE_SIG_slh_dsa_shake_256_prehash_shake_256s 1
#define OQS_ENABLE_SIG_slh_dsa_shake_256_prehash_shake_256f 1
///// OQS_COPY_FROM_SLH_DSA_FRAGMENT_ADD_ALG_ENABLE_DEFINES_END

/* #undef OQS_ENABLE_SIG_STFL_XMSS */
/* #undef OQS_ENABLE_SIG_STFL_xmss_sha256_h10 */
/* #undef OQS_ENABLE_SIG_STFL_xmss_sha256_h16 */
/* #undef OQS_ENABLE_SIG_STFL_xmss_sha256_h20 */
/* #undef OQS_ENABLE_SIG_STFL_xmss_shake128_h10 */
/* #undef OQS_ENABLE_SIG_STFL_xmss_shake128_h16 */
/* #undef OQS_ENABLE_SIG_STFL_xmss_shake128_h20 */
/* #undef OQS_ENABLE_SIG_STFL_xmss_sha512_h10 */
/* #undef OQS_ENABLE_SIG_STFL_xmss_sha512_h16 */
/* #undef OQS_ENABLE_SIG_STFL_xmss_sha512_h20 */
/* #undef OQS_ENABLE_SIG_STFL_xmss_shake256_h10 */
/* #undef OQS_ENABLE_SIG_STFL_xmss_shake256_h16 */
/* #undef OQS_ENABLE_SIG_STFL_xmss_shake256_h20 */
/* #undef OQS_ENABLE_SIG_STFL_xmss_sha256_h10_192 */
/* #undef OQS_ENABLE_SIG_STFL_xmss_sha256_h16_192 */
/* #undef OQS_ENABLE_SIG_STFL_xmss_sha256_h20_192 */
/* #undef OQS_ENABLE_SIG_STFL_xmss_shake256_h10_192 */
/* #undef OQS_ENABLE_SIG_STFL_xmss_shake256_h16_192 */
/* #undef OQS_ENABLE_SIG_STFL_xmss_shake256_h20_192 */
/* #undef OQS_ENABLE_SIG_STFL_xmss_shake256_h10_256 */
/* #undef OQS_ENABLE_SIG_STFL_xmss_shake256_h16_256 */
/* #undef OQS_ENABLE_SIG_STFL_xmss_shake256_h20_256 */

/* #undef OQS_ENABLE_SIG_STFL_xmssmt_sha256_h20_2 */
/* #undef OQS_ENABLE_SIG_STFL_xmssmt_sha256_h20_4 */
/* #undef OQS_ENABLE_SIG_STFL_xmssmt_sha256_h40_2 */
/* #undef OQS_ENABLE_SIG_STFL_xmssmt_sha256_h40_4 */
/* #undef OQS_ENABLE_SIG_STFL_xmssmt_sha256_h40_8 */
/* #undef OQS_ENABLE_SIG_STFL_xmssmt_sha256_h60_3 */
/* #undef OQS_ENABLE_SIG_STFL_xmssmt_sha256_h60_6 */
/* #undef OQS_ENABLE_SIG_STFL_xmssmt_sha256_h60_12 */
/* #undef OQS_ENABLE_SIG_STFL_xmssmt_shake128_h20_2 */
/* #undef OQS_ENABLE_SIG_STFL_xmssmt_shake128_h20_4 */
/* #undef OQS_ENABLE_SIG_STFL_xmssmt_shake128_h40_2 */
/* #undef OQS_ENABLE_SIG_STFL_xmssmt_shake128_h40_4 */
/* #undef OQS_ENABLE_SIG_STFL_xmssmt_shake128_h40_8 */
/* #undef OQS_ENABLE_SIG_STFL_xmssmt_shake128_h60_3 */
/* #undef OQS_ENABLE_SIG_STFL_xmssmt_shake128_h60_6 */
/* #undef OQS_ENABLE_SIG_STFL_xmssmt_shake128_h60_12 */


/* #undef OQS_ENABLE_SIG_STFL_LMS */
/* #undef OQS_ENABLE_SIG_STFL_lms_sha256_h5_w1 */
/* #undef OQS_ENABLE_SIG_STFL_lms_sha256_h5_w2 */
/* #undef OQS_ENABLE_SIG_STFL_lms_sha256_h5_w4 */
/* #undef OQS_ENABLE_SIG_STFL_lms_sha256_h5_w8 */
/* #undef OQS_ENABLE_SIG_STFL_lms_sha256_h10_w1 */
/* #undef OQS_ENABLE_SIG_STFL_lms_sha256_h10_w2 */
/* #undef OQS_ENABLE_SIG_STFL_lms_sha256_h10_w4 */
/* #undef OQS_ENABLE_SIG_STFL_lms_sha256_h10_w8 */
/* #undef OQS_ENABLE_SIG_STFL_lms_sha256_h15_w1 */
/* #undef OQS_ENABLE_SIG_STFL_lms_sha256_h15_w2 */
/* #undef OQS_ENABLE_SIG_STFL_lms_sha256_h15_w4 */
/* #undef OQS_ENABLE_SIG_STFL_lms_sha256_h15_w8 */
/* #undef OQS_ENABLE_SIG_STFL_lms_sha256_h20_w1 */
/* #undef OQS_ENABLE_SIG_STFL_lms_sha256_h20_w2 */
/* #undef OQS_ENABLE_SIG_STFL_lms_sha256_h20_w4 */
/* #undef OQS_ENABLE_SIG_STFL_lms_sha256_h20_w8 */
/* #undef OQS_ENABLE_SIG_STFL_lms_sha256_h25_w1 */
/* #undef OQS_ENABLE_SIG_STFL_lms_sha256_h25_w2 */
/* #undef OQS_ENABLE_SIG_STFL_lms_sha256_h25_w4 */
/* #undef OQS_ENABLE_SIG_STFL_lms_sha256_h25_w8 */
/* #undef OQS_ENABLE_SIG_STFL_lms_sha256_h5_w8_h5_w8 */
/* #undef OQS_ENABLE_SIG_STFL_lms_sha256_h10_w4_h5_w8 */
/* #undef OQS_ENABLE_SIG_STFL_lms_sha256_h10_w8_h5_w8 */
/* #undef OQS_ENABLE_SIG_STFL_lms_sha256_h10_w2_h10_w2 */
/* #undef OQS_ENABLE_SIG_STFL_lms_sha256_h10_w4_h10_w4 */
/* #undef OQS_ENABLE_SIG_STFL_lms_sha256_h10_w8_h10_w8 */
/* #undef OQS_ENABLE_SIG_STFL_lms_sha256_h15_w8_h5_w8 */
/* #undef OQS_ENABLE_SIG_STFL_lms_sha256_h15_w8_h10_w8 */
/* #undef OQS_ENABLE_SIG_STFL_lms_sha256_h15_w8_h15_w8 */
/* #undef OQS_ENABLE_SIG_STFL_lms_sha256_h20_w8_h5_w8 */
/* #undef OQS_ENABLE_SIG_STFL_lms_sha256_h20_w8_h10_w8 */
/* #undef OQS_ENABLE_SIG_STFL_lms_sha256_h20_w8_h15_w8 */
/* #undef OQS_ENABLE_SIG_STFL_lms_sha256_h20_w8_h20_w8 */


/* #undef OQS_HAZARDOUS_EXPERIMENTAL_ENABLE_SIG_STFL_KEY_SIG_GEN */
/* #undef OQS_ALLOW_STFL_KEY_AND_SIG_GEN */
/* #undef OQS_ALLOW_XMSS_KEY_AND_SIG_GEN */
/* #undef OQS_ALLOW_LMS_KEY_AND_SIG_GEN */
]==],
            ["mcpp_generated/rename/mcpp_liboqs_names.h"] = [==[
#define aes_default_callbacks oqs_x_aes_default_callbacks
#define crypto_int16_optblocker oqs_x_crypto_int16_optblocker
#define crypto_int32_optblocker oqs_x_crypto_int32_optblocker
#define crypto_int64_optblocker oqs_x_crypto_int64_optblocker
#define hash_slh_sign oqs_x_hash_slh_sign
#define hash_slh_verify oqs_x_hash_slh_verify
#define keccak_f1600 oqs_x_keccak_f1600
#define keccak_f1600_extract_bytes oqs_x_keccak_f1600_extract_bytes
#define keccak_f1600_xor_bytes oqs_x_keccak_f1600_xor_bytes
#define sha2_224 oqs_x_sha2_224
#define sha2_224_init oqs_x_sha2_224_init
#define sha2_256 oqs_x_sha2_256
#define sha2_256_compress oqs_x_sha2_256_compress
#define sha2_256_copy oqs_x_sha2_256_copy
#define sha2_256_final_len oqs_x_sha2_256_final_len
#define sha2_256_final_pad oqs_x_sha2_256_final_pad
#define sha2_256_init oqs_x_sha2_256_init
#define sha2_256_update oqs_x_sha2_256_update
#define sha2_384 oqs_x_sha2_384
#define sha2_384_init oqs_x_sha2_384_init
#define sha2_512 oqs_x_sha2_512
#define sha2_512_224 oqs_x_sha2_512_224
#define sha2_512_224_init oqs_x_sha2_512_224_init
#define sha2_512_256 oqs_x_sha2_512_256
#define sha2_512_256_init oqs_x_sha2_512_256_init
#define sha2_512_compress oqs_x_sha2_512_compress
#define sha2_512_copy oqs_x_sha2_512_copy
#define sha2_512_final_len oqs_x_sha2_512_final_len
#define sha2_512_final_pad oqs_x_sha2_512_final_pad
#define sha2_512_init oqs_x_sha2_512_init
#define sha2_512_update oqs_x_sha2_512_update
#define sha2_default_callbacks oqs_x_sha2_default_callbacks
#define sha3 oqs_x_sha3
#define sha3_default_callbacks oqs_x_sha3_default_callbacks
#define sha3_final oqs_x_sha3_final
#define sha3_init oqs_x_sha3_init
#define sha3_update oqs_x_sha3_update
#define sha3_x4_default_callbacks oqs_x_sha3_x4_default_callbacks
#define shake oqs_x_shake
#define shake_out oqs_x_shake_out
]==],
            ["mcpp_generated/v/0.h"] = [==[
#if defined(__linux__)
#define OQS_HAVE_ALIGNED_ALLOC
#define OQS_HAVE_EXPLICIT_BZERO
#define OQS_HAVE_MEMALIGN
#define OQS_HAVE_POSIX_MEMALIGN
#elif defined(__APPLE__)
#define OQS_HAVE_ALIGNED_ALLOC
#define OQS_HAVE_POSIX_MEMALIGN
#elif defined(_WIN32)
#define OQS_HAVE_BCRYPT
#endif
]==],
            ["mcpp_generated/v/1.h"] = [==[
#define DISABLE_VPCLMUL 1
#define FUNC_PREFIX OQS_KEM_bike_l1
#define LEVEL 1
#if defined(__x86_64__) || defined(_M_X64)
#define X86_64 1
#endif
#include "../../liboqs-0.17.0/src/kem/bike/functions_renaming.h"
]==],
            ["mcpp_generated/v/2.h"] = [==[
#define DISABLE_VPCLMUL 1
#define FUNC_PREFIX OQS_KEM_bike_l3
#define LEVEL 3
#if defined(__x86_64__) || defined(_M_X64)
#define X86_64 1
#endif
#include "../../liboqs-0.17.0/src/kem/bike/functions_renaming.h"
]==],
            ["mcpp_generated/v/3.h"] = [==[
#define DISABLE_VPCLMUL 1
#define FUNC_PREFIX OQS_KEM_bike_l5
#define LEVEL 5
#if defined(__x86_64__) || defined(_M_X64)
#define X86_64 1
#endif
#include "../../liboqs-0.17.0/src/kem/bike/functions_renaming.h"
]==],
            ["mcpp_generated/v/4.h"] = [==[
#define HQC_PARAMETER_SET 1
#define HQC_NAMESPACE_PREFIX PQCHQC_HQC1_C
]==],
            ["mcpp_generated/v/5.h"] = [==[
#define HQC_PARAMETER_SET 3
#define HQC_NAMESPACE_PREFIX PQCHQC_HQC3_C
]==],
            ["mcpp_generated/v/6.h"] = [==[
#define HQC_PARAMETER_SET 5
#define HQC_NAMESPACE_PREFIX PQCHQC_HQC5_C
]==],
            ["mcpp_generated/v/7.h"] = [==[
#define MLK_CONFIG_PARAMETER_SET 1024
#define MLK_CONFIG_FILE "integration/liboqs/config_c.h"
]==],
            ["mcpp_generated/v/8.h"] = [==[
#define MLK_CONFIG_PARAMETER_SET 512
#define MLK_CONFIG_FILE "integration/liboqs/config_c.h"
]==],
            ["mcpp_generated/v/9.h"] = [==[
#define MLK_CONFIG_PARAMETER_SET 768
#define MLK_CONFIG_FILE "integration/liboqs/config_c.h"
]==],
            ["mcpp_generated/v/10.h"] = [==[
#define MLD_CONFIG_PARAMETER_SET 44
#define MLD_CONFIG_FILE "integration/liboqs/config_c.h"
]==],
            ["mcpp_generated/v/11.h"] = [==[
#define MLD_CONFIG_PARAMETER_SET 65
#define MLD_CONFIG_FILE "integration/liboqs/config_c.h"
]==],
            ["mcpp_generated/v/12.h"] = [==[
#define MLD_CONFIG_PARAMETER_SET 87
#define MLD_CONFIG_FILE "integration/liboqs/config_c.h"
]==],
            ["mcpp_generated/v/13.h"] = [==[
#define MQOM3_FOR_LIBOQS 1
#define APPLY_PUBLIC_API_NAMESPACE oqs_sig_pubapi_mqom3_cat1_gf16_fast_ct_default_
#define APPLY_NAMESPACE oqs_sig_private_mqom3_cat1_gf16_fast_ct_default_
#define MQOM3_PARAM_SECURITY 128
#define MQOM3_PARAM_BASE_FIELD 4
#define MQOM3_PARAM_TRADEOFF 0
#define MQOM3_PARAM_OT_VARIANT 0
#define NO_EMBEDDED_SRAM_SECTION 1
#define AES_GRINDING_X4 1
#define BLC_SEEDEXPAND_CACHE 1
#define USE_PIOP_CACHE 1
#define PIOP_BITSLICE 1
#define USE_XOF_X4 1
#define USE_ENC_X8 1
#define LARGE_TREE_BFS 1
]==],
            ["mcpp_generated/v/14.h"] = [==[
#define MQOM3_FOR_LIBOQS 1
#define APPLY_PUBLIC_API_NAMESPACE oqs_sig_pubapi_mqom3_cat1_gf16_fast_ot_default_
#define APPLY_NAMESPACE oqs_sig_private_mqom3_cat1_gf16_fast_ot_default_
#define MQOM3_PARAM_SECURITY 128
#define MQOM3_PARAM_BASE_FIELD 4
#define MQOM3_PARAM_TRADEOFF 0
#define MQOM3_PARAM_OT_VARIANT 1
#define NO_EMBEDDED_SRAM_SECTION 1
#define AES_GRINDING_X4 1
#define BLC_SEEDEXPAND_CACHE 1
#define USE_PIOP_CACHE 1
#define PIOP_BITSLICE 1
#define USE_XOF_X4 1
#define USE_ENC_X8 1
#define LARGE_TREE_BFS 1
]==],
            ["mcpp_generated/v/15.h"] = [==[
#define MQOM3_FOR_LIBOQS 1
#define APPLY_PUBLIC_API_NAMESPACE oqs_sig_pubapi_mqom3_cat1_gf16_short_ct_default_
#define APPLY_NAMESPACE oqs_sig_private_mqom3_cat1_gf16_short_ct_default_
#define MQOM3_PARAM_SECURITY 128
#define MQOM3_PARAM_BASE_FIELD 4
#define MQOM3_PARAM_TRADEOFF 1
#define MQOM3_PARAM_OT_VARIANT 0
#define NO_EMBEDDED_SRAM_SECTION 1
#define AES_GRINDING_X4 1
#define BLC_SEEDEXPAND_CACHE 1
#define USE_PIOP_CACHE 1
#define PIOP_BITSLICE 1
#define USE_XOF_X4 1
#define USE_ENC_X8 1
#define LARGE_TREE_BFS 1
]==],
            ["mcpp_generated/v/16.h"] = [==[
#define MQOM3_FOR_LIBOQS 1
#define APPLY_PUBLIC_API_NAMESPACE oqs_sig_pubapi_mqom3_cat1_gf16_short_ot_default_
#define APPLY_NAMESPACE oqs_sig_private_mqom3_cat1_gf16_short_ot_default_
#define MQOM3_PARAM_SECURITY 128
#define MQOM3_PARAM_BASE_FIELD 4
#define MQOM3_PARAM_TRADEOFF 1
#define MQOM3_PARAM_OT_VARIANT 1
#define NO_EMBEDDED_SRAM_SECTION 1
#define AES_GRINDING_X4 1
#define BLC_SEEDEXPAND_CACHE 1
#define USE_PIOP_CACHE 1
#define PIOP_BITSLICE 1
#define USE_XOF_X4 1
#define USE_ENC_X8 1
#define LARGE_TREE_BFS 1
]==],
            ["mcpp_generated/v/17.h"] = [==[
#define MQOM3_FOR_LIBOQS 1
#define APPLY_PUBLIC_API_NAMESPACE oqs_sig_pubapi_mqom3_cat1_gf2_shorter_ct_default_
#define APPLY_NAMESPACE oqs_sig_private_mqom3_cat1_gf2_shorter_ct_default_
#define MQOM3_PARAM_SECURITY 128
#define MQOM3_PARAM_BASE_FIELD 1
#define MQOM3_PARAM_TRADEOFF 2
#define MQOM3_PARAM_OT_VARIANT 0
#define NO_EMBEDDED_SRAM_SECTION 1
#define AES_GRINDING_X4 1
#define BLC_SEEDEXPAND_CACHE 1
#define USE_PIOP_CACHE 1
#define PIOP_BITSLICE 1
#define USE_XOF_X4 1
#define USE_ENC_X8 1
#define LARGE_TREE_BFS 1
]==],
            ["mcpp_generated/v/18.h"] = [==[
#define MQOM3_FOR_LIBOQS 1
#define APPLY_PUBLIC_API_NAMESPACE oqs_sig_pubapi_mqom3_cat1_gf2_shorter_ot_default_
#define APPLY_NAMESPACE oqs_sig_private_mqom3_cat1_gf2_shorter_ot_default_
#define MQOM3_PARAM_SECURITY 128
#define MQOM3_PARAM_BASE_FIELD 1
#define MQOM3_PARAM_TRADEOFF 2
#define MQOM3_PARAM_OT_VARIANT 1
#define NO_EMBEDDED_SRAM_SECTION 1
#define AES_GRINDING_X4 1
#define BLC_SEEDEXPAND_CACHE 1
#define USE_PIOP_CACHE 1
#define PIOP_BITSLICE 1
#define USE_XOF_X4 1
#define USE_ENC_X8 1
#define LARGE_TREE_BFS 1
]==],
            ["mcpp_generated/v/19.h"] = [==[
#define MQOM3_FOR_LIBOQS 1
#define APPLY_PUBLIC_API_NAMESPACE oqs_sig_pubapi_mqom3_cat3_gf16_fast_ct_default_
#define APPLY_NAMESPACE oqs_sig_private_mqom3_cat3_gf16_fast_ct_default_
#define MQOM3_PARAM_SECURITY 192
#define MQOM3_PARAM_BASE_FIELD 4
#define MQOM3_PARAM_TRADEOFF 0
#define MQOM3_PARAM_OT_VARIANT 0
#define NO_EMBEDDED_SRAM_SECTION 1
#define AES_GRINDING_X4 1
#define BLC_SEEDEXPAND_CACHE 1
#define USE_PIOP_CACHE 1
#define PIOP_BITSLICE 1
#define USE_XOF_X4 1
#define USE_ENC_X8 1
#define LARGE_TREE_BFS 1
]==],
            ["mcpp_generated/v/20.h"] = [==[
#define MQOM3_FOR_LIBOQS 1
#define APPLY_PUBLIC_API_NAMESPACE oqs_sig_pubapi_mqom3_cat3_gf16_fast_ot_default_
#define APPLY_NAMESPACE oqs_sig_private_mqom3_cat3_gf16_fast_ot_default_
#define MQOM3_PARAM_SECURITY 192
#define MQOM3_PARAM_BASE_FIELD 4
#define MQOM3_PARAM_TRADEOFF 0
#define MQOM3_PARAM_OT_VARIANT 1
#define NO_EMBEDDED_SRAM_SECTION 1
#define AES_GRINDING_X4 1
#define BLC_SEEDEXPAND_CACHE 1
#define USE_PIOP_CACHE 1
#define PIOP_BITSLICE 1
#define USE_XOF_X4 1
#define USE_ENC_X8 1
#define LARGE_TREE_BFS 1
]==],
            ["mcpp_generated/v/21.h"] = [==[
#define MQOM3_FOR_LIBOQS 1
#define APPLY_PUBLIC_API_NAMESPACE oqs_sig_pubapi_mqom3_cat3_gf16_short_ct_default_
#define APPLY_NAMESPACE oqs_sig_private_mqom3_cat3_gf16_short_ct_default_
#define MQOM3_PARAM_SECURITY 192
#define MQOM3_PARAM_BASE_FIELD 4
#define MQOM3_PARAM_TRADEOFF 1
#define MQOM3_PARAM_OT_VARIANT 0
#define NO_EMBEDDED_SRAM_SECTION 1
#define AES_GRINDING_X4 1
#define BLC_SEEDEXPAND_CACHE 1
#define USE_PIOP_CACHE 1
#define PIOP_BITSLICE 1
#define USE_XOF_X4 1
#define USE_ENC_X8 1
#define LARGE_TREE_BFS 1
]==],
            ["mcpp_generated/v/22.h"] = [==[
#define MQOM3_FOR_LIBOQS 1
#define APPLY_PUBLIC_API_NAMESPACE oqs_sig_pubapi_mqom3_cat3_gf16_short_ot_default_
#define APPLY_NAMESPACE oqs_sig_private_mqom3_cat3_gf16_short_ot_default_
#define MQOM3_PARAM_SECURITY 192
#define MQOM3_PARAM_BASE_FIELD 4
#define MQOM3_PARAM_TRADEOFF 1
#define MQOM3_PARAM_OT_VARIANT 1
#define NO_EMBEDDED_SRAM_SECTION 1
#define AES_GRINDING_X4 1
#define BLC_SEEDEXPAND_CACHE 1
#define USE_PIOP_CACHE 1
#define PIOP_BITSLICE 1
#define USE_XOF_X4 1
#define USE_ENC_X8 1
#define LARGE_TREE_BFS 1
]==],
            ["mcpp_generated/v/23.h"] = [==[
#define MQOM3_FOR_LIBOQS 1
#define APPLY_PUBLIC_API_NAMESPACE oqs_sig_pubapi_mqom3_cat3_gf2_shorter_ct_default_
#define APPLY_NAMESPACE oqs_sig_private_mqom3_cat3_gf2_shorter_ct_default_
#define MQOM3_PARAM_SECURITY 192
#define MQOM3_PARAM_BASE_FIELD 1
#define MQOM3_PARAM_TRADEOFF 2
#define MQOM3_PARAM_OT_VARIANT 0
#define NO_EMBEDDED_SRAM_SECTION 1
#define AES_GRINDING_X4 1
#define BLC_SEEDEXPAND_CACHE 1
#define USE_PIOP_CACHE 1
#define PIOP_BITSLICE 1
#define USE_XOF_X4 1
#define USE_ENC_X8 1
#define LARGE_TREE_BFS 1
]==],
            ["mcpp_generated/v/24.h"] = [==[
#define MQOM3_FOR_LIBOQS 1
#define APPLY_PUBLIC_API_NAMESPACE oqs_sig_pubapi_mqom3_cat3_gf2_shorter_ot_default_
#define APPLY_NAMESPACE oqs_sig_private_mqom3_cat3_gf2_shorter_ot_default_
#define MQOM3_PARAM_SECURITY 192
#define MQOM3_PARAM_BASE_FIELD 1
#define MQOM3_PARAM_TRADEOFF 2
#define MQOM3_PARAM_OT_VARIANT 1
#define NO_EMBEDDED_SRAM_SECTION 1
#define AES_GRINDING_X4 1
#define BLC_SEEDEXPAND_CACHE 1
#define USE_PIOP_CACHE 1
#define PIOP_BITSLICE 1
#define USE_XOF_X4 1
#define USE_ENC_X8 1
#define LARGE_TREE_BFS 1
]==],
            ["mcpp_generated/v/25.h"] = [==[
#define MQOM3_FOR_LIBOQS 1
#define APPLY_PUBLIC_API_NAMESPACE oqs_sig_pubapi_mqom3_cat5_gf16_fast_ct_default_
#define APPLY_NAMESPACE oqs_sig_private_mqom3_cat5_gf16_fast_ct_default_
#define MQOM3_PARAM_SECURITY 256
#define MQOM3_PARAM_BASE_FIELD 4
#define MQOM3_PARAM_TRADEOFF 0
#define MQOM3_PARAM_OT_VARIANT 0
#define NO_EMBEDDED_SRAM_SECTION 1
#define AES_GRINDING_X4 1
#define BLC_SEEDEXPAND_CACHE 1
#define USE_PIOP_CACHE 1
#define PIOP_BITSLICE 1
#define USE_XOF_X4 1
#define USE_ENC_X8 1
#define LARGE_TREE_BFS 1
]==],
            ["mcpp_generated/v/26.h"] = [==[
#define MQOM3_FOR_LIBOQS 1
#define APPLY_PUBLIC_API_NAMESPACE oqs_sig_pubapi_mqom3_cat5_gf16_fast_ot_default_
#define APPLY_NAMESPACE oqs_sig_private_mqom3_cat5_gf16_fast_ot_default_
#define MQOM3_PARAM_SECURITY 256
#define MQOM3_PARAM_BASE_FIELD 4
#define MQOM3_PARAM_TRADEOFF 0
#define MQOM3_PARAM_OT_VARIANT 1
#define NO_EMBEDDED_SRAM_SECTION 1
#define AES_GRINDING_X4 1
#define BLC_SEEDEXPAND_CACHE 1
#define USE_PIOP_CACHE 1
#define PIOP_BITSLICE 1
#define USE_XOF_X4 1
#define USE_ENC_X8 1
#define LARGE_TREE_BFS 1
]==],
            ["mcpp_generated/v/27.h"] = [==[
#define MQOM3_FOR_LIBOQS 1
#define APPLY_PUBLIC_API_NAMESPACE oqs_sig_pubapi_mqom3_cat5_gf16_short_ct_default_
#define APPLY_NAMESPACE oqs_sig_private_mqom3_cat5_gf16_short_ct_default_
#define MQOM3_PARAM_SECURITY 256
#define MQOM3_PARAM_BASE_FIELD 4
#define MQOM3_PARAM_TRADEOFF 1
#define MQOM3_PARAM_OT_VARIANT 0
#define NO_EMBEDDED_SRAM_SECTION 1
#define AES_GRINDING_X4 1
#define BLC_SEEDEXPAND_CACHE 1
#define USE_PIOP_CACHE 1
#define PIOP_BITSLICE 1
#define USE_XOF_X4 1
#define USE_ENC_X8 1
#define LARGE_TREE_BFS 1
]==],
            ["mcpp_generated/v/28.h"] = [==[
#define MQOM3_FOR_LIBOQS 1
#define APPLY_PUBLIC_API_NAMESPACE oqs_sig_pubapi_mqom3_cat5_gf16_short_ot_default_
#define APPLY_NAMESPACE oqs_sig_private_mqom3_cat5_gf16_short_ot_default_
#define MQOM3_PARAM_SECURITY 256
#define MQOM3_PARAM_BASE_FIELD 4
#define MQOM3_PARAM_TRADEOFF 1
#define MQOM3_PARAM_OT_VARIANT 1
#define NO_EMBEDDED_SRAM_SECTION 1
#define AES_GRINDING_X4 1
#define BLC_SEEDEXPAND_CACHE 1
#define USE_PIOP_CACHE 1
#define PIOP_BITSLICE 1
#define USE_XOF_X4 1
#define USE_ENC_X8 1
#define LARGE_TREE_BFS 1
]==],
            ["mcpp_generated/v/29.h"] = [==[
#define MQOM3_FOR_LIBOQS 1
#define APPLY_PUBLIC_API_NAMESPACE oqs_sig_pubapi_mqom3_cat5_gf2_shorter_ct_default_
#define APPLY_NAMESPACE oqs_sig_private_mqom3_cat5_gf2_shorter_ct_default_
#define MQOM3_PARAM_SECURITY 256
#define MQOM3_PARAM_BASE_FIELD 1
#define MQOM3_PARAM_TRADEOFF 2
#define MQOM3_PARAM_OT_VARIANT 0
#define NO_EMBEDDED_SRAM_SECTION 1
#define AES_GRINDING_X4 1
#define BLC_SEEDEXPAND_CACHE 1
#define USE_PIOP_CACHE 1
#define PIOP_BITSLICE 1
#define USE_XOF_X4 1
#define USE_ENC_X8 1
#define LARGE_TREE_BFS 1
]==],
            ["mcpp_generated/v/30.h"] = [==[
#define MQOM3_FOR_LIBOQS 1
#define APPLY_PUBLIC_API_NAMESPACE oqs_sig_pubapi_mqom3_cat5_gf2_shorter_ot_default_
#define APPLY_NAMESPACE oqs_sig_private_mqom3_cat5_gf2_shorter_ot_default_
#define MQOM3_PARAM_SECURITY 256
#define MQOM3_PARAM_BASE_FIELD 1
#define MQOM3_PARAM_TRADEOFF 2
#define MQOM3_PARAM_OT_VARIANT 1
#define NO_EMBEDDED_SRAM_SECTION 1
#define AES_GRINDING_X4 1
#define BLC_SEEDEXPAND_CACHE 1
#define USE_PIOP_CACHE 1
#define PIOP_BITSLICE 1
#define USE_XOF_X4 1
#define USE_ENC_X8 1
#define LARGE_TREE_BFS 1
]==],
            ["mcpp_generated/v/31.h"] = [==[
#define QRUOV_PARAM_1q7L10 1
#define PRG_IS_AES 1
#define QRUOV_PRIM_OQS 1
#define QRUOV_NAMESPACE_PREFIX qruov_1q7L10_aes_ref_
#include "../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/namespace.h"
]==],
            ["mcpp_generated/v/32.h"] = [==[
#define QRUOV_PARAM_1q7L10 1
#define PRG_IS_AES 0
#define QRUOV_PRIM_OQS 1
#define QRUOV_NAMESPACE_PREFIX qruov_1q7L10_shake_ref_
#include "../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/namespace.h"
]==],
            ["mcpp_generated/v/33.h"] = [==[
#define QRUOV_PARAM_1q31L3 1
#define PRG_IS_AES 1
#define QRUOV_PRIM_OQS 1
#define QRUOV_NAMESPACE_PREFIX qruov_1q31L3_aes_ref_
#include "../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/namespace.h"
]==],
            ["mcpp_generated/v/34.h"] = [==[
#define QRUOV_PARAM_1q31L3 1
#define PRG_IS_AES 0
#define QRUOV_PRIM_OQS 1
#define QRUOV_NAMESPACE_PREFIX qruov_1q31L3_shake_ref_
#include "../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/namespace.h"
]==],
            ["mcpp_generated/v/35.h"] = [==[
#define QRUOV_PARAM_1q31L10 1
#define PRG_IS_AES 1
#define QRUOV_PRIM_OQS 1
#define QRUOV_NAMESPACE_PREFIX qruov_1q31L10_aes_ref_
#include "../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/namespace.h"
]==],
            ["mcpp_generated/v/36.h"] = [==[
#define QRUOV_PARAM_1q31L10 1
#define PRG_IS_AES 0
#define QRUOV_PRIM_OQS 1
#define QRUOV_NAMESPACE_PREFIX qruov_1q31L10_shake_ref_
#include "../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/namespace.h"
]==],
            ["mcpp_generated/v/37.h"] = [==[
#define QRUOV_PARAM_1q127L3 1
#define PRG_IS_AES 1
#define QRUOV_PRIM_OQS 1
#define QRUOV_NAMESPACE_PREFIX qruov_1q127L3_aes_ref_
#include "../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/namespace.h"
]==],
            ["mcpp_generated/v/38.h"] = [==[
#define QRUOV_PARAM_1q127L3 1
#define PRG_IS_AES 0
#define QRUOV_PRIM_OQS 1
#define QRUOV_NAMESPACE_PREFIX qruov_1q127L3_shake_ref_
#include "../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/namespace.h"
]==],
            ["mcpp_generated/v/39.h"] = [==[
#define QRUOV_PARAM_1q127L10 1
#define PRG_IS_AES 1
#define QRUOV_PRIM_OQS 1
#define QRUOV_NAMESPACE_PREFIX qruov_1q127L10_aes_ref_
#include "../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/namespace.h"
]==],
            ["mcpp_generated/v/40.h"] = [==[
#define QRUOV_PARAM_1q127L10 1
#define PRG_IS_AES 0
#define QRUOV_PRIM_OQS 1
#define QRUOV_NAMESPACE_PREFIX qruov_1q127L10_shake_ref_
#include "../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/namespace.h"
]==],
            ["mcpp_generated/v/41.h"] = [==[
#define QRUOV_PARAM_3q7L10 1
#define PRG_IS_AES 1
#define QRUOV_PRIM_OQS 1
#define QRUOV_NAMESPACE_PREFIX qruov_3q7L10_aes_ref_
#include "../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/namespace.h"
]==],
            ["mcpp_generated/v/42.h"] = [==[
#define QRUOV_PARAM_3q7L10 1
#define PRG_IS_AES 0
#define QRUOV_PRIM_OQS 1
#define QRUOV_NAMESPACE_PREFIX qruov_3q7L10_shake_ref_
#include "../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/namespace.h"
]==],
            ["mcpp_generated/v/43.h"] = [==[
#define QRUOV_PARAM_3q31L3 1
#define PRG_IS_AES 1
#define QRUOV_PRIM_OQS 1
#define QRUOV_NAMESPACE_PREFIX qruov_3q31L3_aes_ref_
#include "../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/namespace.h"
]==],
            ["mcpp_generated/v/44.h"] = [==[
#define QRUOV_PARAM_3q31L3 1
#define PRG_IS_AES 0
#define QRUOV_PRIM_OQS 1
#define QRUOV_NAMESPACE_PREFIX qruov_3q31L3_shake_ref_
#include "../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/namespace.h"
]==],
            ["mcpp_generated/v/45.h"] = [==[
#define QRUOV_PARAM_3q31L10 1
#define PRG_IS_AES 1
#define QRUOV_PRIM_OQS 1
#define QRUOV_NAMESPACE_PREFIX qruov_3q31L10_aes_ref_
#include "../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/namespace.h"
]==],
            ["mcpp_generated/v/46.h"] = [==[
#define QRUOV_PARAM_3q31L10 1
#define PRG_IS_AES 0
#define QRUOV_PRIM_OQS 1
#define QRUOV_NAMESPACE_PREFIX qruov_3q31L10_shake_ref_
#include "../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/namespace.h"
]==],
            ["mcpp_generated/v/47.h"] = [==[
#define QRUOV_PARAM_3q127L3 1
#define PRG_IS_AES 1
#define QRUOV_PRIM_OQS 1
#define QRUOV_NAMESPACE_PREFIX qruov_3q127L3_aes_ref_
#include "../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/namespace.h"
]==],
            ["mcpp_generated/v/48.h"] = [==[
#define QRUOV_PARAM_3q127L3 1
#define PRG_IS_AES 0
#define QRUOV_PRIM_OQS 1
#define QRUOV_NAMESPACE_PREFIX qruov_3q127L3_shake_ref_
#include "../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/namespace.h"
]==],
            ["mcpp_generated/v/49.h"] = [==[
#define QRUOV_PARAM_3q127L10 1
#define PRG_IS_AES 1
#define QRUOV_PRIM_OQS 1
#define QRUOV_NAMESPACE_PREFIX qruov_3q127L10_aes_ref_
#include "../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/namespace.h"
]==],
            ["mcpp_generated/v/50.h"] = [==[
#define QRUOV_PARAM_3q127L10 1
#define PRG_IS_AES 0
#define QRUOV_PRIM_OQS 1
#define QRUOV_NAMESPACE_PREFIX qruov_3q127L10_shake_ref_
#include "../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/namespace.h"
]==],
            ["mcpp_generated/v/51.h"] = [==[
#define QRUOV_PARAM_5q7L10 1
#define PRG_IS_AES 1
#define QRUOV_PRIM_OQS 1
#define QRUOV_NAMESPACE_PREFIX qruov_5q7L10_aes_ref_
#include "../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/namespace.h"
]==],
            ["mcpp_generated/v/52.h"] = [==[
#define QRUOV_PARAM_5q7L10 1
#define PRG_IS_AES 0
#define QRUOV_PRIM_OQS 1
#define QRUOV_NAMESPACE_PREFIX qruov_5q7L10_shake_ref_
#include "../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/namespace.h"
]==],
            ["mcpp_generated/v/53.h"] = [==[
#define QRUOV_PARAM_5q31L3 1
#define PRG_IS_AES 1
#define QRUOV_PRIM_OQS 1
#define QRUOV_NAMESPACE_PREFIX qruov_5q31L3_aes_ref_
#include "../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/namespace.h"
]==],
            ["mcpp_generated/v/54.h"] = [==[
#define QRUOV_PARAM_5q31L3 1
#define PRG_IS_AES 0
#define QRUOV_PRIM_OQS 1
#define QRUOV_NAMESPACE_PREFIX qruov_5q31L3_shake_ref_
#include "../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/namespace.h"
]==],
            ["mcpp_generated/v/55.h"] = [==[
#define QRUOV_PARAM_5q31L10 1
#define PRG_IS_AES 1
#define QRUOV_PRIM_OQS 1
#define QRUOV_NAMESPACE_PREFIX qruov_5q31L10_aes_ref_
#include "../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/namespace.h"
]==],
            ["mcpp_generated/v/56.h"] = [==[
#define QRUOV_PARAM_5q31L10 1
#define PRG_IS_AES 0
#define QRUOV_PRIM_OQS 1
#define QRUOV_NAMESPACE_PREFIX qruov_5q31L10_shake_ref_
#include "../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/namespace.h"
]==],
            ["mcpp_generated/v/57.h"] = [==[
#define QRUOV_PARAM_5q127L3 1
#define PRG_IS_AES 1
#define QRUOV_PRIM_OQS 1
#define QRUOV_NAMESPACE_PREFIX qruov_5q127L3_aes_ref_
#include "../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/namespace.h"
]==],
            ["mcpp_generated/v/58.h"] = [==[
#define QRUOV_PARAM_5q127L3 1
#define PRG_IS_AES 0
#define QRUOV_PRIM_OQS 1
#define QRUOV_NAMESPACE_PREFIX qruov_5q127L3_shake_ref_
#include "../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/namespace.h"
]==],
            ["mcpp_generated/v/59.h"] = [==[
#define QRUOV_PARAM_5q127L10 1
#define PRG_IS_AES 1
#define QRUOV_PRIM_OQS 1
#define QRUOV_NAMESPACE_PREFIX qruov_5q127L10_aes_ref_
#include "../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/namespace.h"
]==],
            ["mcpp_generated/v/60.h"] = [==[
#define QRUOV_PARAM_5q127L10 1
#define PRG_IS_AES 0
#define QRUOV_PRIM_OQS 1
#define QRUOV_NAMESPACE_PREFIX qruov_5q127L10_shake_ref_
#include "../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/namespace.h"
]==],
            ["mcpp_generated/v/61.h"] = [==[
#define SNOVA_OPT 10
#define SNOVA_NAME SNOVA_I_K
#define SNOVA_v 29
#define SNOVA_o 3
#define SNOVA_q 16
#define SNOVA_l 4
#define SNOVA_r 8
#define SNOVA_m1 5
]==],
            ["mcpp_generated/v/62.h"] = [==[
#define SNOVA_OPT 10
#define SNOVA_NAME SNOVA_I_K_AES
#define SNOVA_v 29
#define SNOVA_o 3
#define SNOVA_q 16
#define SNOVA_l 4
#define SNOVA_r 8
#define SNOVA_m1 5
#define AESCTR 1
]==],
            ["mcpp_generated/v/63.h"] = [==[
#define SNOVA_OPT 10
#define SNOVA_NAME SNOVA_I_B
#define SNOVA_v 27
#define SNOVA_o 4
#define SNOVA_q 16
#define SNOVA_l 4
#define SNOVA_r 6
#define SNOVA_m1 5
]==],
            ["mcpp_generated/v/64.h"] = [==[
#define SNOVA_OPT 10
#define SNOVA_NAME SNOVA_I_B_AES
#define SNOVA_v 27
#define SNOVA_o 4
#define SNOVA_q 16
#define SNOVA_l 4
#define SNOVA_r 6
#define SNOVA_m1 5
#define AESCTR 1
]==],
            ["mcpp_generated/v/65.h"] = [==[
#define SNOVA_OPT 10
#define SNOVA_NAME SNOVA_I_S
#define SNOVA_v 27
#define SNOVA_o 5
#define SNOVA_q 16
#define SNOVA_l 4
]==],
            ["mcpp_generated/v/66.h"] = [==[
#define SNOVA_OPT 10
#define SNOVA_NAME SNOVA_I_S_AES
#define SNOVA_v 27
#define SNOVA_o 5
#define SNOVA_q 16
#define SNOVA_l 4
#define AESCTR 1
]==],
            ["mcpp_generated/v/67.h"] = [==[
#define SNOVA_OPT 10
#define SNOVA_NAME SNOVA_III_K
#define SNOVA_v 38
#define SNOVA_o 4
#define SNOVA_q 16
#define SNOVA_l 4
#define SNOVA_r 8
#define SNOVA_m1 7
]==],
            ["mcpp_generated/v/68.h"] = [==[
#define SNOVA_OPT 10
#define SNOVA_NAME SNOVA_III_K_AES
#define SNOVA_v 38
#define SNOVA_o 4
#define SNOVA_q 16
#define SNOVA_l 4
#define SNOVA_r 8
#define SNOVA_m1 7
#define AESCTR 1
]==],
            ["mcpp_generated/v/69.h"] = [==[
#define SNOVA_OPT 10
#define SNOVA_NAME SNOVA_III_B
#define SNOVA_v 38
#define SNOVA_o 5
#define SNOVA_q 16
#define SNOVA_l 4
#define SNOVA_r 6
]==],
            ["mcpp_generated/v/70.h"] = [==[
#define SNOVA_OPT 10
#define SNOVA_NAME SNOVA_III_B_AES
#define SNOVA_v 38
#define SNOVA_o 5
#define SNOVA_q 16
#define SNOVA_l 4
#define SNOVA_r 6
#define AESCTR 1
]==],
            ["mcpp_generated/v/71.h"] = [==[
#define SNOVA_OPT 10
#define SNOVA_NAME SNOVA_III_S
#define SNOVA_v 38
#define SNOVA_o 6
#define SNOVA_q 16
#define SNOVA_l 4
#define SNOVA_r 5
]==],
            ["mcpp_generated/v/72.h"] = [==[
#define SNOVA_OPT 10
#define SNOVA_NAME SNOVA_III_S_AES
#define SNOVA_v 38
#define SNOVA_o 6
#define SNOVA_q 16
#define SNOVA_l 4
#define SNOVA_r 5
#define AESCTR 1
]==],
            ["mcpp_generated/v/73.h"] = [==[
#define SNOVA_OPT 10
#define SNOVA_NAME SNOVA_V_K
#define SNOVA_v 40
#define SNOVA_o 4
#define SNOVA_q 16
#define SNOVA_l 5
#define SNOVA_r 8
]==],
            ["mcpp_generated/v/74.h"] = [==[
#define SNOVA_OPT 10
#define SNOVA_NAME SNOVA_V_K_AES
#define SNOVA_v 40
#define SNOVA_o 4
#define SNOVA_q 16
#define SNOVA_l 5
#define SNOVA_r 8
#define AESCTR 1
]==],
            ["mcpp_generated/v/75.h"] = [==[
#define SNOVA_OPT 10
#define SNOVA_NAME SNOVA_V_B
#define SNOVA_v 40
#define SNOVA_o 5
#define SNOVA_q 16
#define SNOVA_l 5
#define SNOVA_r 6
]==],
            ["mcpp_generated/v/76.h"] = [==[
#define SNOVA_OPT 10
#define SNOVA_NAME SNOVA_V_B_AES
#define SNOVA_v 40
#define SNOVA_o 5
#define SNOVA_q 16
#define SNOVA_l 5
#define SNOVA_r 6
#define AESCTR 1
]==],
            ["mcpp_generated/v/77.h"] = [==[
#define SNOVA_OPT 10
#define SNOVA_NAME SNOVA_V_S
#define SNOVA_v 40
#define SNOVA_o 6
#define SNOVA_q 16
#define SNOVA_l 5
]==],
            ["mcpp_generated/v/78.h"] = [==[
#define SNOVA_OPT 10
#define SNOVA_NAME SNOVA_V_S_AES
#define SNOVA_v 40
#define SNOVA_o 6
#define SNOVA_q 16
#define SNOVA_l 5
#define AESCTR 1
]==],
            ["mcpp_generated/v/79.h"] = [==[
#define SQISIGN_BUILD_TYPE_REF ON
#define SQISIGN_VARIANT p324_3
#define SQISIGN_GF_IMPL_REF ON
#define ENABLE_SIGN ON
#define SQISIGN_NAMESPACE_GENERIC_AS_VARIANT 1
]==],
            ["mcpp_generated/v/80.h"] = [==[
#define SQISIGN_BUILD_TYPE_REF ON
#define SQISIGN_VARIANT p500_27
#define SQISIGN_GF_IMPL_REF ON
#define ENABLE_SIGN ON
#define SQISIGN_NAMESPACE_GENERIC_AS_VARIANT 1
]==],
            ["mcpp_generated/v/81.h"] = [==[
#define SQISIGN_BUILD_TYPE_REF ON
#define SQISIGN_VARIANT p664_17
#define SQISIGN_GF_IMPL_REF ON
#define ENABLE_SIGN ON
#define SQISIGN_NAMESPACE_GENERIC_AS_VARIANT 1
]==],
            ["mcpp_generated/w/g0/KeccakP-1600-opt64_0.c"] = [==[
#include "../../v/0.h"
#include "../../../liboqs-0.17.0/src/common/sha3/xkcp_low/KeccakP-1600/plain-64bits/KeccakP-1600-opt64.c"
]==],
            ["mcpp_generated/w/g0/aes_0.c"] = [==[
#include "../../v/0.h"
#include "../../../liboqs-0.17.0/src/common/aes/aes.c"
]==],
            ["mcpp_generated/w/g0/aes_ossl_0.c"] = [==[
#include "../../v/0.h"
#include "../../../liboqs-0.17.0/src/common/aes/aes_ossl.c"
]==],
            ["mcpp_generated/w/g0/common_0.c"] = [==[
#include "../../v/0.h"
#include "../../../liboqs-0.17.0/src/common/common.c"
]==],
            ["mcpp_generated/w/g0/fips202_0.c"] = [==[
#include "../../v/0.h"
#include "../../../liboqs-0.17.0/src/common/pqclean_shims/fips202.c"
]==],
            ["mcpp_generated/w/g0/fips202x4_0.c"] = [==[
#include "../../v/0.h"
#include "../../../liboqs-0.17.0/src/common/pqclean_shims/fips202x4.c"
]==],
            ["mcpp_generated/w/g0/ossl_helpers_0.c"] = [==[
#include "../../v/0.h"
#include "../../../liboqs-0.17.0/src/common/ossl_helpers.c"
]==],
            ["mcpp_generated/w/g0/rand_0.c"] = [==[
#include "../../v/0.h"
#include "../../../liboqs-0.17.0/src/common/rand/rand.c"
]==],
            ["mcpp_generated/w/g0/sha2_0.c"] = [==[
#include "../../v/0.h"
#include "../../../liboqs-0.17.0/src/common/sha2/sha2.c"
]==],
            ["mcpp_generated/w/g0/sha2_ossl_0.c"] = [==[
#include "../../v/0.h"
#include "../../../liboqs-0.17.0/src/common/sha2/sha2_ossl.c"
]==],
            ["mcpp_generated/w/g0/sha3_0.c"] = [==[
#include "../../v/0.h"
#include "../../../liboqs-0.17.0/src/common/sha3/sha3.c"
]==],
            ["mcpp_generated/w/g0/sha3x4_0.c"] = [==[
#include "../../v/0.h"
#include "../../../liboqs-0.17.0/src/common/sha3/sha3x4.c"
]==],
            ["mcpp_generated/w/g0/xkcp_sha3_0.c"] = [==[
#include "../../v/0.h"
#include "../../../liboqs-0.17.0/src/common/sha3/xkcp_sha3.c"
]==],
            ["mcpp_generated/w/g0/xkcp_sha3x4_0.c"] = [==[
#include "../../v/0.h"
#include "../../../liboqs-0.17.0/src/common/sha3/xkcp_sha3x4.c"
]==],
            ["mcpp_generated/w/g1/KeccakP-1600-times4-on1_0.c"] = [==[
#include "../../v/0.h"
#include "../../../liboqs-0.17.0/src/common/sha3/xkcp_low/KeccakP-1600times4/serial/KeccakP-1600-times4-on1.c"
]==],
            ["mcpp_generated/w/g10/ct_0.c"] = [==[
#include "../../v/11.h"
#include "../../../liboqs-0.17.0/src/sig/ml_dsa/mldsa-native_ml-dsa-65_ref/mldsa/src/ct.c"
]==],
            ["mcpp_generated/w/g10/debug_0.c"] = [==[
#include "../../v/11.h"
#include "../../../liboqs-0.17.0/src/sig/ml_dsa/mldsa-native_ml-dsa-65_ref/mldsa/src/debug.c"
]==],
            ["mcpp_generated/w/g10/packing_0.c"] = [==[
#include "../../v/11.h"
#include "../../../liboqs-0.17.0/src/sig/ml_dsa/mldsa-native_ml-dsa-65_ref/mldsa/src/packing.c"
]==],
            ["mcpp_generated/w/g10/poly_0.c"] = [==[
#include "../../v/11.h"
#include "../../../liboqs-0.17.0/src/sig/ml_dsa/mldsa-native_ml-dsa-65_ref/mldsa/src/poly.c"
]==],
            ["mcpp_generated/w/g10/poly_kl_0.c"] = [==[
#include "../../v/11.h"
#include "../../../liboqs-0.17.0/src/sig/ml_dsa/mldsa-native_ml-dsa-65_ref/mldsa/src/poly_kl.c"
]==],
            ["mcpp_generated/w/g10/polyvec_0.c"] = [==[
#include "../../v/11.h"
#include "../../../liboqs-0.17.0/src/sig/ml_dsa/mldsa-native_ml-dsa-65_ref/mldsa/src/polyvec.c"
]==],
            ["mcpp_generated/w/g10/polyvec_lazy_0.c"] = [==[
#include "../../v/11.h"
#include "../../../liboqs-0.17.0/src/sig/ml_dsa/mldsa-native_ml-dsa-65_ref/mldsa/src/polyvec_lazy.c"
]==],
            ["mcpp_generated/w/g10/sig_glue_0.c"] = [==[
#include "../../v/11.h"
#include "../../../liboqs-0.17.0/src/sig/ml_dsa/mldsa-native_ml-dsa-65_ref/integration/liboqs/sig_glue.c"
]==],
            ["mcpp_generated/w/g10/sig_ml_dsa_65_0.c"] = [==[
#include "../../v/11.h"
#include "../../../liboqs-0.17.0/src/sig/ml_dsa/sig_ml_dsa_65.c"
]==],
            ["mcpp_generated/w/g10/sign_0.c"] = [==[
#include "../../v/11.h"
#include "../../../liboqs-0.17.0/src/sig/ml_dsa/mldsa-native_ml-dsa-65_ref/mldsa/src/sign.c"
]==],
            ["mcpp_generated/w/g11/ct_0.c"] = [==[
#include "../../v/12.h"
#include "../../../liboqs-0.17.0/src/sig/ml_dsa/mldsa-native_ml-dsa-87_ref/mldsa/src/ct.c"
]==],
            ["mcpp_generated/w/g11/debug_0.c"] = [==[
#include "../../v/12.h"
#include "../../../liboqs-0.17.0/src/sig/ml_dsa/mldsa-native_ml-dsa-87_ref/mldsa/src/debug.c"
]==],
            ["mcpp_generated/w/g11/packing_0.c"] = [==[
#include "../../v/12.h"
#include "../../../liboqs-0.17.0/src/sig/ml_dsa/mldsa-native_ml-dsa-87_ref/mldsa/src/packing.c"
]==],
            ["mcpp_generated/w/g11/poly_0.c"] = [==[
#include "../../v/12.h"
#include "../../../liboqs-0.17.0/src/sig/ml_dsa/mldsa-native_ml-dsa-87_ref/mldsa/src/poly.c"
]==],
            ["mcpp_generated/w/g11/poly_kl_0.c"] = [==[
#include "../../v/12.h"
#include "../../../liboqs-0.17.0/src/sig/ml_dsa/mldsa-native_ml-dsa-87_ref/mldsa/src/poly_kl.c"
]==],
            ["mcpp_generated/w/g11/polyvec_0.c"] = [==[
#include "../../v/12.h"
#include "../../../liboqs-0.17.0/src/sig/ml_dsa/mldsa-native_ml-dsa-87_ref/mldsa/src/polyvec.c"
]==],
            ["mcpp_generated/w/g11/polyvec_lazy_0.c"] = [==[
#include "../../v/12.h"
#include "../../../liboqs-0.17.0/src/sig/ml_dsa/mldsa-native_ml-dsa-87_ref/mldsa/src/polyvec_lazy.c"
]==],
            ["mcpp_generated/w/g11/sig_glue_0.c"] = [==[
#include "../../v/12.h"
#include "../../../liboqs-0.17.0/src/sig/ml_dsa/mldsa-native_ml-dsa-87_ref/integration/liboqs/sig_glue.c"
]==],
            ["mcpp_generated/w/g11/sig_ml_dsa_87_0.c"] = [==[
#include "../../v/12.h"
#include "../../../liboqs-0.17.0/src/sig/ml_dsa/sig_ml_dsa_87.c"
]==],
            ["mcpp_generated/w/g11/sign_0.c"] = [==[
#include "../../v/12.h"
#include "../../../liboqs-0.17.0/src/sig/ml_dsa/mldsa-native_ml-dsa-87_ref/mldsa/src/sign.c"
]==],
            ["mcpp_generated/w/g12/blc_ct_default_0.c"] = [==[
#include "../../v/13.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ct_default.c"
]==],
            ["mcpp_generated/w/g12/blc_ct_memopt_0.c"] = [==[
#include "../../v/13.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ct_memopt.c"
]==],
            ["mcpp_generated/w/g12/blc_ot_default_0.c"] = [==[
#include "../../v/13.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ot_default.c"
]==],
            ["mcpp_generated/w/g12/blc_ot_memopt_0.c"] = [==[
#include "../../v/13.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ot_memopt.c"
]==],
            ["mcpp_generated/w/g12/crypto_sign_0.c"] = [==[
#include "../../v/13.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/crypto_sign.c"
]==],
            ["mcpp_generated/w/g12/expand_mq_0.c"] = [==[
#include "../../v/13.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/expand_mq.c"
]==],
            ["mcpp_generated/w/g12/ggm_tree_large_bfs_0.c"] = [==[
#include "../../v/13.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_bfs.c"
]==],
            ["mcpp_generated/w/g12/ggm_tree_large_common_impl_0.c"] = [==[
#include "../../v/13.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_common_impl.c"
]==],
            ["mcpp_generated/w/g12/ggm_tree_large_dfs_0.c"] = [==[
#include "../../v/13.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_dfs.c"
]==],
            ["mcpp_generated/w/g12/ggm_tree_large_incr_0.c"] = [==[
#include "../../v/13.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_incr.c"
]==],
            ["mcpp_generated/w/g12/ggm_tree_large_incr_batch_0.c"] = [==[
#include "../../v/13.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_incr_batch.c"
]==],
            ["mcpp_generated/w/g12/ggm_tree_small_0.c"] = [==[
#include "../../v/13.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_small.c"
]==],
            ["mcpp_generated/w/g12/ggm_tree_small_incr_0.c"] = [==[
#include "../../v/13.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_small_incr.c"
]==],
            ["mcpp_generated/w/g12/ggm_tree_small_incr_batch_0.c"] = [==[
#include "../../v/13.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_small_incr_batch.c"
]==],
            ["mcpp_generated/w/g12/keygen_0.c"] = [==[
#include "../../v/13.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/keygen.c"
]==],
            ["mcpp_generated/w/g12/piop_bitslice_0.c"] = [==[
#include "../../v/13.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/piop_bitslice.c"
]==],
            ["mcpp_generated/w/g12/piop_default_0.c"] = [==[
#include "../../v/13.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/piop_default.c"
]==],
            ["mcpp_generated/w/g12/piop_memopt_0.c"] = [==[
#include "../../v/13.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/piop_memopt.c"
]==],
            ["mcpp_generated/w/g12/prg_0.c"] = [==[
#include "../../v/13.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/prg.c"
]==],
            ["mcpp_generated/w/g12/rijndael_aes_ni_0.c"] = [==[
#include "../../v/13.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_aes_ni.c"
]==],
            ["mcpp_generated/w/g12/rijndael_arm_aes_0.c"] = [==[
#include "../../v/13.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_arm_aes.c"
]==],
            ["mcpp_generated/w/g12/rijndael_ct64_0.c"] = [==[
#include "../../v/13.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_ct64.c"
]==],
            ["mcpp_generated/w/g12/rijndael_external_0.c"] = [==[
#include "../../v/13.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_external.c"
]==],
            ["mcpp_generated/w/g12/rijndael_ref_0.c"] = [==[
#include "../../v/13.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_ref.c"
]==],
            ["mcpp_generated/w/g12/rijndael_table_0.c"] = [==[
#include "../../v/13.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_table.c"
]==],
            ["mcpp_generated/w/g12/rijndael_vaes_0.c"] = [==[
#include "../../v/13.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_vaes.c"
]==],
            ["mcpp_generated/w/g12/seed_expand_0.c"] = [==[
#include "../../v/13.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/seed_expand.c"
]==],
            ["mcpp_generated/w/g12/sign_0.c"] = [==[
#include "../../v/13.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/sign.c"
]==],
            ["mcpp_generated/w/g12/sign_memopt_0.c"] = [==[
#include "../../v/13.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/sign_memopt.c"
]==],
            ["mcpp_generated/w/g12/sign_pre_0.c"] = [==[
#include "../../v/13.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/sign_pre.c"
]==],
            ["mcpp_generated/w/g12/verify_stream_ct_0.c"] = [==[
#include "../../v/13.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/verify_stream_ct.c"
]==],
            ["mcpp_generated/w/g12/verify_stream_ot_0.c"] = [==[
#include "../../v/13.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/verify_stream_ot.c"
]==],
            ["mcpp_generated/w/g12/xof_0.c"] = [==[
#include "../../v/13.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/xof.c"
]==],
            ["mcpp_generated/w/g13/blc_ct_default_0.c"] = [==[
#include "../../v/14.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ct_default.c"
]==],
            ["mcpp_generated/w/g13/blc_ct_memopt_0.c"] = [==[
#include "../../v/14.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ct_memopt.c"
]==],
            ["mcpp_generated/w/g13/blc_ot_default_0.c"] = [==[
#include "../../v/14.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ot_default.c"
]==],
            ["mcpp_generated/w/g13/blc_ot_memopt_0.c"] = [==[
#include "../../v/14.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ot_memopt.c"
]==],
            ["mcpp_generated/w/g13/crypto_sign_0.c"] = [==[
#include "../../v/14.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/crypto_sign.c"
]==],
            ["mcpp_generated/w/g13/expand_mq_0.c"] = [==[
#include "../../v/14.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/expand_mq.c"
]==],
            ["mcpp_generated/w/g13/ggm_tree_large_bfs_0.c"] = [==[
#include "../../v/14.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_bfs.c"
]==],
            ["mcpp_generated/w/g13/ggm_tree_large_common_impl_0.c"] = [==[
#include "../../v/14.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_common_impl.c"
]==],
            ["mcpp_generated/w/g13/ggm_tree_large_dfs_0.c"] = [==[
#include "../../v/14.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_dfs.c"
]==],
            ["mcpp_generated/w/g13/ggm_tree_large_incr_0.c"] = [==[
#include "../../v/14.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_incr.c"
]==],
            ["mcpp_generated/w/g13/ggm_tree_large_incr_batch_0.c"] = [==[
#include "../../v/14.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_incr_batch.c"
]==],
            ["mcpp_generated/w/g13/ggm_tree_small_0.c"] = [==[
#include "../../v/14.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_small.c"
]==],
            ["mcpp_generated/w/g13/ggm_tree_small_incr_0.c"] = [==[
#include "../../v/14.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_small_incr.c"
]==],
            ["mcpp_generated/w/g13/ggm_tree_small_incr_batch_0.c"] = [==[
#include "../../v/14.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_small_incr_batch.c"
]==],
            ["mcpp_generated/w/g13/keygen_0.c"] = [==[
#include "../../v/14.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/keygen.c"
]==],
            ["mcpp_generated/w/g13/piop_bitslice_0.c"] = [==[
#include "../../v/14.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/piop_bitslice.c"
]==],
            ["mcpp_generated/w/g13/piop_default_0.c"] = [==[
#include "../../v/14.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/piop_default.c"
]==],
            ["mcpp_generated/w/g13/piop_memopt_0.c"] = [==[
#include "../../v/14.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/piop_memopt.c"
]==],
            ["mcpp_generated/w/g13/prg_0.c"] = [==[
#include "../../v/14.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/prg.c"
]==],
            ["mcpp_generated/w/g13/rijndael_aes_ni_0.c"] = [==[
#include "../../v/14.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_aes_ni.c"
]==],
            ["mcpp_generated/w/g13/rijndael_arm_aes_0.c"] = [==[
#include "../../v/14.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_arm_aes.c"
]==],
            ["mcpp_generated/w/g13/rijndael_ct64_0.c"] = [==[
#include "../../v/14.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_ct64.c"
]==],
            ["mcpp_generated/w/g13/rijndael_external_0.c"] = [==[
#include "../../v/14.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_external.c"
]==],
            ["mcpp_generated/w/g13/rijndael_ref_0.c"] = [==[
#include "../../v/14.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_ref.c"
]==],
            ["mcpp_generated/w/g13/rijndael_table_0.c"] = [==[
#include "../../v/14.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_table.c"
]==],
            ["mcpp_generated/w/g13/rijndael_vaes_0.c"] = [==[
#include "../../v/14.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_vaes.c"
]==],
            ["mcpp_generated/w/g13/seed_expand_0.c"] = [==[
#include "../../v/14.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/seed_expand.c"
]==],
            ["mcpp_generated/w/g13/sign_0.c"] = [==[
#include "../../v/14.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/sign.c"
]==],
            ["mcpp_generated/w/g13/sign_memopt_0.c"] = [==[
#include "../../v/14.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/sign_memopt.c"
]==],
            ["mcpp_generated/w/g13/sign_pre_0.c"] = [==[
#include "../../v/14.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/sign_pre.c"
]==],
            ["mcpp_generated/w/g13/verify_stream_ct_0.c"] = [==[
#include "../../v/14.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/verify_stream_ct.c"
]==],
            ["mcpp_generated/w/g13/verify_stream_ot_0.c"] = [==[
#include "../../v/14.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/verify_stream_ot.c"
]==],
            ["mcpp_generated/w/g13/xof_0.c"] = [==[
#include "../../v/14.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/xof.c"
]==],
            ["mcpp_generated/w/g14/blc_ct_default_0.c"] = [==[
#include "../../v/15.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ct_default.c"
]==],
            ["mcpp_generated/w/g14/blc_ct_memopt_0.c"] = [==[
#include "../../v/15.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ct_memopt.c"
]==],
            ["mcpp_generated/w/g14/blc_ot_default_0.c"] = [==[
#include "../../v/15.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ot_default.c"
]==],
            ["mcpp_generated/w/g14/blc_ot_memopt_0.c"] = [==[
#include "../../v/15.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ot_memopt.c"
]==],
            ["mcpp_generated/w/g14/crypto_sign_0.c"] = [==[
#include "../../v/15.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/crypto_sign.c"
]==],
            ["mcpp_generated/w/g14/expand_mq_0.c"] = [==[
#include "../../v/15.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/expand_mq.c"
]==],
            ["mcpp_generated/w/g14/ggm_tree_large_bfs_0.c"] = [==[
#include "../../v/15.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_bfs.c"
]==],
            ["mcpp_generated/w/g14/ggm_tree_large_common_impl_0.c"] = [==[
#include "../../v/15.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_common_impl.c"
]==],
            ["mcpp_generated/w/g14/ggm_tree_large_dfs_0.c"] = [==[
#include "../../v/15.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_dfs.c"
]==],
            ["mcpp_generated/w/g14/ggm_tree_large_incr_0.c"] = [==[
#include "../../v/15.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_incr.c"
]==],
            ["mcpp_generated/w/g14/ggm_tree_large_incr_batch_0.c"] = [==[
#include "../../v/15.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_incr_batch.c"
]==],
            ["mcpp_generated/w/g14/ggm_tree_small_0.c"] = [==[
#include "../../v/15.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_small.c"
]==],
            ["mcpp_generated/w/g14/ggm_tree_small_incr_0.c"] = [==[
#include "../../v/15.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_small_incr.c"
]==],
            ["mcpp_generated/w/g14/ggm_tree_small_incr_batch_0.c"] = [==[
#include "../../v/15.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_small_incr_batch.c"
]==],
            ["mcpp_generated/w/g14/keygen_0.c"] = [==[
#include "../../v/15.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/keygen.c"
]==],
            ["mcpp_generated/w/g14/piop_bitslice_0.c"] = [==[
#include "../../v/15.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/piop_bitslice.c"
]==],
            ["mcpp_generated/w/g14/piop_default_0.c"] = [==[
#include "../../v/15.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/piop_default.c"
]==],
            ["mcpp_generated/w/g14/piop_memopt_0.c"] = [==[
#include "../../v/15.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/piop_memopt.c"
]==],
            ["mcpp_generated/w/g14/prg_0.c"] = [==[
#include "../../v/15.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/prg.c"
]==],
            ["mcpp_generated/w/g14/rijndael_aes_ni_0.c"] = [==[
#include "../../v/15.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_aes_ni.c"
]==],
            ["mcpp_generated/w/g14/rijndael_arm_aes_0.c"] = [==[
#include "../../v/15.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_arm_aes.c"
]==],
            ["mcpp_generated/w/g14/rijndael_ct64_0.c"] = [==[
#include "../../v/15.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_ct64.c"
]==],
            ["mcpp_generated/w/g14/rijndael_external_0.c"] = [==[
#include "../../v/15.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_external.c"
]==],
            ["mcpp_generated/w/g14/rijndael_ref_0.c"] = [==[
#include "../../v/15.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_ref.c"
]==],
            ["mcpp_generated/w/g14/rijndael_table_0.c"] = [==[
#include "../../v/15.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_table.c"
]==],
            ["mcpp_generated/w/g14/rijndael_vaes_0.c"] = [==[
#include "../../v/15.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_vaes.c"
]==],
            ["mcpp_generated/w/g14/seed_expand_0.c"] = [==[
#include "../../v/15.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/seed_expand.c"
]==],
            ["mcpp_generated/w/g14/sign_0.c"] = [==[
#include "../../v/15.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/sign.c"
]==],
            ["mcpp_generated/w/g14/sign_memopt_0.c"] = [==[
#include "../../v/15.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/sign_memopt.c"
]==],
            ["mcpp_generated/w/g14/sign_pre_0.c"] = [==[
#include "../../v/15.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/sign_pre.c"
]==],
            ["mcpp_generated/w/g14/verify_stream_ct_0.c"] = [==[
#include "../../v/15.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/verify_stream_ct.c"
]==],
            ["mcpp_generated/w/g14/verify_stream_ot_0.c"] = [==[
#include "../../v/15.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/verify_stream_ot.c"
]==],
            ["mcpp_generated/w/g14/xof_0.c"] = [==[
#include "../../v/15.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/xof.c"
]==],
            ["mcpp_generated/w/g15/blc_ct_default_0.c"] = [==[
#include "../../v/16.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ct_default.c"
]==],
            ["mcpp_generated/w/g15/blc_ct_memopt_0.c"] = [==[
#include "../../v/16.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ct_memopt.c"
]==],
            ["mcpp_generated/w/g15/blc_ot_default_0.c"] = [==[
#include "../../v/16.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ot_default.c"
]==],
            ["mcpp_generated/w/g15/blc_ot_memopt_0.c"] = [==[
#include "../../v/16.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ot_memopt.c"
]==],
            ["mcpp_generated/w/g15/crypto_sign_0.c"] = [==[
#include "../../v/16.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/crypto_sign.c"
]==],
            ["mcpp_generated/w/g15/expand_mq_0.c"] = [==[
#include "../../v/16.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/expand_mq.c"
]==],
            ["mcpp_generated/w/g15/ggm_tree_large_bfs_0.c"] = [==[
#include "../../v/16.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_bfs.c"
]==],
            ["mcpp_generated/w/g15/ggm_tree_large_common_impl_0.c"] = [==[
#include "../../v/16.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_common_impl.c"
]==],
            ["mcpp_generated/w/g15/ggm_tree_large_dfs_0.c"] = [==[
#include "../../v/16.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_dfs.c"
]==],
            ["mcpp_generated/w/g15/ggm_tree_large_incr_0.c"] = [==[
#include "../../v/16.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_incr.c"
]==],
            ["mcpp_generated/w/g15/ggm_tree_large_incr_batch_0.c"] = [==[
#include "../../v/16.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_incr_batch.c"
]==],
            ["mcpp_generated/w/g15/ggm_tree_small_0.c"] = [==[
#include "../../v/16.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_small.c"
]==],
            ["mcpp_generated/w/g15/ggm_tree_small_incr_0.c"] = [==[
#include "../../v/16.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_small_incr.c"
]==],
            ["mcpp_generated/w/g15/ggm_tree_small_incr_batch_0.c"] = [==[
#include "../../v/16.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_small_incr_batch.c"
]==],
            ["mcpp_generated/w/g15/keygen_0.c"] = [==[
#include "../../v/16.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/keygen.c"
]==],
            ["mcpp_generated/w/g15/piop_bitslice_0.c"] = [==[
#include "../../v/16.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/piop_bitslice.c"
]==],
            ["mcpp_generated/w/g15/piop_default_0.c"] = [==[
#include "../../v/16.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/piop_default.c"
]==],
            ["mcpp_generated/w/g15/piop_memopt_0.c"] = [==[
#include "../../v/16.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/piop_memopt.c"
]==],
            ["mcpp_generated/w/g15/prg_0.c"] = [==[
#include "../../v/16.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/prg.c"
]==],
            ["mcpp_generated/w/g15/rijndael_aes_ni_0.c"] = [==[
#include "../../v/16.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_aes_ni.c"
]==],
            ["mcpp_generated/w/g15/rijndael_arm_aes_0.c"] = [==[
#include "../../v/16.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_arm_aes.c"
]==],
            ["mcpp_generated/w/g15/rijndael_ct64_0.c"] = [==[
#include "../../v/16.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_ct64.c"
]==],
            ["mcpp_generated/w/g15/rijndael_external_0.c"] = [==[
#include "../../v/16.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_external.c"
]==],
            ["mcpp_generated/w/g15/rijndael_ref_0.c"] = [==[
#include "../../v/16.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_ref.c"
]==],
            ["mcpp_generated/w/g15/rijndael_table_0.c"] = [==[
#include "../../v/16.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_table.c"
]==],
            ["mcpp_generated/w/g15/rijndael_vaes_0.c"] = [==[
#include "../../v/16.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_vaes.c"
]==],
            ["mcpp_generated/w/g15/seed_expand_0.c"] = [==[
#include "../../v/16.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/seed_expand.c"
]==],
            ["mcpp_generated/w/g15/sign_0.c"] = [==[
#include "../../v/16.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/sign.c"
]==],
            ["mcpp_generated/w/g15/sign_memopt_0.c"] = [==[
#include "../../v/16.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/sign_memopt.c"
]==],
            ["mcpp_generated/w/g15/sign_pre_0.c"] = [==[
#include "../../v/16.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/sign_pre.c"
]==],
            ["mcpp_generated/w/g15/verify_stream_ct_0.c"] = [==[
#include "../../v/16.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/verify_stream_ct.c"
]==],
            ["mcpp_generated/w/g15/verify_stream_ot_0.c"] = [==[
#include "../../v/16.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/verify_stream_ot.c"
]==],
            ["mcpp_generated/w/g15/xof_0.c"] = [==[
#include "../../v/16.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/xof.c"
]==],
            ["mcpp_generated/w/g16/blc_ct_default_0.c"] = [==[
#include "../../v/17.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ct_default.c"
]==],
            ["mcpp_generated/w/g16/blc_ct_memopt_0.c"] = [==[
#include "../../v/17.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ct_memopt.c"
]==],
            ["mcpp_generated/w/g16/blc_ot_default_0.c"] = [==[
#include "../../v/17.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ot_default.c"
]==],
            ["mcpp_generated/w/g16/blc_ot_memopt_0.c"] = [==[
#include "../../v/17.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ot_memopt.c"
]==],
            ["mcpp_generated/w/g16/crypto_sign_0.c"] = [==[
#include "../../v/17.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/crypto_sign.c"
]==],
            ["mcpp_generated/w/g16/expand_mq_0.c"] = [==[
#include "../../v/17.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/expand_mq.c"
]==],
            ["mcpp_generated/w/g16/ggm_tree_large_bfs_0.c"] = [==[
#include "../../v/17.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_bfs.c"
]==],
            ["mcpp_generated/w/g16/ggm_tree_large_common_impl_0.c"] = [==[
#include "../../v/17.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_common_impl.c"
]==],
            ["mcpp_generated/w/g16/ggm_tree_large_dfs_0.c"] = [==[
#include "../../v/17.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_dfs.c"
]==],
            ["mcpp_generated/w/g16/ggm_tree_large_incr_0.c"] = [==[
#include "../../v/17.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_incr.c"
]==],
            ["mcpp_generated/w/g16/ggm_tree_large_incr_batch_0.c"] = [==[
#include "../../v/17.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_incr_batch.c"
]==],
            ["mcpp_generated/w/g16/ggm_tree_small_0.c"] = [==[
#include "../../v/17.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_small.c"
]==],
            ["mcpp_generated/w/g16/ggm_tree_small_incr_0.c"] = [==[
#include "../../v/17.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_small_incr.c"
]==],
            ["mcpp_generated/w/g16/ggm_tree_small_incr_batch_0.c"] = [==[
#include "../../v/17.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_small_incr_batch.c"
]==],
            ["mcpp_generated/w/g16/keygen_0.c"] = [==[
#include "../../v/17.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/keygen.c"
]==],
            ["mcpp_generated/w/g16/piop_bitslice_0.c"] = [==[
#include "../../v/17.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/piop_bitslice.c"
]==],
            ["mcpp_generated/w/g16/piop_default_0.c"] = [==[
#include "../../v/17.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/piop_default.c"
]==],
            ["mcpp_generated/w/g16/piop_memopt_0.c"] = [==[
#include "../../v/17.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/piop_memopt.c"
]==],
            ["mcpp_generated/w/g16/prg_0.c"] = [==[
#include "../../v/17.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/prg.c"
]==],
            ["mcpp_generated/w/g16/rijndael_aes_ni_0.c"] = [==[
#include "../../v/17.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_aes_ni.c"
]==],
            ["mcpp_generated/w/g16/rijndael_arm_aes_0.c"] = [==[
#include "../../v/17.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_arm_aes.c"
]==],
            ["mcpp_generated/w/g16/rijndael_ct64_0.c"] = [==[
#include "../../v/17.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_ct64.c"
]==],
            ["mcpp_generated/w/g16/rijndael_external_0.c"] = [==[
#include "../../v/17.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_external.c"
]==],
            ["mcpp_generated/w/g16/rijndael_ref_0.c"] = [==[
#include "../../v/17.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_ref.c"
]==],
            ["mcpp_generated/w/g16/rijndael_table_0.c"] = [==[
#include "../../v/17.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_table.c"
]==],
            ["mcpp_generated/w/g16/rijndael_vaes_0.c"] = [==[
#include "../../v/17.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_vaes.c"
]==],
            ["mcpp_generated/w/g16/seed_expand_0.c"] = [==[
#include "../../v/17.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/seed_expand.c"
]==],
            ["mcpp_generated/w/g16/sign_0.c"] = [==[
#include "../../v/17.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/sign.c"
]==],
            ["mcpp_generated/w/g16/sign_memopt_0.c"] = [==[
#include "../../v/17.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/sign_memopt.c"
]==],
            ["mcpp_generated/w/g16/sign_pre_0.c"] = [==[
#include "../../v/17.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/sign_pre.c"
]==],
            ["mcpp_generated/w/g16/verify_stream_ct_0.c"] = [==[
#include "../../v/17.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/verify_stream_ct.c"
]==],
            ["mcpp_generated/w/g16/verify_stream_ot_0.c"] = [==[
#include "../../v/17.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/verify_stream_ot.c"
]==],
            ["mcpp_generated/w/g16/xof_0.c"] = [==[
#include "../../v/17.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/xof.c"
]==],
            ["mcpp_generated/w/g17/blc_ct_default_0.c"] = [==[
#include "../../v/18.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ct_default.c"
]==],
            ["mcpp_generated/w/g17/blc_ct_memopt_0.c"] = [==[
#include "../../v/18.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ct_memopt.c"
]==],
            ["mcpp_generated/w/g17/blc_ot_default_0.c"] = [==[
#include "../../v/18.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ot_default.c"
]==],
            ["mcpp_generated/w/g17/blc_ot_memopt_0.c"] = [==[
#include "../../v/18.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ot_memopt.c"
]==],
            ["mcpp_generated/w/g17/crypto_sign_0.c"] = [==[
#include "../../v/18.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/crypto_sign.c"
]==],
            ["mcpp_generated/w/g17/expand_mq_0.c"] = [==[
#include "../../v/18.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/expand_mq.c"
]==],
            ["mcpp_generated/w/g17/ggm_tree_large_bfs_0.c"] = [==[
#include "../../v/18.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_bfs.c"
]==],
            ["mcpp_generated/w/g17/ggm_tree_large_common_impl_0.c"] = [==[
#include "../../v/18.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_common_impl.c"
]==],
            ["mcpp_generated/w/g17/ggm_tree_large_dfs_0.c"] = [==[
#include "../../v/18.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_dfs.c"
]==],
            ["mcpp_generated/w/g17/ggm_tree_large_incr_0.c"] = [==[
#include "../../v/18.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_incr.c"
]==],
            ["mcpp_generated/w/g17/ggm_tree_large_incr_batch_0.c"] = [==[
#include "../../v/18.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_incr_batch.c"
]==],
            ["mcpp_generated/w/g17/ggm_tree_small_0.c"] = [==[
#include "../../v/18.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_small.c"
]==],
            ["mcpp_generated/w/g17/ggm_tree_small_incr_0.c"] = [==[
#include "../../v/18.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_small_incr.c"
]==],
            ["mcpp_generated/w/g17/ggm_tree_small_incr_batch_0.c"] = [==[
#include "../../v/18.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_small_incr_batch.c"
]==],
            ["mcpp_generated/w/g17/keygen_0.c"] = [==[
#include "../../v/18.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/keygen.c"
]==],
            ["mcpp_generated/w/g17/piop_bitslice_0.c"] = [==[
#include "../../v/18.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/piop_bitslice.c"
]==],
            ["mcpp_generated/w/g17/piop_default_0.c"] = [==[
#include "../../v/18.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/piop_default.c"
]==],
            ["mcpp_generated/w/g17/piop_memopt_0.c"] = [==[
#include "../../v/18.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/piop_memopt.c"
]==],
            ["mcpp_generated/w/g17/prg_0.c"] = [==[
#include "../../v/18.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/prg.c"
]==],
            ["mcpp_generated/w/g17/rijndael_aes_ni_0.c"] = [==[
#include "../../v/18.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_aes_ni.c"
]==],
            ["mcpp_generated/w/g17/rijndael_arm_aes_0.c"] = [==[
#include "../../v/18.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_arm_aes.c"
]==],
            ["mcpp_generated/w/g17/rijndael_ct64_0.c"] = [==[
#include "../../v/18.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_ct64.c"
]==],
            ["mcpp_generated/w/g17/rijndael_external_0.c"] = [==[
#include "../../v/18.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_external.c"
]==],
            ["mcpp_generated/w/g17/rijndael_ref_0.c"] = [==[
#include "../../v/18.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_ref.c"
]==],
            ["mcpp_generated/w/g17/rijndael_table_0.c"] = [==[
#include "../../v/18.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_table.c"
]==],
            ["mcpp_generated/w/g17/rijndael_vaes_0.c"] = [==[
#include "../../v/18.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_vaes.c"
]==],
            ["mcpp_generated/w/g17/seed_expand_0.c"] = [==[
#include "../../v/18.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/seed_expand.c"
]==],
            ["mcpp_generated/w/g17/sign_0.c"] = [==[
#include "../../v/18.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/sign.c"
]==],
            ["mcpp_generated/w/g17/sign_memopt_0.c"] = [==[
#include "../../v/18.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/sign_memopt.c"
]==],
            ["mcpp_generated/w/g17/sign_pre_0.c"] = [==[
#include "../../v/18.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/sign_pre.c"
]==],
            ["mcpp_generated/w/g17/verify_stream_ct_0.c"] = [==[
#include "../../v/18.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/verify_stream_ct.c"
]==],
            ["mcpp_generated/w/g17/verify_stream_ot_0.c"] = [==[
#include "../../v/18.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/verify_stream_ot.c"
]==],
            ["mcpp_generated/w/g17/xof_0.c"] = [==[
#include "../../v/18.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/xof.c"
]==],
            ["mcpp_generated/w/g18/blc_ct_default_0.c"] = [==[
#include "../../v/19.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ct_default.c"
]==],
            ["mcpp_generated/w/g18/blc_ct_memopt_0.c"] = [==[
#include "../../v/19.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ct_memopt.c"
]==],
            ["mcpp_generated/w/g18/blc_ot_default_0.c"] = [==[
#include "../../v/19.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ot_default.c"
]==],
            ["mcpp_generated/w/g18/blc_ot_memopt_0.c"] = [==[
#include "../../v/19.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ot_memopt.c"
]==],
            ["mcpp_generated/w/g18/crypto_sign_0.c"] = [==[
#include "../../v/19.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/crypto_sign.c"
]==],
            ["mcpp_generated/w/g18/expand_mq_0.c"] = [==[
#include "../../v/19.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/expand_mq.c"
]==],
            ["mcpp_generated/w/g18/ggm_tree_large_bfs_0.c"] = [==[
#include "../../v/19.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_bfs.c"
]==],
            ["mcpp_generated/w/g18/ggm_tree_large_common_impl_0.c"] = [==[
#include "../../v/19.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_common_impl.c"
]==],
            ["mcpp_generated/w/g18/ggm_tree_large_dfs_0.c"] = [==[
#include "../../v/19.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_dfs.c"
]==],
            ["mcpp_generated/w/g18/ggm_tree_large_incr_0.c"] = [==[
#include "../../v/19.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_incr.c"
]==],
            ["mcpp_generated/w/g18/ggm_tree_large_incr_batch_0.c"] = [==[
#include "../../v/19.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_incr_batch.c"
]==],
            ["mcpp_generated/w/g18/ggm_tree_small_0.c"] = [==[
#include "../../v/19.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_small.c"
]==],
            ["mcpp_generated/w/g18/ggm_tree_small_incr_0.c"] = [==[
#include "../../v/19.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_small_incr.c"
]==],
            ["mcpp_generated/w/g18/ggm_tree_small_incr_batch_0.c"] = [==[
#include "../../v/19.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_small_incr_batch.c"
]==],
            ["mcpp_generated/w/g18/keygen_0.c"] = [==[
#include "../../v/19.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/keygen.c"
]==],
            ["mcpp_generated/w/g18/piop_bitslice_0.c"] = [==[
#include "../../v/19.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/piop_bitslice.c"
]==],
            ["mcpp_generated/w/g18/piop_default_0.c"] = [==[
#include "../../v/19.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/piop_default.c"
]==],
            ["mcpp_generated/w/g18/piop_memopt_0.c"] = [==[
#include "../../v/19.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/piop_memopt.c"
]==],
            ["mcpp_generated/w/g18/prg_0.c"] = [==[
#include "../../v/19.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/prg.c"
]==],
            ["mcpp_generated/w/g18/rijndael_aes_ni_0.c"] = [==[
#include "../../v/19.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_aes_ni.c"
]==],
            ["mcpp_generated/w/g18/rijndael_arm_aes_0.c"] = [==[
#include "../../v/19.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_arm_aes.c"
]==],
            ["mcpp_generated/w/g18/rijndael_ct64_0.c"] = [==[
#include "../../v/19.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_ct64.c"
]==],
            ["mcpp_generated/w/g18/rijndael_external_0.c"] = [==[
#include "../../v/19.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_external.c"
]==],
            ["mcpp_generated/w/g18/rijndael_ref_0.c"] = [==[
#include "../../v/19.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_ref.c"
]==],
            ["mcpp_generated/w/g18/rijndael_table_0.c"] = [==[
#include "../../v/19.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_table.c"
]==],
            ["mcpp_generated/w/g18/rijndael_vaes_0.c"] = [==[
#include "../../v/19.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_vaes.c"
]==],
            ["mcpp_generated/w/g18/seed_expand_0.c"] = [==[
#include "../../v/19.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/seed_expand.c"
]==],
            ["mcpp_generated/w/g18/sign_0.c"] = [==[
#include "../../v/19.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/sign.c"
]==],
            ["mcpp_generated/w/g18/sign_memopt_0.c"] = [==[
#include "../../v/19.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/sign_memopt.c"
]==],
            ["mcpp_generated/w/g18/sign_pre_0.c"] = [==[
#include "../../v/19.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/sign_pre.c"
]==],
            ["mcpp_generated/w/g18/verify_stream_ct_0.c"] = [==[
#include "../../v/19.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/verify_stream_ct.c"
]==],
            ["mcpp_generated/w/g18/verify_stream_ot_0.c"] = [==[
#include "../../v/19.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/verify_stream_ot.c"
]==],
            ["mcpp_generated/w/g18/xof_0.c"] = [==[
#include "../../v/19.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/xof.c"
]==],
            ["mcpp_generated/w/g19/blc_ct_default_0.c"] = [==[
#include "../../v/20.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ct_default.c"
]==],
            ["mcpp_generated/w/g19/blc_ct_memopt_0.c"] = [==[
#include "../../v/20.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ct_memopt.c"
]==],
            ["mcpp_generated/w/g19/blc_ot_default_0.c"] = [==[
#include "../../v/20.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ot_default.c"
]==],
            ["mcpp_generated/w/g19/blc_ot_memopt_0.c"] = [==[
#include "../../v/20.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ot_memopt.c"
]==],
            ["mcpp_generated/w/g19/crypto_sign_0.c"] = [==[
#include "../../v/20.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/crypto_sign.c"
]==],
            ["mcpp_generated/w/g19/expand_mq_0.c"] = [==[
#include "../../v/20.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/expand_mq.c"
]==],
            ["mcpp_generated/w/g19/ggm_tree_large_bfs_0.c"] = [==[
#include "../../v/20.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_bfs.c"
]==],
            ["mcpp_generated/w/g19/ggm_tree_large_common_impl_0.c"] = [==[
#include "../../v/20.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_common_impl.c"
]==],
            ["mcpp_generated/w/g19/ggm_tree_large_dfs_0.c"] = [==[
#include "../../v/20.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_dfs.c"
]==],
            ["mcpp_generated/w/g19/ggm_tree_large_incr_0.c"] = [==[
#include "../../v/20.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_incr.c"
]==],
            ["mcpp_generated/w/g19/ggm_tree_large_incr_batch_0.c"] = [==[
#include "../../v/20.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_incr_batch.c"
]==],
            ["mcpp_generated/w/g19/ggm_tree_small_0.c"] = [==[
#include "../../v/20.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_small.c"
]==],
            ["mcpp_generated/w/g19/ggm_tree_small_incr_0.c"] = [==[
#include "../../v/20.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_small_incr.c"
]==],
            ["mcpp_generated/w/g19/ggm_tree_small_incr_batch_0.c"] = [==[
#include "../../v/20.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_small_incr_batch.c"
]==],
            ["mcpp_generated/w/g19/keygen_0.c"] = [==[
#include "../../v/20.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/keygen.c"
]==],
            ["mcpp_generated/w/g19/piop_bitslice_0.c"] = [==[
#include "../../v/20.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/piop_bitslice.c"
]==],
            ["mcpp_generated/w/g19/piop_default_0.c"] = [==[
#include "../../v/20.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/piop_default.c"
]==],
            ["mcpp_generated/w/g19/piop_memopt_0.c"] = [==[
#include "../../v/20.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/piop_memopt.c"
]==],
            ["mcpp_generated/w/g19/prg_0.c"] = [==[
#include "../../v/20.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/prg.c"
]==],
            ["mcpp_generated/w/g19/rijndael_aes_ni_0.c"] = [==[
#include "../../v/20.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_aes_ni.c"
]==],
            ["mcpp_generated/w/g19/rijndael_arm_aes_0.c"] = [==[
#include "../../v/20.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_arm_aes.c"
]==],
            ["mcpp_generated/w/g19/rijndael_ct64_0.c"] = [==[
#include "../../v/20.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_ct64.c"
]==],
            ["mcpp_generated/w/g19/rijndael_external_0.c"] = [==[
#include "../../v/20.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_external.c"
]==],
            ["mcpp_generated/w/g19/rijndael_ref_0.c"] = [==[
#include "../../v/20.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_ref.c"
]==],
            ["mcpp_generated/w/g19/rijndael_table_0.c"] = [==[
#include "../../v/20.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_table.c"
]==],
            ["mcpp_generated/w/g19/rijndael_vaes_0.c"] = [==[
#include "../../v/20.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_vaes.c"
]==],
            ["mcpp_generated/w/g19/seed_expand_0.c"] = [==[
#include "../../v/20.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/seed_expand.c"
]==],
            ["mcpp_generated/w/g19/sign_0.c"] = [==[
#include "../../v/20.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/sign.c"
]==],
            ["mcpp_generated/w/g19/sign_memopt_0.c"] = [==[
#include "../../v/20.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/sign_memopt.c"
]==],
            ["mcpp_generated/w/g19/sign_pre_0.c"] = [==[
#include "../../v/20.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/sign_pre.c"
]==],
            ["mcpp_generated/w/g19/verify_stream_ct_0.c"] = [==[
#include "../../v/20.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/verify_stream_ct.c"
]==],
            ["mcpp_generated/w/g19/verify_stream_ot_0.c"] = [==[
#include "../../v/20.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/verify_stream_ot.c"
]==],
            ["mcpp_generated/w/g19/xof_0.c"] = [==[
#include "../../v/20.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/xof.c"
]==],
            ["mcpp_generated/w/g2/decode_0.c"] = [==[
#include "../../v/1.h"
#include "../../../liboqs-0.17.0/src/kem/bike/additional_r4/decode.c"
]==],
            ["mcpp_generated/w/g2/decode_1.c"] = [==[
#include "../../v/2.h"
#include "../../../liboqs-0.17.0/src/kem/bike/additional_r4/decode.c"
]==],
            ["mcpp_generated/w/g2/decode_2.c"] = [==[
#include "../../v/3.h"
#include "../../../liboqs-0.17.0/src/kem/bike/additional_r4/decode.c"
]==],
            ["mcpp_generated/w/g2/decode_portable_0.c"] = [==[
#include "../../v/1.h"
#include "../../../liboqs-0.17.0/src/kem/bike/additional_r4/decode_portable.c"
]==],
            ["mcpp_generated/w/g2/decode_portable_1.c"] = [==[
#include "../../v/2.h"
#include "../../../liboqs-0.17.0/src/kem/bike/additional_r4/decode_portable.c"
]==],
            ["mcpp_generated/w/g2/decode_portable_2.c"] = [==[
#include "../../v/3.h"
#include "../../../liboqs-0.17.0/src/kem/bike/additional_r4/decode_portable.c"
]==],
            ["mcpp_generated/w/g2/error_0.c"] = [==[
#include "../../v/1.h"
#include "../../../liboqs-0.17.0/src/kem/bike/additional_r4/error.c"
]==],
            ["mcpp_generated/w/g2/error_1.c"] = [==[
#include "../../v/2.h"
#include "../../../liboqs-0.17.0/src/kem/bike/additional_r4/error.c"
]==],
            ["mcpp_generated/w/g2/error_2.c"] = [==[
#include "../../v/3.h"
#include "../../../liboqs-0.17.0/src/kem/bike/additional_r4/error.c"
]==],
            ["mcpp_generated/w/g2/gf2x_inv_0.c"] = [==[
#include "../../v/1.h"
#include "../../../liboqs-0.17.0/src/kem/bike/additional_r4/gf2x_inv.c"
]==],
            ["mcpp_generated/w/g2/gf2x_inv_1.c"] = [==[
#include "../../v/2.h"
#include "../../../liboqs-0.17.0/src/kem/bike/additional_r4/gf2x_inv.c"
]==],
            ["mcpp_generated/w/g2/gf2x_inv_2.c"] = [==[
#include "../../v/3.h"
#include "../../../liboqs-0.17.0/src/kem/bike/additional_r4/gf2x_inv.c"
]==],
            ["mcpp_generated/w/g2/gf2x_ksqr_portable_0.c"] = [==[
#include "../../v/1.h"
#include "../../../liboqs-0.17.0/src/kem/bike/additional_r4/gf2x_ksqr_portable.c"
]==],
            ["mcpp_generated/w/g2/gf2x_ksqr_portable_1.c"] = [==[
#include "../../v/2.h"
#include "../../../liboqs-0.17.0/src/kem/bike/additional_r4/gf2x_ksqr_portable.c"
]==],
            ["mcpp_generated/w/g2/gf2x_ksqr_portable_2.c"] = [==[
#include "../../v/3.h"
#include "../../../liboqs-0.17.0/src/kem/bike/additional_r4/gf2x_ksqr_portable.c"
]==],
            ["mcpp_generated/w/g2/gf2x_mul_0.c"] = [==[
#include "../../v/1.h"
#include "../../../liboqs-0.17.0/src/kem/bike/additional_r4/gf2x_mul.c"
]==],
            ["mcpp_generated/w/g2/gf2x_mul_1.c"] = [==[
#include "../../v/2.h"
#include "../../../liboqs-0.17.0/src/kem/bike/additional_r4/gf2x_mul.c"
]==],
            ["mcpp_generated/w/g2/gf2x_mul_2.c"] = [==[
#include "../../v/3.h"
#include "../../../liboqs-0.17.0/src/kem/bike/additional_r4/gf2x_mul.c"
]==],
            ["mcpp_generated/w/g2/gf2x_mul_base_portable_0.c"] = [==[
#include "../../v/1.h"
#include "../../../liboqs-0.17.0/src/kem/bike/additional_r4/gf2x_mul_base_portable.c"
]==],
            ["mcpp_generated/w/g2/gf2x_mul_base_portable_1.c"] = [==[
#include "../../v/2.h"
#include "../../../liboqs-0.17.0/src/kem/bike/additional_r4/gf2x_mul_base_portable.c"
]==],
            ["mcpp_generated/w/g2/gf2x_mul_base_portable_2.c"] = [==[
#include "../../v/3.h"
#include "../../../liboqs-0.17.0/src/kem/bike/additional_r4/gf2x_mul_base_portable.c"
]==],
            ["mcpp_generated/w/g2/gf2x_mul_portable_0.c"] = [==[
#include "../../v/1.h"
#include "../../../liboqs-0.17.0/src/kem/bike/additional_r4/gf2x_mul_portable.c"
]==],
            ["mcpp_generated/w/g2/gf2x_mul_portable_1.c"] = [==[
#include "../../v/2.h"
#include "../../../liboqs-0.17.0/src/kem/bike/additional_r4/gf2x_mul_portable.c"
]==],
            ["mcpp_generated/w/g2/gf2x_mul_portable_2.c"] = [==[
#include "../../v/3.h"
#include "../../../liboqs-0.17.0/src/kem/bike/additional_r4/gf2x_mul_portable.c"
]==],
            ["mcpp_generated/w/g2/kem_0.c"] = [==[
#include "../../v/1.h"
#include "../../../liboqs-0.17.0/src/kem/bike/additional_r4/kem.c"
]==],
            ["mcpp_generated/w/g2/kem_1.c"] = [==[
#include "../../v/2.h"
#include "../../../liboqs-0.17.0/src/kem/bike/additional_r4/kem.c"
]==],
            ["mcpp_generated/w/g2/kem_2.c"] = [==[
#include "../../v/3.h"
#include "../../../liboqs-0.17.0/src/kem/bike/additional_r4/kem.c"
]==],
            ["mcpp_generated/w/g2/sampling_0.c"] = [==[
#include "../../v/1.h"
#include "../../../liboqs-0.17.0/src/kem/bike/additional_r4/sampling.c"
]==],
            ["mcpp_generated/w/g2/sampling_1.c"] = [==[
#include "../../v/2.h"
#include "../../../liboqs-0.17.0/src/kem/bike/additional_r4/sampling.c"
]==],
            ["mcpp_generated/w/g2/sampling_2.c"] = [==[
#include "../../v/3.h"
#include "../../../liboqs-0.17.0/src/kem/bike/additional_r4/sampling.c"
]==],
            ["mcpp_generated/w/g2/sampling_portable_0.c"] = [==[
#include "../../v/1.h"
#include "../../../liboqs-0.17.0/src/kem/bike/additional_r4/sampling_portable.c"
]==],
            ["mcpp_generated/w/g2/sampling_portable_1.c"] = [==[
#include "../../v/2.h"
#include "../../../liboqs-0.17.0/src/kem/bike/additional_r4/sampling_portable.c"
]==],
            ["mcpp_generated/w/g2/sampling_portable_2.c"] = [==[
#include "../../v/3.h"
#include "../../../liboqs-0.17.0/src/kem/bike/additional_r4/sampling_portable.c"
]==],
            ["mcpp_generated/w/g2/shake_prf_0.c"] = [==[
#include "../../v/1.h"
#include "../../../liboqs-0.17.0/src/kem/bike/additional_r4/shake_prf.c"
]==],
            ["mcpp_generated/w/g2/shake_prf_1.c"] = [==[
#include "../../v/2.h"
#include "../../../liboqs-0.17.0/src/kem/bike/additional_r4/shake_prf.c"
]==],
            ["mcpp_generated/w/g2/shake_prf_2.c"] = [==[
#include "../../v/3.h"
#include "../../../liboqs-0.17.0/src/kem/bike/additional_r4/shake_prf.c"
]==],
            ["mcpp_generated/w/g2/utilities_0.c"] = [==[
#include "../../v/1.h"
#include "../../../liboqs-0.17.0/src/kem/bike/additional_r4/utilities.c"
]==],
            ["mcpp_generated/w/g2/utilities_1.c"] = [==[
#include "../../v/2.h"
#include "../../../liboqs-0.17.0/src/kem/bike/additional_r4/utilities.c"
]==],
            ["mcpp_generated/w/g2/utilities_2.c"] = [==[
#include "../../v/3.h"
#include "../../../liboqs-0.17.0/src/kem/bike/additional_r4/utilities.c"
]==],
            ["mcpp_generated/w/g20/blc_ct_default_0.c"] = [==[
#include "../../v/21.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ct_default.c"
]==],
            ["mcpp_generated/w/g20/blc_ct_memopt_0.c"] = [==[
#include "../../v/21.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ct_memopt.c"
]==],
            ["mcpp_generated/w/g20/blc_ot_default_0.c"] = [==[
#include "../../v/21.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ot_default.c"
]==],
            ["mcpp_generated/w/g20/blc_ot_memopt_0.c"] = [==[
#include "../../v/21.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ot_memopt.c"
]==],
            ["mcpp_generated/w/g20/crypto_sign_0.c"] = [==[
#include "../../v/21.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/crypto_sign.c"
]==],
            ["mcpp_generated/w/g20/expand_mq_0.c"] = [==[
#include "../../v/21.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/expand_mq.c"
]==],
            ["mcpp_generated/w/g20/ggm_tree_large_bfs_0.c"] = [==[
#include "../../v/21.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_bfs.c"
]==],
            ["mcpp_generated/w/g20/ggm_tree_large_common_impl_0.c"] = [==[
#include "../../v/21.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_common_impl.c"
]==],
            ["mcpp_generated/w/g20/ggm_tree_large_dfs_0.c"] = [==[
#include "../../v/21.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_dfs.c"
]==],
            ["mcpp_generated/w/g20/ggm_tree_large_incr_0.c"] = [==[
#include "../../v/21.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_incr.c"
]==],
            ["mcpp_generated/w/g20/ggm_tree_large_incr_batch_0.c"] = [==[
#include "../../v/21.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_incr_batch.c"
]==],
            ["mcpp_generated/w/g20/ggm_tree_small_0.c"] = [==[
#include "../../v/21.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_small.c"
]==],
            ["mcpp_generated/w/g20/ggm_tree_small_incr_0.c"] = [==[
#include "../../v/21.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_small_incr.c"
]==],
            ["mcpp_generated/w/g20/ggm_tree_small_incr_batch_0.c"] = [==[
#include "../../v/21.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_small_incr_batch.c"
]==],
            ["mcpp_generated/w/g20/keygen_0.c"] = [==[
#include "../../v/21.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/keygen.c"
]==],
            ["mcpp_generated/w/g20/piop_bitslice_0.c"] = [==[
#include "../../v/21.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/piop_bitslice.c"
]==],
            ["mcpp_generated/w/g20/piop_default_0.c"] = [==[
#include "../../v/21.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/piop_default.c"
]==],
            ["mcpp_generated/w/g20/piop_memopt_0.c"] = [==[
#include "../../v/21.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/piop_memopt.c"
]==],
            ["mcpp_generated/w/g20/prg_0.c"] = [==[
#include "../../v/21.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/prg.c"
]==],
            ["mcpp_generated/w/g20/rijndael_aes_ni_0.c"] = [==[
#include "../../v/21.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_aes_ni.c"
]==],
            ["mcpp_generated/w/g20/rijndael_arm_aes_0.c"] = [==[
#include "../../v/21.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_arm_aes.c"
]==],
            ["mcpp_generated/w/g20/rijndael_ct64_0.c"] = [==[
#include "../../v/21.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_ct64.c"
]==],
            ["mcpp_generated/w/g20/rijndael_external_0.c"] = [==[
#include "../../v/21.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_external.c"
]==],
            ["mcpp_generated/w/g20/rijndael_ref_0.c"] = [==[
#include "../../v/21.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_ref.c"
]==],
            ["mcpp_generated/w/g20/rijndael_table_0.c"] = [==[
#include "../../v/21.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_table.c"
]==],
            ["mcpp_generated/w/g20/rijndael_vaes_0.c"] = [==[
#include "../../v/21.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_vaes.c"
]==],
            ["mcpp_generated/w/g20/seed_expand_0.c"] = [==[
#include "../../v/21.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/seed_expand.c"
]==],
            ["mcpp_generated/w/g20/sign_0.c"] = [==[
#include "../../v/21.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/sign.c"
]==],
            ["mcpp_generated/w/g20/sign_memopt_0.c"] = [==[
#include "../../v/21.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/sign_memopt.c"
]==],
            ["mcpp_generated/w/g20/sign_pre_0.c"] = [==[
#include "../../v/21.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/sign_pre.c"
]==],
            ["mcpp_generated/w/g20/verify_stream_ct_0.c"] = [==[
#include "../../v/21.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/verify_stream_ct.c"
]==],
            ["mcpp_generated/w/g20/verify_stream_ot_0.c"] = [==[
#include "../../v/21.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/verify_stream_ot.c"
]==],
            ["mcpp_generated/w/g20/xof_0.c"] = [==[
#include "../../v/21.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/xof.c"
]==],
            ["mcpp_generated/w/g21/blc_ct_default_0.c"] = [==[
#include "../../v/22.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ct_default.c"
]==],
            ["mcpp_generated/w/g21/blc_ct_memopt_0.c"] = [==[
#include "../../v/22.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ct_memopt.c"
]==],
            ["mcpp_generated/w/g21/blc_ot_default_0.c"] = [==[
#include "../../v/22.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ot_default.c"
]==],
            ["mcpp_generated/w/g21/blc_ot_memopt_0.c"] = [==[
#include "../../v/22.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ot_memopt.c"
]==],
            ["mcpp_generated/w/g21/crypto_sign_0.c"] = [==[
#include "../../v/22.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/crypto_sign.c"
]==],
            ["mcpp_generated/w/g21/expand_mq_0.c"] = [==[
#include "../../v/22.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/expand_mq.c"
]==],
            ["mcpp_generated/w/g21/ggm_tree_large_bfs_0.c"] = [==[
#include "../../v/22.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_bfs.c"
]==],
            ["mcpp_generated/w/g21/ggm_tree_large_common_impl_0.c"] = [==[
#include "../../v/22.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_common_impl.c"
]==],
            ["mcpp_generated/w/g21/ggm_tree_large_dfs_0.c"] = [==[
#include "../../v/22.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_dfs.c"
]==],
            ["mcpp_generated/w/g21/ggm_tree_large_incr_0.c"] = [==[
#include "../../v/22.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_incr.c"
]==],
            ["mcpp_generated/w/g21/ggm_tree_large_incr_batch_0.c"] = [==[
#include "../../v/22.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_incr_batch.c"
]==],
            ["mcpp_generated/w/g21/ggm_tree_small_0.c"] = [==[
#include "../../v/22.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_small.c"
]==],
            ["mcpp_generated/w/g21/ggm_tree_small_incr_0.c"] = [==[
#include "../../v/22.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_small_incr.c"
]==],
            ["mcpp_generated/w/g21/ggm_tree_small_incr_batch_0.c"] = [==[
#include "../../v/22.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_small_incr_batch.c"
]==],
            ["mcpp_generated/w/g21/keygen_0.c"] = [==[
#include "../../v/22.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/keygen.c"
]==],
            ["mcpp_generated/w/g21/piop_bitslice_0.c"] = [==[
#include "../../v/22.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/piop_bitslice.c"
]==],
            ["mcpp_generated/w/g21/piop_default_0.c"] = [==[
#include "../../v/22.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/piop_default.c"
]==],
            ["mcpp_generated/w/g21/piop_memopt_0.c"] = [==[
#include "../../v/22.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/piop_memopt.c"
]==],
            ["mcpp_generated/w/g21/prg_0.c"] = [==[
#include "../../v/22.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/prg.c"
]==],
            ["mcpp_generated/w/g21/rijndael_aes_ni_0.c"] = [==[
#include "../../v/22.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_aes_ni.c"
]==],
            ["mcpp_generated/w/g21/rijndael_arm_aes_0.c"] = [==[
#include "../../v/22.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_arm_aes.c"
]==],
            ["mcpp_generated/w/g21/rijndael_ct64_0.c"] = [==[
#include "../../v/22.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_ct64.c"
]==],
            ["mcpp_generated/w/g21/rijndael_external_0.c"] = [==[
#include "../../v/22.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_external.c"
]==],
            ["mcpp_generated/w/g21/rijndael_ref_0.c"] = [==[
#include "../../v/22.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_ref.c"
]==],
            ["mcpp_generated/w/g21/rijndael_table_0.c"] = [==[
#include "../../v/22.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_table.c"
]==],
            ["mcpp_generated/w/g21/rijndael_vaes_0.c"] = [==[
#include "../../v/22.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_vaes.c"
]==],
            ["mcpp_generated/w/g21/seed_expand_0.c"] = [==[
#include "../../v/22.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/seed_expand.c"
]==],
            ["mcpp_generated/w/g21/sign_0.c"] = [==[
#include "../../v/22.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/sign.c"
]==],
            ["mcpp_generated/w/g21/sign_memopt_0.c"] = [==[
#include "../../v/22.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/sign_memopt.c"
]==],
            ["mcpp_generated/w/g21/sign_pre_0.c"] = [==[
#include "../../v/22.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/sign_pre.c"
]==],
            ["mcpp_generated/w/g21/verify_stream_ct_0.c"] = [==[
#include "../../v/22.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/verify_stream_ct.c"
]==],
            ["mcpp_generated/w/g21/verify_stream_ot_0.c"] = [==[
#include "../../v/22.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/verify_stream_ot.c"
]==],
            ["mcpp_generated/w/g21/xof_0.c"] = [==[
#include "../../v/22.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/xof.c"
]==],
            ["mcpp_generated/w/g22/blc_ct_default_0.c"] = [==[
#include "../../v/23.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ct_default.c"
]==],
            ["mcpp_generated/w/g22/blc_ct_memopt_0.c"] = [==[
#include "../../v/23.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ct_memopt.c"
]==],
            ["mcpp_generated/w/g22/blc_ot_default_0.c"] = [==[
#include "../../v/23.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ot_default.c"
]==],
            ["mcpp_generated/w/g22/blc_ot_memopt_0.c"] = [==[
#include "../../v/23.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ot_memopt.c"
]==],
            ["mcpp_generated/w/g22/crypto_sign_0.c"] = [==[
#include "../../v/23.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/crypto_sign.c"
]==],
            ["mcpp_generated/w/g22/expand_mq_0.c"] = [==[
#include "../../v/23.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/expand_mq.c"
]==],
            ["mcpp_generated/w/g22/ggm_tree_large_bfs_0.c"] = [==[
#include "../../v/23.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_bfs.c"
]==],
            ["mcpp_generated/w/g22/ggm_tree_large_common_impl_0.c"] = [==[
#include "../../v/23.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_common_impl.c"
]==],
            ["mcpp_generated/w/g22/ggm_tree_large_dfs_0.c"] = [==[
#include "../../v/23.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_dfs.c"
]==],
            ["mcpp_generated/w/g22/ggm_tree_large_incr_0.c"] = [==[
#include "../../v/23.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_incr.c"
]==],
            ["mcpp_generated/w/g22/ggm_tree_large_incr_batch_0.c"] = [==[
#include "../../v/23.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_incr_batch.c"
]==],
            ["mcpp_generated/w/g22/ggm_tree_small_0.c"] = [==[
#include "../../v/23.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_small.c"
]==],
            ["mcpp_generated/w/g22/ggm_tree_small_incr_0.c"] = [==[
#include "../../v/23.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_small_incr.c"
]==],
            ["mcpp_generated/w/g22/ggm_tree_small_incr_batch_0.c"] = [==[
#include "../../v/23.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_small_incr_batch.c"
]==],
            ["mcpp_generated/w/g22/keygen_0.c"] = [==[
#include "../../v/23.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/keygen.c"
]==],
            ["mcpp_generated/w/g22/piop_bitslice_0.c"] = [==[
#include "../../v/23.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/piop_bitslice.c"
]==],
            ["mcpp_generated/w/g22/piop_default_0.c"] = [==[
#include "../../v/23.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/piop_default.c"
]==],
            ["mcpp_generated/w/g22/piop_memopt_0.c"] = [==[
#include "../../v/23.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/piop_memopt.c"
]==],
            ["mcpp_generated/w/g22/prg_0.c"] = [==[
#include "../../v/23.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/prg.c"
]==],
            ["mcpp_generated/w/g22/rijndael_aes_ni_0.c"] = [==[
#include "../../v/23.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_aes_ni.c"
]==],
            ["mcpp_generated/w/g22/rijndael_arm_aes_0.c"] = [==[
#include "../../v/23.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_arm_aes.c"
]==],
            ["mcpp_generated/w/g22/rijndael_ct64_0.c"] = [==[
#include "../../v/23.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_ct64.c"
]==],
            ["mcpp_generated/w/g22/rijndael_external_0.c"] = [==[
#include "../../v/23.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_external.c"
]==],
            ["mcpp_generated/w/g22/rijndael_ref_0.c"] = [==[
#include "../../v/23.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_ref.c"
]==],
            ["mcpp_generated/w/g22/rijndael_table_0.c"] = [==[
#include "../../v/23.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_table.c"
]==],
            ["mcpp_generated/w/g22/rijndael_vaes_0.c"] = [==[
#include "../../v/23.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_vaes.c"
]==],
            ["mcpp_generated/w/g22/seed_expand_0.c"] = [==[
#include "../../v/23.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/seed_expand.c"
]==],
            ["mcpp_generated/w/g22/sign_0.c"] = [==[
#include "../../v/23.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/sign.c"
]==],
            ["mcpp_generated/w/g22/sign_memopt_0.c"] = [==[
#include "../../v/23.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/sign_memopt.c"
]==],
            ["mcpp_generated/w/g22/sign_pre_0.c"] = [==[
#include "../../v/23.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/sign_pre.c"
]==],
            ["mcpp_generated/w/g22/verify_stream_ct_0.c"] = [==[
#include "../../v/23.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/verify_stream_ct.c"
]==],
            ["mcpp_generated/w/g22/verify_stream_ot_0.c"] = [==[
#include "../../v/23.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/verify_stream_ot.c"
]==],
            ["mcpp_generated/w/g22/xof_0.c"] = [==[
#include "../../v/23.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/xof.c"
]==],
            ["mcpp_generated/w/g23/blc_ct_default_0.c"] = [==[
#include "../../v/24.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ct_default.c"
]==],
            ["mcpp_generated/w/g23/blc_ct_memopt_0.c"] = [==[
#include "../../v/24.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ct_memopt.c"
]==],
            ["mcpp_generated/w/g23/blc_ot_default_0.c"] = [==[
#include "../../v/24.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ot_default.c"
]==],
            ["mcpp_generated/w/g23/blc_ot_memopt_0.c"] = [==[
#include "../../v/24.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ot_memopt.c"
]==],
            ["mcpp_generated/w/g23/crypto_sign_0.c"] = [==[
#include "../../v/24.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/crypto_sign.c"
]==],
            ["mcpp_generated/w/g23/expand_mq_0.c"] = [==[
#include "../../v/24.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/expand_mq.c"
]==],
            ["mcpp_generated/w/g23/ggm_tree_large_bfs_0.c"] = [==[
#include "../../v/24.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_bfs.c"
]==],
            ["mcpp_generated/w/g23/ggm_tree_large_common_impl_0.c"] = [==[
#include "../../v/24.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_common_impl.c"
]==],
            ["mcpp_generated/w/g23/ggm_tree_large_dfs_0.c"] = [==[
#include "../../v/24.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_dfs.c"
]==],
            ["mcpp_generated/w/g23/ggm_tree_large_incr_0.c"] = [==[
#include "../../v/24.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_incr.c"
]==],
            ["mcpp_generated/w/g23/ggm_tree_large_incr_batch_0.c"] = [==[
#include "../../v/24.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_incr_batch.c"
]==],
            ["mcpp_generated/w/g23/ggm_tree_small_0.c"] = [==[
#include "../../v/24.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_small.c"
]==],
            ["mcpp_generated/w/g23/ggm_tree_small_incr_0.c"] = [==[
#include "../../v/24.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_small_incr.c"
]==],
            ["mcpp_generated/w/g23/ggm_tree_small_incr_batch_0.c"] = [==[
#include "../../v/24.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_small_incr_batch.c"
]==],
            ["mcpp_generated/w/g23/keygen_0.c"] = [==[
#include "../../v/24.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/keygen.c"
]==],
            ["mcpp_generated/w/g23/piop_bitslice_0.c"] = [==[
#include "../../v/24.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/piop_bitslice.c"
]==],
            ["mcpp_generated/w/g23/piop_default_0.c"] = [==[
#include "../../v/24.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/piop_default.c"
]==],
            ["mcpp_generated/w/g23/piop_memopt_0.c"] = [==[
#include "../../v/24.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/piop_memopt.c"
]==],
            ["mcpp_generated/w/g23/prg_0.c"] = [==[
#include "../../v/24.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/prg.c"
]==],
            ["mcpp_generated/w/g23/rijndael_aes_ni_0.c"] = [==[
#include "../../v/24.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_aes_ni.c"
]==],
            ["mcpp_generated/w/g23/rijndael_arm_aes_0.c"] = [==[
#include "../../v/24.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_arm_aes.c"
]==],
            ["mcpp_generated/w/g23/rijndael_ct64_0.c"] = [==[
#include "../../v/24.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_ct64.c"
]==],
            ["mcpp_generated/w/g23/rijndael_external_0.c"] = [==[
#include "../../v/24.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_external.c"
]==],
            ["mcpp_generated/w/g23/rijndael_ref_0.c"] = [==[
#include "../../v/24.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_ref.c"
]==],
            ["mcpp_generated/w/g23/rijndael_table_0.c"] = [==[
#include "../../v/24.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_table.c"
]==],
            ["mcpp_generated/w/g23/rijndael_vaes_0.c"] = [==[
#include "../../v/24.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_vaes.c"
]==],
            ["mcpp_generated/w/g23/seed_expand_0.c"] = [==[
#include "../../v/24.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/seed_expand.c"
]==],
            ["mcpp_generated/w/g23/sign_0.c"] = [==[
#include "../../v/24.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/sign.c"
]==],
            ["mcpp_generated/w/g23/sign_memopt_0.c"] = [==[
#include "../../v/24.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/sign_memopt.c"
]==],
            ["mcpp_generated/w/g23/sign_pre_0.c"] = [==[
#include "../../v/24.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/sign_pre.c"
]==],
            ["mcpp_generated/w/g23/verify_stream_ct_0.c"] = [==[
#include "../../v/24.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/verify_stream_ct.c"
]==],
            ["mcpp_generated/w/g23/verify_stream_ot_0.c"] = [==[
#include "../../v/24.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/verify_stream_ot.c"
]==],
            ["mcpp_generated/w/g23/xof_0.c"] = [==[
#include "../../v/24.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/xof.c"
]==],
            ["mcpp_generated/w/g24/blc_ct_default_0.c"] = [==[
#include "../../v/25.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ct_default.c"
]==],
            ["mcpp_generated/w/g24/blc_ct_memopt_0.c"] = [==[
#include "../../v/25.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ct_memopt.c"
]==],
            ["mcpp_generated/w/g24/blc_ot_default_0.c"] = [==[
#include "../../v/25.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ot_default.c"
]==],
            ["mcpp_generated/w/g24/blc_ot_memopt_0.c"] = [==[
#include "../../v/25.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ot_memopt.c"
]==],
            ["mcpp_generated/w/g24/crypto_sign_0.c"] = [==[
#include "../../v/25.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/crypto_sign.c"
]==],
            ["mcpp_generated/w/g24/expand_mq_0.c"] = [==[
#include "../../v/25.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/expand_mq.c"
]==],
            ["mcpp_generated/w/g24/ggm_tree_large_bfs_0.c"] = [==[
#include "../../v/25.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_bfs.c"
]==],
            ["mcpp_generated/w/g24/ggm_tree_large_common_impl_0.c"] = [==[
#include "../../v/25.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_common_impl.c"
]==],
            ["mcpp_generated/w/g24/ggm_tree_large_dfs_0.c"] = [==[
#include "../../v/25.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_dfs.c"
]==],
            ["mcpp_generated/w/g24/ggm_tree_large_incr_0.c"] = [==[
#include "../../v/25.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_incr.c"
]==],
            ["mcpp_generated/w/g24/ggm_tree_large_incr_batch_0.c"] = [==[
#include "../../v/25.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_incr_batch.c"
]==],
            ["mcpp_generated/w/g24/ggm_tree_small_0.c"] = [==[
#include "../../v/25.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_small.c"
]==],
            ["mcpp_generated/w/g24/ggm_tree_small_incr_0.c"] = [==[
#include "../../v/25.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_small_incr.c"
]==],
            ["mcpp_generated/w/g24/ggm_tree_small_incr_batch_0.c"] = [==[
#include "../../v/25.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_small_incr_batch.c"
]==],
            ["mcpp_generated/w/g24/keygen_0.c"] = [==[
#include "../../v/25.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/keygen.c"
]==],
            ["mcpp_generated/w/g24/piop_bitslice_0.c"] = [==[
#include "../../v/25.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/piop_bitslice.c"
]==],
            ["mcpp_generated/w/g24/piop_default_0.c"] = [==[
#include "../../v/25.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/piop_default.c"
]==],
            ["mcpp_generated/w/g24/piop_memopt_0.c"] = [==[
#include "../../v/25.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/piop_memopt.c"
]==],
            ["mcpp_generated/w/g24/prg_0.c"] = [==[
#include "../../v/25.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/prg.c"
]==],
            ["mcpp_generated/w/g24/rijndael_aes_ni_0.c"] = [==[
#include "../../v/25.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_aes_ni.c"
]==],
            ["mcpp_generated/w/g24/rijndael_arm_aes_0.c"] = [==[
#include "../../v/25.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_arm_aes.c"
]==],
            ["mcpp_generated/w/g24/rijndael_ct64_0.c"] = [==[
#include "../../v/25.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_ct64.c"
]==],
            ["mcpp_generated/w/g24/rijndael_external_0.c"] = [==[
#include "../../v/25.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_external.c"
]==],
            ["mcpp_generated/w/g24/rijndael_ref_0.c"] = [==[
#include "../../v/25.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_ref.c"
]==],
            ["mcpp_generated/w/g24/rijndael_table_0.c"] = [==[
#include "../../v/25.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_table.c"
]==],
            ["mcpp_generated/w/g24/rijndael_vaes_0.c"] = [==[
#include "../../v/25.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_vaes.c"
]==],
            ["mcpp_generated/w/g24/seed_expand_0.c"] = [==[
#include "../../v/25.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/seed_expand.c"
]==],
            ["mcpp_generated/w/g24/sign_0.c"] = [==[
#include "../../v/25.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/sign.c"
]==],
            ["mcpp_generated/w/g24/sign_memopt_0.c"] = [==[
#include "../../v/25.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/sign_memopt.c"
]==],
            ["mcpp_generated/w/g24/sign_pre_0.c"] = [==[
#include "../../v/25.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/sign_pre.c"
]==],
            ["mcpp_generated/w/g24/verify_stream_ct_0.c"] = [==[
#include "../../v/25.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/verify_stream_ct.c"
]==],
            ["mcpp_generated/w/g24/verify_stream_ot_0.c"] = [==[
#include "../../v/25.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/verify_stream_ot.c"
]==],
            ["mcpp_generated/w/g24/xof_0.c"] = [==[
#include "../../v/25.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/xof.c"
]==],
            ["mcpp_generated/w/g25/blc_ct_default_0.c"] = [==[
#include "../../v/26.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ct_default.c"
]==],
            ["mcpp_generated/w/g25/blc_ct_memopt_0.c"] = [==[
#include "../../v/26.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ct_memopt.c"
]==],
            ["mcpp_generated/w/g25/blc_ot_default_0.c"] = [==[
#include "../../v/26.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ot_default.c"
]==],
            ["mcpp_generated/w/g25/blc_ot_memopt_0.c"] = [==[
#include "../../v/26.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ot_memopt.c"
]==],
            ["mcpp_generated/w/g25/crypto_sign_0.c"] = [==[
#include "../../v/26.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/crypto_sign.c"
]==],
            ["mcpp_generated/w/g25/expand_mq_0.c"] = [==[
#include "../../v/26.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/expand_mq.c"
]==],
            ["mcpp_generated/w/g25/ggm_tree_large_bfs_0.c"] = [==[
#include "../../v/26.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_bfs.c"
]==],
            ["mcpp_generated/w/g25/ggm_tree_large_common_impl_0.c"] = [==[
#include "../../v/26.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_common_impl.c"
]==],
            ["mcpp_generated/w/g25/ggm_tree_large_dfs_0.c"] = [==[
#include "../../v/26.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_dfs.c"
]==],
            ["mcpp_generated/w/g25/ggm_tree_large_incr_0.c"] = [==[
#include "../../v/26.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_incr.c"
]==],
            ["mcpp_generated/w/g25/ggm_tree_large_incr_batch_0.c"] = [==[
#include "../../v/26.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_incr_batch.c"
]==],
            ["mcpp_generated/w/g25/ggm_tree_small_0.c"] = [==[
#include "../../v/26.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_small.c"
]==],
            ["mcpp_generated/w/g25/ggm_tree_small_incr_0.c"] = [==[
#include "../../v/26.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_small_incr.c"
]==],
            ["mcpp_generated/w/g25/ggm_tree_small_incr_batch_0.c"] = [==[
#include "../../v/26.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_small_incr_batch.c"
]==],
            ["mcpp_generated/w/g25/keygen_0.c"] = [==[
#include "../../v/26.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/keygen.c"
]==],
            ["mcpp_generated/w/g25/piop_bitslice_0.c"] = [==[
#include "../../v/26.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/piop_bitslice.c"
]==],
            ["mcpp_generated/w/g25/piop_default_0.c"] = [==[
#include "../../v/26.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/piop_default.c"
]==],
            ["mcpp_generated/w/g25/piop_memopt_0.c"] = [==[
#include "../../v/26.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/piop_memopt.c"
]==],
            ["mcpp_generated/w/g25/prg_0.c"] = [==[
#include "../../v/26.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/prg.c"
]==],
            ["mcpp_generated/w/g25/rijndael_aes_ni_0.c"] = [==[
#include "../../v/26.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_aes_ni.c"
]==],
            ["mcpp_generated/w/g25/rijndael_arm_aes_0.c"] = [==[
#include "../../v/26.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_arm_aes.c"
]==],
            ["mcpp_generated/w/g25/rijndael_ct64_0.c"] = [==[
#include "../../v/26.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_ct64.c"
]==],
            ["mcpp_generated/w/g25/rijndael_external_0.c"] = [==[
#include "../../v/26.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_external.c"
]==],
            ["mcpp_generated/w/g25/rijndael_ref_0.c"] = [==[
#include "../../v/26.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_ref.c"
]==],
            ["mcpp_generated/w/g25/rijndael_table_0.c"] = [==[
#include "../../v/26.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_table.c"
]==],
            ["mcpp_generated/w/g25/rijndael_vaes_0.c"] = [==[
#include "../../v/26.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_vaes.c"
]==],
            ["mcpp_generated/w/g25/seed_expand_0.c"] = [==[
#include "../../v/26.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/seed_expand.c"
]==],
            ["mcpp_generated/w/g25/sign_0.c"] = [==[
#include "../../v/26.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/sign.c"
]==],
            ["mcpp_generated/w/g25/sign_memopt_0.c"] = [==[
#include "../../v/26.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/sign_memopt.c"
]==],
            ["mcpp_generated/w/g25/sign_pre_0.c"] = [==[
#include "../../v/26.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/sign_pre.c"
]==],
            ["mcpp_generated/w/g25/verify_stream_ct_0.c"] = [==[
#include "../../v/26.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/verify_stream_ct.c"
]==],
            ["mcpp_generated/w/g25/verify_stream_ot_0.c"] = [==[
#include "../../v/26.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/verify_stream_ot.c"
]==],
            ["mcpp_generated/w/g25/xof_0.c"] = [==[
#include "../../v/26.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/xof.c"
]==],
            ["mcpp_generated/w/g26/blc_ct_default_0.c"] = [==[
#include "../../v/27.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ct_default.c"
]==],
            ["mcpp_generated/w/g26/blc_ct_memopt_0.c"] = [==[
#include "../../v/27.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ct_memopt.c"
]==],
            ["mcpp_generated/w/g26/blc_ot_default_0.c"] = [==[
#include "../../v/27.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ot_default.c"
]==],
            ["mcpp_generated/w/g26/blc_ot_memopt_0.c"] = [==[
#include "../../v/27.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ot_memopt.c"
]==],
            ["mcpp_generated/w/g26/crypto_sign_0.c"] = [==[
#include "../../v/27.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/crypto_sign.c"
]==],
            ["mcpp_generated/w/g26/expand_mq_0.c"] = [==[
#include "../../v/27.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/expand_mq.c"
]==],
            ["mcpp_generated/w/g26/ggm_tree_large_bfs_0.c"] = [==[
#include "../../v/27.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_bfs.c"
]==],
            ["mcpp_generated/w/g26/ggm_tree_large_common_impl_0.c"] = [==[
#include "../../v/27.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_common_impl.c"
]==],
            ["mcpp_generated/w/g26/ggm_tree_large_dfs_0.c"] = [==[
#include "../../v/27.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_dfs.c"
]==],
            ["mcpp_generated/w/g26/ggm_tree_large_incr_0.c"] = [==[
#include "../../v/27.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_incr.c"
]==],
            ["mcpp_generated/w/g26/ggm_tree_large_incr_batch_0.c"] = [==[
#include "../../v/27.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_incr_batch.c"
]==],
            ["mcpp_generated/w/g26/ggm_tree_small_0.c"] = [==[
#include "../../v/27.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_small.c"
]==],
            ["mcpp_generated/w/g26/ggm_tree_small_incr_0.c"] = [==[
#include "../../v/27.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_small_incr.c"
]==],
            ["mcpp_generated/w/g26/ggm_tree_small_incr_batch_0.c"] = [==[
#include "../../v/27.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_small_incr_batch.c"
]==],
            ["mcpp_generated/w/g26/keygen_0.c"] = [==[
#include "../../v/27.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/keygen.c"
]==],
            ["mcpp_generated/w/g26/piop_bitslice_0.c"] = [==[
#include "../../v/27.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/piop_bitslice.c"
]==],
            ["mcpp_generated/w/g26/piop_default_0.c"] = [==[
#include "../../v/27.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/piop_default.c"
]==],
            ["mcpp_generated/w/g26/piop_memopt_0.c"] = [==[
#include "../../v/27.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/piop_memopt.c"
]==],
            ["mcpp_generated/w/g26/prg_0.c"] = [==[
#include "../../v/27.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/prg.c"
]==],
            ["mcpp_generated/w/g26/rijndael_aes_ni_0.c"] = [==[
#include "../../v/27.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_aes_ni.c"
]==],
            ["mcpp_generated/w/g26/rijndael_arm_aes_0.c"] = [==[
#include "../../v/27.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_arm_aes.c"
]==],
            ["mcpp_generated/w/g26/rijndael_ct64_0.c"] = [==[
#include "../../v/27.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_ct64.c"
]==],
            ["mcpp_generated/w/g26/rijndael_external_0.c"] = [==[
#include "../../v/27.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_external.c"
]==],
            ["mcpp_generated/w/g26/rijndael_ref_0.c"] = [==[
#include "../../v/27.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_ref.c"
]==],
            ["mcpp_generated/w/g26/rijndael_table_0.c"] = [==[
#include "../../v/27.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_table.c"
]==],
            ["mcpp_generated/w/g26/rijndael_vaes_0.c"] = [==[
#include "../../v/27.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_vaes.c"
]==],
            ["mcpp_generated/w/g26/seed_expand_0.c"] = [==[
#include "../../v/27.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/seed_expand.c"
]==],
            ["mcpp_generated/w/g26/sign_0.c"] = [==[
#include "../../v/27.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/sign.c"
]==],
            ["mcpp_generated/w/g26/sign_memopt_0.c"] = [==[
#include "../../v/27.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/sign_memopt.c"
]==],
            ["mcpp_generated/w/g26/sign_pre_0.c"] = [==[
#include "../../v/27.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/sign_pre.c"
]==],
            ["mcpp_generated/w/g26/verify_stream_ct_0.c"] = [==[
#include "../../v/27.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/verify_stream_ct.c"
]==],
            ["mcpp_generated/w/g26/verify_stream_ot_0.c"] = [==[
#include "../../v/27.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/verify_stream_ot.c"
]==],
            ["mcpp_generated/w/g26/xof_0.c"] = [==[
#include "../../v/27.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/xof.c"
]==],
            ["mcpp_generated/w/g27/blc_ct_default_0.c"] = [==[
#include "../../v/28.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ct_default.c"
]==],
            ["mcpp_generated/w/g27/blc_ct_memopt_0.c"] = [==[
#include "../../v/28.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ct_memopt.c"
]==],
            ["mcpp_generated/w/g27/blc_ot_default_0.c"] = [==[
#include "../../v/28.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ot_default.c"
]==],
            ["mcpp_generated/w/g27/blc_ot_memopt_0.c"] = [==[
#include "../../v/28.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ot_memopt.c"
]==],
            ["mcpp_generated/w/g27/crypto_sign_0.c"] = [==[
#include "../../v/28.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/crypto_sign.c"
]==],
            ["mcpp_generated/w/g27/expand_mq_0.c"] = [==[
#include "../../v/28.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/expand_mq.c"
]==],
            ["mcpp_generated/w/g27/ggm_tree_large_bfs_0.c"] = [==[
#include "../../v/28.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_bfs.c"
]==],
            ["mcpp_generated/w/g27/ggm_tree_large_common_impl_0.c"] = [==[
#include "../../v/28.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_common_impl.c"
]==],
            ["mcpp_generated/w/g27/ggm_tree_large_dfs_0.c"] = [==[
#include "../../v/28.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_dfs.c"
]==],
            ["mcpp_generated/w/g27/ggm_tree_large_incr_0.c"] = [==[
#include "../../v/28.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_incr.c"
]==],
            ["mcpp_generated/w/g27/ggm_tree_large_incr_batch_0.c"] = [==[
#include "../../v/28.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_incr_batch.c"
]==],
            ["mcpp_generated/w/g27/ggm_tree_small_0.c"] = [==[
#include "../../v/28.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_small.c"
]==],
            ["mcpp_generated/w/g27/ggm_tree_small_incr_0.c"] = [==[
#include "../../v/28.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_small_incr.c"
]==],
            ["mcpp_generated/w/g27/ggm_tree_small_incr_batch_0.c"] = [==[
#include "../../v/28.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_small_incr_batch.c"
]==],
            ["mcpp_generated/w/g27/keygen_0.c"] = [==[
#include "../../v/28.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/keygen.c"
]==],
            ["mcpp_generated/w/g27/piop_bitslice_0.c"] = [==[
#include "../../v/28.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/piop_bitslice.c"
]==],
            ["mcpp_generated/w/g27/piop_default_0.c"] = [==[
#include "../../v/28.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/piop_default.c"
]==],
            ["mcpp_generated/w/g27/piop_memopt_0.c"] = [==[
#include "../../v/28.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/piop_memopt.c"
]==],
            ["mcpp_generated/w/g27/prg_0.c"] = [==[
#include "../../v/28.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/prg.c"
]==],
            ["mcpp_generated/w/g27/rijndael_aes_ni_0.c"] = [==[
#include "../../v/28.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_aes_ni.c"
]==],
            ["mcpp_generated/w/g27/rijndael_arm_aes_0.c"] = [==[
#include "../../v/28.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_arm_aes.c"
]==],
            ["mcpp_generated/w/g27/rijndael_ct64_0.c"] = [==[
#include "../../v/28.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_ct64.c"
]==],
            ["mcpp_generated/w/g27/rijndael_external_0.c"] = [==[
#include "../../v/28.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_external.c"
]==],
            ["mcpp_generated/w/g27/rijndael_ref_0.c"] = [==[
#include "../../v/28.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_ref.c"
]==],
            ["mcpp_generated/w/g27/rijndael_table_0.c"] = [==[
#include "../../v/28.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_table.c"
]==],
            ["mcpp_generated/w/g27/rijndael_vaes_0.c"] = [==[
#include "../../v/28.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_vaes.c"
]==],
            ["mcpp_generated/w/g27/seed_expand_0.c"] = [==[
#include "../../v/28.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/seed_expand.c"
]==],
            ["mcpp_generated/w/g27/sign_0.c"] = [==[
#include "../../v/28.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/sign.c"
]==],
            ["mcpp_generated/w/g27/sign_memopt_0.c"] = [==[
#include "../../v/28.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/sign_memopt.c"
]==],
            ["mcpp_generated/w/g27/sign_pre_0.c"] = [==[
#include "../../v/28.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/sign_pre.c"
]==],
            ["mcpp_generated/w/g27/verify_stream_ct_0.c"] = [==[
#include "../../v/28.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/verify_stream_ct.c"
]==],
            ["mcpp_generated/w/g27/verify_stream_ot_0.c"] = [==[
#include "../../v/28.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/verify_stream_ot.c"
]==],
            ["mcpp_generated/w/g27/xof_0.c"] = [==[
#include "../../v/28.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/xof.c"
]==],
            ["mcpp_generated/w/g28/blc_ct_default_0.c"] = [==[
#include "../../v/29.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ct_default.c"
]==],
            ["mcpp_generated/w/g28/blc_ct_memopt_0.c"] = [==[
#include "../../v/29.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ct_memopt.c"
]==],
            ["mcpp_generated/w/g28/blc_ot_default_0.c"] = [==[
#include "../../v/29.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ot_default.c"
]==],
            ["mcpp_generated/w/g28/blc_ot_memopt_0.c"] = [==[
#include "../../v/29.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ot_memopt.c"
]==],
            ["mcpp_generated/w/g28/crypto_sign_0.c"] = [==[
#include "../../v/29.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/crypto_sign.c"
]==],
            ["mcpp_generated/w/g28/expand_mq_0.c"] = [==[
#include "../../v/29.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/expand_mq.c"
]==],
            ["mcpp_generated/w/g28/ggm_tree_large_bfs_0.c"] = [==[
#include "../../v/29.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_bfs.c"
]==],
            ["mcpp_generated/w/g28/ggm_tree_large_common_impl_0.c"] = [==[
#include "../../v/29.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_common_impl.c"
]==],
            ["mcpp_generated/w/g28/ggm_tree_large_dfs_0.c"] = [==[
#include "../../v/29.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_dfs.c"
]==],
            ["mcpp_generated/w/g28/ggm_tree_large_incr_0.c"] = [==[
#include "../../v/29.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_incr.c"
]==],
            ["mcpp_generated/w/g28/ggm_tree_large_incr_batch_0.c"] = [==[
#include "../../v/29.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_incr_batch.c"
]==],
            ["mcpp_generated/w/g28/ggm_tree_small_0.c"] = [==[
#include "../../v/29.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_small.c"
]==],
            ["mcpp_generated/w/g28/ggm_tree_small_incr_0.c"] = [==[
#include "../../v/29.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_small_incr.c"
]==],
            ["mcpp_generated/w/g28/ggm_tree_small_incr_batch_0.c"] = [==[
#include "../../v/29.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_small_incr_batch.c"
]==],
            ["mcpp_generated/w/g28/keygen_0.c"] = [==[
#include "../../v/29.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/keygen.c"
]==],
            ["mcpp_generated/w/g28/piop_bitslice_0.c"] = [==[
#include "../../v/29.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/piop_bitslice.c"
]==],
            ["mcpp_generated/w/g28/piop_default_0.c"] = [==[
#include "../../v/29.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/piop_default.c"
]==],
            ["mcpp_generated/w/g28/piop_memopt_0.c"] = [==[
#include "../../v/29.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/piop_memopt.c"
]==],
            ["mcpp_generated/w/g28/prg_0.c"] = [==[
#include "../../v/29.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/prg.c"
]==],
            ["mcpp_generated/w/g28/rijndael_aes_ni_0.c"] = [==[
#include "../../v/29.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_aes_ni.c"
]==],
            ["mcpp_generated/w/g28/rijndael_arm_aes_0.c"] = [==[
#include "../../v/29.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_arm_aes.c"
]==],
            ["mcpp_generated/w/g28/rijndael_ct64_0.c"] = [==[
#include "../../v/29.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_ct64.c"
]==],
            ["mcpp_generated/w/g28/rijndael_external_0.c"] = [==[
#include "../../v/29.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_external.c"
]==],
            ["mcpp_generated/w/g28/rijndael_ref_0.c"] = [==[
#include "../../v/29.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_ref.c"
]==],
            ["mcpp_generated/w/g28/rijndael_table_0.c"] = [==[
#include "../../v/29.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_table.c"
]==],
            ["mcpp_generated/w/g28/rijndael_vaes_0.c"] = [==[
#include "../../v/29.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_vaes.c"
]==],
            ["mcpp_generated/w/g28/seed_expand_0.c"] = [==[
#include "../../v/29.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/seed_expand.c"
]==],
            ["mcpp_generated/w/g28/sign_0.c"] = [==[
#include "../../v/29.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/sign.c"
]==],
            ["mcpp_generated/w/g28/sign_memopt_0.c"] = [==[
#include "../../v/29.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/sign_memopt.c"
]==],
            ["mcpp_generated/w/g28/sign_pre_0.c"] = [==[
#include "../../v/29.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/sign_pre.c"
]==],
            ["mcpp_generated/w/g28/verify_stream_ct_0.c"] = [==[
#include "../../v/29.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/verify_stream_ct.c"
]==],
            ["mcpp_generated/w/g28/verify_stream_ot_0.c"] = [==[
#include "../../v/29.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/verify_stream_ot.c"
]==],
            ["mcpp_generated/w/g28/xof_0.c"] = [==[
#include "../../v/29.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/xof.c"
]==],
            ["mcpp_generated/w/g29/blc_ct_default_0.c"] = [==[
#include "../../v/30.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ct_default.c"
]==],
            ["mcpp_generated/w/g29/blc_ct_memopt_0.c"] = [==[
#include "../../v/30.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ct_memopt.c"
]==],
            ["mcpp_generated/w/g29/blc_ot_default_0.c"] = [==[
#include "../../v/30.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ot_default.c"
]==],
            ["mcpp_generated/w/g29/blc_ot_memopt_0.c"] = [==[
#include "../../v/30.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/blc_ot_memopt.c"
]==],
            ["mcpp_generated/w/g29/crypto_sign_0.c"] = [==[
#include "../../v/30.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/crypto_sign.c"
]==],
            ["mcpp_generated/w/g29/expand_mq_0.c"] = [==[
#include "../../v/30.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/expand_mq.c"
]==],
            ["mcpp_generated/w/g29/ggm_tree_large_bfs_0.c"] = [==[
#include "../../v/30.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_bfs.c"
]==],
            ["mcpp_generated/w/g29/ggm_tree_large_common_impl_0.c"] = [==[
#include "../../v/30.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_common_impl.c"
]==],
            ["mcpp_generated/w/g29/ggm_tree_large_dfs_0.c"] = [==[
#include "../../v/30.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_dfs.c"
]==],
            ["mcpp_generated/w/g29/ggm_tree_large_incr_0.c"] = [==[
#include "../../v/30.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_incr.c"
]==],
            ["mcpp_generated/w/g29/ggm_tree_large_incr_batch_0.c"] = [==[
#include "../../v/30.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_large_incr_batch.c"
]==],
            ["mcpp_generated/w/g29/ggm_tree_small_0.c"] = [==[
#include "../../v/30.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_small.c"
]==],
            ["mcpp_generated/w/g29/ggm_tree_small_incr_0.c"] = [==[
#include "../../v/30.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_small_incr.c"
]==],
            ["mcpp_generated/w/g29/ggm_tree_small_incr_batch_0.c"] = [==[
#include "../../v/30.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/ggm_tree_small_incr_batch.c"
]==],
            ["mcpp_generated/w/g29/keygen_0.c"] = [==[
#include "../../v/30.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/keygen.c"
]==],
            ["mcpp_generated/w/g29/piop_bitslice_0.c"] = [==[
#include "../../v/30.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/piop_bitslice.c"
]==],
            ["mcpp_generated/w/g29/piop_default_0.c"] = [==[
#include "../../v/30.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/piop_default.c"
]==],
            ["mcpp_generated/w/g29/piop_memopt_0.c"] = [==[
#include "../../v/30.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/piop_memopt.c"
]==],
            ["mcpp_generated/w/g29/prg_0.c"] = [==[
#include "../../v/30.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/prg.c"
]==],
            ["mcpp_generated/w/g29/rijndael_aes_ni_0.c"] = [==[
#include "../../v/30.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_aes_ni.c"
]==],
            ["mcpp_generated/w/g29/rijndael_arm_aes_0.c"] = [==[
#include "../../v/30.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_arm_aes.c"
]==],
            ["mcpp_generated/w/g29/rijndael_ct64_0.c"] = [==[
#include "../../v/30.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_ct64.c"
]==],
            ["mcpp_generated/w/g29/rijndael_external_0.c"] = [==[
#include "../../v/30.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_external.c"
]==],
            ["mcpp_generated/w/g29/rijndael_ref_0.c"] = [==[
#include "../../v/30.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_ref.c"
]==],
            ["mcpp_generated/w/g29/rijndael_table_0.c"] = [==[
#include "../../v/30.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_table.c"
]==],
            ["mcpp_generated/w/g29/rijndael_vaes_0.c"] = [==[
#include "../../v/30.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/rijndael_vaes.c"
]==],
            ["mcpp_generated/w/g29/seed_expand_0.c"] = [==[
#include "../../v/30.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/seed_expand.c"
]==],
            ["mcpp_generated/w/g29/sign_0.c"] = [==[
#include "../../v/30.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/sign.c"
]==],
            ["mcpp_generated/w/g29/sign_memopt_0.c"] = [==[
#include "../../v/30.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/sign_memopt.c"
]==],
            ["mcpp_generated/w/g29/sign_pre_0.c"] = [==[
#include "../../v/30.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/sign_pre.c"
]==],
            ["mcpp_generated/w/g29/verify_stream_ct_0.c"] = [==[
#include "../../v/30.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/verify_stream_ct.c"
]==],
            ["mcpp_generated/w/g29/verify_stream_ot_0.c"] = [==[
#include "../../v/30.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/verify_stream_ot.c"
]==],
            ["mcpp_generated/w/g29/xof_0.c"] = [==[
#include "../../v/30.h"
#include "../../../liboqs-0.17.0/src/sig/mqom/mqom_mqom_common/xof.c"
]==],
            ["mcpp_generated/w/g3/code_0.c"] = [==[
#include "../../v/4.h"
#include "../../../liboqs-0.17.0/src/kem/hqc/pqc-hqc_hqc_common/code.c"
]==],
            ["mcpp_generated/w/g3/gf2x_0.c"] = [==[
#include "../../v/4.h"
#include "../../../liboqs-0.17.0/src/kem/hqc/pqc-hqc_hqc_ref_common/gf2x.c"
]==],
            ["mcpp_generated/w/g3/gf_0.c"] = [==[
#include "../../v/4.h"
#include "../../../liboqs-0.17.0/src/kem/hqc/pqc-hqc_hqc_ref_common/gf.c"
]==],
            ["mcpp_generated/w/g3/hqc-kem_0.c"] = [==[
#include "../../v/4.h"
#include "../../../liboqs-0.17.0/src/kem/hqc/pqc-hqc_hqc_common/hqc-kem.c"
]==],
            ["mcpp_generated/w/g3/hqc_0.c"] = [==[
#include "../../v/4.h"
#include "../../../liboqs-0.17.0/src/kem/hqc/pqc-hqc_hqc_ref_common/hqc.c"
]==],
            ["mcpp_generated/w/g3/oqs_glue_0.c"] = [==[
#include "../../v/4.h"
#include "../../../liboqs-0.17.0/src/kem/hqc/pqc-hqc_hqc_shims/oqs_glue.c"
]==],
            ["mcpp_generated/w/g3/parsing_0.c"] = [==[
#include "../../v/4.h"
#include "../../../liboqs-0.17.0/src/kem/hqc/pqc-hqc_hqc_ref_common/parsing.c"
]==],
            ["mcpp_generated/w/g3/reed_muller_0.c"] = [==[
#include "../../v/4.h"
#include "../../../liboqs-0.17.0/src/kem/hqc/pqc-hqc_hqc_ref_common/reed_muller.c"
]==],
            ["mcpp_generated/w/g3/reed_solomon_0.c"] = [==[
#include "../../v/4.h"
#include "../../../liboqs-0.17.0/src/kem/hqc/pqc-hqc_hqc_ref_common/reed_solomon.c"
]==],
            ["mcpp_generated/w/g3/symmetric_0.c"] = [==[
#include "../../v/4.h"
#include "../../../liboqs-0.17.0/src/kem/hqc/pqc-hqc_hqc_shims/symmetric.c"
]==],
            ["mcpp_generated/w/g3/vector_0.c"] = [==[
#include "../../v/4.h"
#include "../../../liboqs-0.17.0/src/kem/hqc/pqc-hqc_hqc_ref_common/vector.c"
]==],
            ["mcpp_generated/w/g30/linsys_0.c"] = [==[
#include "../../v/31.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/linsys.c"
]==],
            ["mcpp_generated/w/g30/linsys_1.c"] = [==[
#include "../../v/32.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/linsys.c"
]==],
            ["mcpp_generated/w/g30/linsys_10.c"] = [==[
#include "../../v/41.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/linsys.c"
]==],
            ["mcpp_generated/w/g30/linsys_11.c"] = [==[
#include "../../v/42.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/linsys.c"
]==],
            ["mcpp_generated/w/g30/linsys_12.c"] = [==[
#include "../../v/43.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/linsys.c"
]==],
            ["mcpp_generated/w/g30/linsys_13.c"] = [==[
#include "../../v/44.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/linsys.c"
]==],
            ["mcpp_generated/w/g30/linsys_14.c"] = [==[
#include "../../v/45.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/linsys.c"
]==],
            ["mcpp_generated/w/g30/linsys_15.c"] = [==[
#include "../../v/46.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/linsys.c"
]==],
            ["mcpp_generated/w/g30/linsys_16.c"] = [==[
#include "../../v/47.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/linsys.c"
]==],
            ["mcpp_generated/w/g30/linsys_17.c"] = [==[
#include "../../v/48.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/linsys.c"
]==],
            ["mcpp_generated/w/g30/linsys_18.c"] = [==[
#include "../../v/49.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/linsys.c"
]==],
            ["mcpp_generated/w/g30/linsys_19.c"] = [==[
#include "../../v/50.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/linsys.c"
]==],
            ["mcpp_generated/w/g30/linsys_2.c"] = [==[
#include "../../v/33.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/linsys.c"
]==],
            ["mcpp_generated/w/g30/linsys_20.c"] = [==[
#include "../../v/51.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/linsys.c"
]==],
            ["mcpp_generated/w/g30/linsys_21.c"] = [==[
#include "../../v/52.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/linsys.c"
]==],
            ["mcpp_generated/w/g30/linsys_22.c"] = [==[
#include "../../v/53.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/linsys.c"
]==],
            ["mcpp_generated/w/g30/linsys_23.c"] = [==[
#include "../../v/54.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/linsys.c"
]==],
            ["mcpp_generated/w/g30/linsys_24.c"] = [==[
#include "../../v/55.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/linsys.c"
]==],
            ["mcpp_generated/w/g30/linsys_25.c"] = [==[
#include "../../v/56.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/linsys.c"
]==],
            ["mcpp_generated/w/g30/linsys_26.c"] = [==[
#include "../../v/57.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/linsys.c"
]==],
            ["mcpp_generated/w/g30/linsys_27.c"] = [==[
#include "../../v/58.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/linsys.c"
]==],
            ["mcpp_generated/w/g30/linsys_28.c"] = [==[
#include "../../v/59.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/linsys.c"
]==],
            ["mcpp_generated/w/g30/linsys_29.c"] = [==[
#include "../../v/60.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/linsys.c"
]==],
            ["mcpp_generated/w/g30/linsys_3.c"] = [==[
#include "../../v/34.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/linsys.c"
]==],
            ["mcpp_generated/w/g30/linsys_4.c"] = [==[
#include "../../v/35.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/linsys.c"
]==],
            ["mcpp_generated/w/g30/linsys_5.c"] = [==[
#include "../../v/36.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/linsys.c"
]==],
            ["mcpp_generated/w/g30/linsys_6.c"] = [==[
#include "../../v/37.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/linsys.c"
]==],
            ["mcpp_generated/w/g30/linsys_7.c"] = [==[
#include "../../v/38.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/linsys.c"
]==],
            ["mcpp_generated/w/g30/linsys_8.c"] = [==[
#include "../../v/39.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/linsys.c"
]==],
            ["mcpp_generated/w/g30/linsys_9.c"] = [==[
#include "../../v/40.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/linsys.c"
]==],
            ["mcpp_generated/w/g30/prg_0.c"] = [==[
#include "../../v/31.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prg.c"
]==],
            ["mcpp_generated/w/g30/prg_1.c"] = [==[
#include "../../v/32.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prg.c"
]==],
            ["mcpp_generated/w/g30/prg_10.c"] = [==[
#include "../../v/41.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prg.c"
]==],
            ["mcpp_generated/w/g30/prg_11.c"] = [==[
#include "../../v/42.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prg.c"
]==],
            ["mcpp_generated/w/g30/prg_12.c"] = [==[
#include "../../v/43.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prg.c"
]==],
            ["mcpp_generated/w/g30/prg_13.c"] = [==[
#include "../../v/44.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prg.c"
]==],
            ["mcpp_generated/w/g30/prg_14.c"] = [==[
#include "../../v/45.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prg.c"
]==],
            ["mcpp_generated/w/g30/prg_15.c"] = [==[
#include "../../v/46.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prg.c"
]==],
            ["mcpp_generated/w/g30/prg_16.c"] = [==[
#include "../../v/47.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prg.c"
]==],
            ["mcpp_generated/w/g30/prg_17.c"] = [==[
#include "../../v/48.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prg.c"
]==],
            ["mcpp_generated/w/g30/prg_18.c"] = [==[
#include "../../v/49.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prg.c"
]==],
            ["mcpp_generated/w/g30/prg_19.c"] = [==[
#include "../../v/50.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prg.c"
]==],
            ["mcpp_generated/w/g30/prg_2.c"] = [==[
#include "../../v/33.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prg.c"
]==],
            ["mcpp_generated/w/g30/prg_20.c"] = [==[
#include "../../v/51.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prg.c"
]==],
            ["mcpp_generated/w/g30/prg_21.c"] = [==[
#include "../../v/52.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prg.c"
]==],
            ["mcpp_generated/w/g30/prg_22.c"] = [==[
#include "../../v/53.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prg.c"
]==],
            ["mcpp_generated/w/g30/prg_23.c"] = [==[
#include "../../v/54.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prg.c"
]==],
            ["mcpp_generated/w/g30/prg_24.c"] = [==[
#include "../../v/55.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prg.c"
]==],
            ["mcpp_generated/w/g30/prg_25.c"] = [==[
#include "../../v/56.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prg.c"
]==],
            ["mcpp_generated/w/g30/prg_26.c"] = [==[
#include "../../v/57.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prg.c"
]==],
            ["mcpp_generated/w/g30/prg_27.c"] = [==[
#include "../../v/58.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prg.c"
]==],
            ["mcpp_generated/w/g30/prg_28.c"] = [==[
#include "../../v/59.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prg.c"
]==],
            ["mcpp_generated/w/g30/prg_29.c"] = [==[
#include "../../v/60.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prg.c"
]==],
            ["mcpp_generated/w/g30/prg_3.c"] = [==[
#include "../../v/34.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prg.c"
]==],
            ["mcpp_generated/w/g30/prg_4.c"] = [==[
#include "../../v/35.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prg.c"
]==],
            ["mcpp_generated/w/g30/prg_5.c"] = [==[
#include "../../v/36.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prg.c"
]==],
            ["mcpp_generated/w/g30/prg_6.c"] = [==[
#include "../../v/37.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prg.c"
]==],
            ["mcpp_generated/w/g30/prg_7.c"] = [==[
#include "../../v/38.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prg.c"
]==],
            ["mcpp_generated/w/g30/prg_8.c"] = [==[
#include "../../v/39.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prg.c"
]==],
            ["mcpp_generated/w/g30/prg_9.c"] = [==[
#include "../../v/40.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prg.c"
]==],
            ["mcpp_generated/w/g30/prim_0.c"] = [==[
#include "../../v/31.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prim.c"
]==],
            ["mcpp_generated/w/g30/prim_1.c"] = [==[
#include "../../v/32.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prim.c"
]==],
            ["mcpp_generated/w/g30/prim_10.c"] = [==[
#include "../../v/41.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prim.c"
]==],
            ["mcpp_generated/w/g30/prim_11.c"] = [==[
#include "../../v/42.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prim.c"
]==],
            ["mcpp_generated/w/g30/prim_12.c"] = [==[
#include "../../v/43.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prim.c"
]==],
            ["mcpp_generated/w/g30/prim_13.c"] = [==[
#include "../../v/44.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prim.c"
]==],
            ["mcpp_generated/w/g30/prim_14.c"] = [==[
#include "../../v/45.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prim.c"
]==],
            ["mcpp_generated/w/g30/prim_15.c"] = [==[
#include "../../v/46.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prim.c"
]==],
            ["mcpp_generated/w/g30/prim_16.c"] = [==[
#include "../../v/47.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prim.c"
]==],
            ["mcpp_generated/w/g30/prim_17.c"] = [==[
#include "../../v/48.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prim.c"
]==],
            ["mcpp_generated/w/g30/prim_18.c"] = [==[
#include "../../v/49.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prim.c"
]==],
            ["mcpp_generated/w/g30/prim_19.c"] = [==[
#include "../../v/50.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prim.c"
]==],
            ["mcpp_generated/w/g30/prim_2.c"] = [==[
#include "../../v/33.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prim.c"
]==],
            ["mcpp_generated/w/g30/prim_20.c"] = [==[
#include "../../v/51.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prim.c"
]==],
            ["mcpp_generated/w/g30/prim_21.c"] = [==[
#include "../../v/52.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prim.c"
]==],
            ["mcpp_generated/w/g30/prim_22.c"] = [==[
#include "../../v/53.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prim.c"
]==],
            ["mcpp_generated/w/g30/prim_23.c"] = [==[
#include "../../v/54.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prim.c"
]==],
            ["mcpp_generated/w/g30/prim_24.c"] = [==[
#include "../../v/55.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prim.c"
]==],
            ["mcpp_generated/w/g30/prim_25.c"] = [==[
#include "../../v/56.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prim.c"
]==],
            ["mcpp_generated/w/g30/prim_26.c"] = [==[
#include "../../v/57.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prim.c"
]==],
            ["mcpp_generated/w/g30/prim_27.c"] = [==[
#include "../../v/58.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prim.c"
]==],
            ["mcpp_generated/w/g30/prim_28.c"] = [==[
#include "../../v/59.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prim.c"
]==],
            ["mcpp_generated/w/g30/prim_29.c"] = [==[
#include "../../v/60.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prim.c"
]==],
            ["mcpp_generated/w/g30/prim_3.c"] = [==[
#include "../../v/34.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prim.c"
]==],
            ["mcpp_generated/w/g30/prim_4.c"] = [==[
#include "../../v/35.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prim.c"
]==],
            ["mcpp_generated/w/g30/prim_5.c"] = [==[
#include "../../v/36.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prim.c"
]==],
            ["mcpp_generated/w/g30/prim_6.c"] = [==[
#include "../../v/37.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prim.c"
]==],
            ["mcpp_generated/w/g30/prim_7.c"] = [==[
#include "../../v/38.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prim.c"
]==],
            ["mcpp_generated/w/g30/prim_8.c"] = [==[
#include "../../v/39.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prim.c"
]==],
            ["mcpp_generated/w/g30/prim_9.c"] = [==[
#include "../../v/40.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/prim.c"
]==],
            ["mcpp_generated/w/g30/qrop_0.c"] = [==[
#include "../../v/31.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qrop.c"
]==],
            ["mcpp_generated/w/g30/qrop_1.c"] = [==[
#include "../../v/32.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qrop.c"
]==],
            ["mcpp_generated/w/g30/qrop_10.c"] = [==[
#include "../../v/41.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qrop.c"
]==],
            ["mcpp_generated/w/g30/qrop_11.c"] = [==[
#include "../../v/42.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qrop.c"
]==],
            ["mcpp_generated/w/g30/qrop_12.c"] = [==[
#include "../../v/43.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qrop.c"
]==],
            ["mcpp_generated/w/g30/qrop_13.c"] = [==[
#include "../../v/44.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qrop.c"
]==],
            ["mcpp_generated/w/g30/qrop_14.c"] = [==[
#include "../../v/45.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qrop.c"
]==],
            ["mcpp_generated/w/g30/qrop_15.c"] = [==[
#include "../../v/46.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qrop.c"
]==],
            ["mcpp_generated/w/g30/qrop_16.c"] = [==[
#include "../../v/47.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qrop.c"
]==],
            ["mcpp_generated/w/g30/qrop_17.c"] = [==[
#include "../../v/48.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qrop.c"
]==],
            ["mcpp_generated/w/g30/qrop_18.c"] = [==[
#include "../../v/49.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qrop.c"
]==],
            ["mcpp_generated/w/g30/qrop_19.c"] = [==[
#include "../../v/50.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qrop.c"
]==],
            ["mcpp_generated/w/g30/qrop_2.c"] = [==[
#include "../../v/33.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qrop.c"
]==],
            ["mcpp_generated/w/g30/qrop_20.c"] = [==[
#include "../../v/51.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qrop.c"
]==],
            ["mcpp_generated/w/g30/qrop_21.c"] = [==[
#include "../../v/52.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qrop.c"
]==],
            ["mcpp_generated/w/g30/qrop_22.c"] = [==[
#include "../../v/53.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qrop.c"
]==],
            ["mcpp_generated/w/g30/qrop_23.c"] = [==[
#include "../../v/54.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qrop.c"
]==],
            ["mcpp_generated/w/g30/qrop_24.c"] = [==[
#include "../../v/55.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qrop.c"
]==],
            ["mcpp_generated/w/g30/qrop_25.c"] = [==[
#include "../../v/56.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qrop.c"
]==],
            ["mcpp_generated/w/g30/qrop_26.c"] = [==[
#include "../../v/57.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qrop.c"
]==],
            ["mcpp_generated/w/g30/qrop_27.c"] = [==[
#include "../../v/58.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qrop.c"
]==],
            ["mcpp_generated/w/g30/qrop_28.c"] = [==[
#include "../../v/59.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qrop.c"
]==],
            ["mcpp_generated/w/g30/qrop_29.c"] = [==[
#include "../../v/60.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qrop.c"
]==],
            ["mcpp_generated/w/g30/qrop_3.c"] = [==[
#include "../../v/34.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qrop.c"
]==],
            ["mcpp_generated/w/g30/qrop_4.c"] = [==[
#include "../../v/35.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qrop.c"
]==],
            ["mcpp_generated/w/g30/qrop_5.c"] = [==[
#include "../../v/36.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qrop.c"
]==],
            ["mcpp_generated/w/g30/qrop_6.c"] = [==[
#include "../../v/37.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qrop.c"
]==],
            ["mcpp_generated/w/g30/qrop_7.c"] = [==[
#include "../../v/38.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qrop.c"
]==],
            ["mcpp_generated/w/g30/qrop_8.c"] = [==[
#include "../../v/39.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qrop.c"
]==],
            ["mcpp_generated/w/g30/qrop_9.c"] = [==[
#include "../../v/40.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qrop.c"
]==],
            ["mcpp_generated/w/g30/qruov_0.c"] = [==[
#include "../../v/31.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_ref/qruov.c"
]==],
            ["mcpp_generated/w/g30/qruov_1.c"] = [==[
#include "../../v/32.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_ref/qruov.c"
]==],
            ["mcpp_generated/w/g30/qruov_10.c"] = [==[
#include "../../v/41.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_ref/qruov.c"
]==],
            ["mcpp_generated/w/g30/qruov_11.c"] = [==[
#include "../../v/42.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_ref/qruov.c"
]==],
            ["mcpp_generated/w/g30/qruov_12.c"] = [==[
#include "../../v/43.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_ref/qruov.c"
]==],
            ["mcpp_generated/w/g30/qruov_13.c"] = [==[
#include "../../v/44.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_ref/qruov.c"
]==],
            ["mcpp_generated/w/g30/qruov_14.c"] = [==[
#include "../../v/45.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_ref/qruov.c"
]==],
            ["mcpp_generated/w/g30/qruov_15.c"] = [==[
#include "../../v/46.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_ref/qruov.c"
]==],
            ["mcpp_generated/w/g30/qruov_16.c"] = [==[
#include "../../v/47.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_ref/qruov.c"
]==],
            ["mcpp_generated/w/g30/qruov_17.c"] = [==[
#include "../../v/48.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_ref/qruov.c"
]==],
            ["mcpp_generated/w/g30/qruov_18.c"] = [==[
#include "../../v/49.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_ref/qruov.c"
]==],
            ["mcpp_generated/w/g30/qruov_19.c"] = [==[
#include "../../v/50.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_ref/qruov.c"
]==],
            ["mcpp_generated/w/g30/qruov_2.c"] = [==[
#include "../../v/33.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_ref/qruov.c"
]==],
            ["mcpp_generated/w/g30/qruov_20.c"] = [==[
#include "../../v/51.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_ref/qruov.c"
]==],
            ["mcpp_generated/w/g30/qruov_21.c"] = [==[
#include "../../v/52.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_ref/qruov.c"
]==],
            ["mcpp_generated/w/g30/qruov_22.c"] = [==[
#include "../../v/53.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_ref/qruov.c"
]==],
            ["mcpp_generated/w/g30/qruov_23.c"] = [==[
#include "../../v/54.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_ref/qruov.c"
]==],
            ["mcpp_generated/w/g30/qruov_24.c"] = [==[
#include "../../v/55.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_ref/qruov.c"
]==],
            ["mcpp_generated/w/g30/qruov_25.c"] = [==[
#include "../../v/56.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_ref/qruov.c"
]==],
            ["mcpp_generated/w/g30/qruov_26.c"] = [==[
#include "../../v/57.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_ref/qruov.c"
]==],
            ["mcpp_generated/w/g30/qruov_27.c"] = [==[
#include "../../v/58.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_ref/qruov.c"
]==],
            ["mcpp_generated/w/g30/qruov_28.c"] = [==[
#include "../../v/59.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_ref/qruov.c"
]==],
            ["mcpp_generated/w/g30/qruov_29.c"] = [==[
#include "../../v/60.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_ref/qruov.c"
]==],
            ["mcpp_generated/w/g30/qruov_3.c"] = [==[
#include "../../v/34.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_ref/qruov.c"
]==],
            ["mcpp_generated/w/g30/qruov_4.c"] = [==[
#include "../../v/35.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_ref/qruov.c"
]==],
            ["mcpp_generated/w/g30/qruov_5.c"] = [==[
#include "../../v/36.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_ref/qruov.c"
]==],
            ["mcpp_generated/w/g30/qruov_6.c"] = [==[
#include "../../v/37.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_ref/qruov.c"
]==],
            ["mcpp_generated/w/g30/qruov_7.c"] = [==[
#include "../../v/38.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_ref/qruov.c"
]==],
            ["mcpp_generated/w/g30/qruov_8.c"] = [==[
#include "../../v/39.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_ref/qruov.c"
]==],
            ["mcpp_generated/w/g30/qruov_9.c"] = [==[
#include "../../v/40.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_ref/qruov.c"
]==],
            ["mcpp_generated/w/g30/qruov_common_0.c"] = [==[
#include "../../v/31.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qruov_common.c"
]==],
            ["mcpp_generated/w/g30/qruov_common_1.c"] = [==[
#include "../../v/32.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qruov_common.c"
]==],
            ["mcpp_generated/w/g30/qruov_common_10.c"] = [==[
#include "../../v/41.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qruov_common.c"
]==],
            ["mcpp_generated/w/g30/qruov_common_11.c"] = [==[
#include "../../v/42.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qruov_common.c"
]==],
            ["mcpp_generated/w/g30/qruov_common_12.c"] = [==[
#include "../../v/43.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qruov_common.c"
]==],
            ["mcpp_generated/w/g30/qruov_common_13.c"] = [==[
#include "../../v/44.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qruov_common.c"
]==],
            ["mcpp_generated/w/g30/qruov_common_14.c"] = [==[
#include "../../v/45.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qruov_common.c"
]==],
            ["mcpp_generated/w/g30/qruov_common_15.c"] = [==[
#include "../../v/46.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qruov_common.c"
]==],
            ["mcpp_generated/w/g30/qruov_common_16.c"] = [==[
#include "../../v/47.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qruov_common.c"
]==],
            ["mcpp_generated/w/g30/qruov_common_17.c"] = [==[
#include "../../v/48.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qruov_common.c"
]==],
            ["mcpp_generated/w/g30/qruov_common_18.c"] = [==[
#include "../../v/49.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qruov_common.c"
]==],
            ["mcpp_generated/w/g30/qruov_common_19.c"] = [==[
#include "../../v/50.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qruov_common.c"
]==],
            ["mcpp_generated/w/g30/qruov_common_2.c"] = [==[
#include "../../v/33.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qruov_common.c"
]==],
            ["mcpp_generated/w/g30/qruov_common_20.c"] = [==[
#include "../../v/51.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qruov_common.c"
]==],
            ["mcpp_generated/w/g30/qruov_common_21.c"] = [==[
#include "../../v/52.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qruov_common.c"
]==],
            ["mcpp_generated/w/g30/qruov_common_22.c"] = [==[
#include "../../v/53.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qruov_common.c"
]==],
            ["mcpp_generated/w/g30/qruov_common_23.c"] = [==[
#include "../../v/54.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qruov_common.c"
]==],
            ["mcpp_generated/w/g30/qruov_common_24.c"] = [==[
#include "../../v/55.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qruov_common.c"
]==],
            ["mcpp_generated/w/g30/qruov_common_25.c"] = [==[
#include "../../v/56.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qruov_common.c"
]==],
            ["mcpp_generated/w/g30/qruov_common_26.c"] = [==[
#include "../../v/57.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qruov_common.c"
]==],
            ["mcpp_generated/w/g30/qruov_common_27.c"] = [==[
#include "../../v/58.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qruov_common.c"
]==],
            ["mcpp_generated/w/g30/qruov_common_28.c"] = [==[
#include "../../v/59.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qruov_common.c"
]==],
            ["mcpp_generated/w/g30/qruov_common_29.c"] = [==[
#include "../../v/60.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qruov_common.c"
]==],
            ["mcpp_generated/w/g30/qruov_common_3.c"] = [==[
#include "../../v/34.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qruov_common.c"
]==],
            ["mcpp_generated/w/g30/qruov_common_4.c"] = [==[
#include "../../v/35.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qruov_common.c"
]==],
            ["mcpp_generated/w/g30/qruov_common_5.c"] = [==[
#include "../../v/36.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qruov_common.c"
]==],
            ["mcpp_generated/w/g30/qruov_common_6.c"] = [==[
#include "../../v/37.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qruov_common.c"
]==],
            ["mcpp_generated/w/g30/qruov_common_7.c"] = [==[
#include "../../v/38.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qruov_common.c"
]==],
            ["mcpp_generated/w/g30/qruov_common_8.c"] = [==[
#include "../../v/39.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qruov_common.c"
]==],
            ["mcpp_generated/w/g30/qruov_common_9.c"] = [==[
#include "../../v/40.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/qruov_common.c"
]==],
            ["mcpp_generated/w/g30/randombytes_0.c"] = [==[
#include "../../v/31.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/randombytes.c"
]==],
            ["mcpp_generated/w/g30/randombytes_1.c"] = [==[
#include "../../v/32.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/randombytes.c"
]==],
            ["mcpp_generated/w/g30/randombytes_10.c"] = [==[
#include "../../v/41.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/randombytes.c"
]==],
            ["mcpp_generated/w/g30/randombytes_11.c"] = [==[
#include "../../v/42.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/randombytes.c"
]==],
            ["mcpp_generated/w/g30/randombytes_12.c"] = [==[
#include "../../v/43.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/randombytes.c"
]==],
            ["mcpp_generated/w/g30/randombytes_13.c"] = [==[
#include "../../v/44.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/randombytes.c"
]==],
            ["mcpp_generated/w/g30/randombytes_14.c"] = [==[
#include "../../v/45.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/randombytes.c"
]==],
            ["mcpp_generated/w/g30/randombytes_15.c"] = [==[
#include "../../v/46.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/randombytes.c"
]==],
            ["mcpp_generated/w/g30/randombytes_16.c"] = [==[
#include "../../v/47.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/randombytes.c"
]==],
            ["mcpp_generated/w/g30/randombytes_17.c"] = [==[
#include "../../v/48.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/randombytes.c"
]==],
            ["mcpp_generated/w/g30/randombytes_18.c"] = [==[
#include "../../v/49.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/randombytes.c"
]==],
            ["mcpp_generated/w/g30/randombytes_19.c"] = [==[
#include "../../v/50.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/randombytes.c"
]==],
            ["mcpp_generated/w/g30/randombytes_2.c"] = [==[
#include "../../v/33.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/randombytes.c"
]==],
            ["mcpp_generated/w/g30/randombytes_20.c"] = [==[
#include "../../v/51.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/randombytes.c"
]==],
            ["mcpp_generated/w/g30/randombytes_21.c"] = [==[
#include "../../v/52.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/randombytes.c"
]==],
            ["mcpp_generated/w/g30/randombytes_22.c"] = [==[
#include "../../v/53.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/randombytes.c"
]==],
            ["mcpp_generated/w/g30/randombytes_23.c"] = [==[
#include "../../v/54.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/randombytes.c"
]==],
            ["mcpp_generated/w/g30/randombytes_24.c"] = [==[
#include "../../v/55.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/randombytes.c"
]==],
            ["mcpp_generated/w/g30/randombytes_25.c"] = [==[
#include "../../v/56.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/randombytes.c"
]==],
            ["mcpp_generated/w/g30/randombytes_26.c"] = [==[
#include "../../v/57.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/randombytes.c"
]==],
            ["mcpp_generated/w/g30/randombytes_27.c"] = [==[
#include "../../v/58.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/randombytes.c"
]==],
            ["mcpp_generated/w/g30/randombytes_28.c"] = [==[
#include "../../v/59.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/randombytes.c"
]==],
            ["mcpp_generated/w/g30/randombytes_29.c"] = [==[
#include "../../v/60.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/randombytes.c"
]==],
            ["mcpp_generated/w/g30/randombytes_3.c"] = [==[
#include "../../v/34.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/randombytes.c"
]==],
            ["mcpp_generated/w/g30/randombytes_4.c"] = [==[
#include "../../v/35.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/randombytes.c"
]==],
            ["mcpp_generated/w/g30/randombytes_5.c"] = [==[
#include "../../v/36.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/randombytes.c"
]==],
            ["mcpp_generated/w/g30/randombytes_6.c"] = [==[
#include "../../v/37.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/randombytes.c"
]==],
            ["mcpp_generated/w/g30/randombytes_7.c"] = [==[
#include "../../v/38.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/randombytes.c"
]==],
            ["mcpp_generated/w/g30/randombytes_8.c"] = [==[
#include "../../v/39.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/randombytes.c"
]==],
            ["mcpp_generated/w/g30/randombytes_9.c"] = [==[
#include "../../v/40.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/randombytes.c"
]==],
            ["mcpp_generated/w/g30/sig_qruov_1q127L10aes_0.c"] = [==[
#include "../../v/39.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/sig_qruov_1q127L10aes.c"
]==],
            ["mcpp_generated/w/g30/sig_qruov_1q127L10shake_0.c"] = [==[
#include "../../v/40.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/sig_qruov_1q127L10shake.c"
]==],
            ["mcpp_generated/w/g30/sig_qruov_1q127L3aes_0.c"] = [==[
#include "../../v/37.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/sig_qruov_1q127L3aes.c"
]==],
            ["mcpp_generated/w/g30/sig_qruov_1q127L3shake_0.c"] = [==[
#include "../../v/38.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/sig_qruov_1q127L3shake.c"
]==],
            ["mcpp_generated/w/g30/sig_qruov_1q31L10aes_0.c"] = [==[
#include "../../v/35.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/sig_qruov_1q31L10aes.c"
]==],
            ["mcpp_generated/w/g30/sig_qruov_1q31L10shake_0.c"] = [==[
#include "../../v/36.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/sig_qruov_1q31L10shake.c"
]==],
            ["mcpp_generated/w/g30/sig_qruov_1q31L3aes_0.c"] = [==[
#include "../../v/33.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/sig_qruov_1q31L3aes.c"
]==],
            ["mcpp_generated/w/g30/sig_qruov_1q31L3shake_0.c"] = [==[
#include "../../v/34.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/sig_qruov_1q31L3shake.c"
]==],
            ["mcpp_generated/w/g30/sig_qruov_1q7L10aes_0.c"] = [==[
#include "../../v/31.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/sig_qruov_1q7L10aes.c"
]==],
            ["mcpp_generated/w/g30/sig_qruov_1q7L10shake_0.c"] = [==[
#include "../../v/32.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/sig_qruov_1q7L10shake.c"
]==],
            ["mcpp_generated/w/g30/sig_qruov_3q127L10aes_0.c"] = [==[
#include "../../v/49.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/sig_qruov_3q127L10aes.c"
]==],
            ["mcpp_generated/w/g30/sig_qruov_3q127L10shake_0.c"] = [==[
#include "../../v/50.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/sig_qruov_3q127L10shake.c"
]==],
            ["mcpp_generated/w/g30/sig_qruov_3q127L3aes_0.c"] = [==[
#include "../../v/47.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/sig_qruov_3q127L3aes.c"
]==],
            ["mcpp_generated/w/g30/sig_qruov_3q127L3shake_0.c"] = [==[
#include "../../v/48.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/sig_qruov_3q127L3shake.c"
]==],
            ["mcpp_generated/w/g30/sig_qruov_3q31L10aes_0.c"] = [==[
#include "../../v/45.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/sig_qruov_3q31L10aes.c"
]==],
            ["mcpp_generated/w/g30/sig_qruov_3q31L10shake_0.c"] = [==[
#include "../../v/46.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/sig_qruov_3q31L10shake.c"
]==],
            ["mcpp_generated/w/g30/sig_qruov_3q31L3aes_0.c"] = [==[
#include "../../v/43.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/sig_qruov_3q31L3aes.c"
]==],
            ["mcpp_generated/w/g30/sig_qruov_3q31L3shake_0.c"] = [==[
#include "../../v/44.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/sig_qruov_3q31L3shake.c"
]==],
            ["mcpp_generated/w/g30/sig_qruov_3q7L10aes_0.c"] = [==[
#include "../../v/41.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/sig_qruov_3q7L10aes.c"
]==],
            ["mcpp_generated/w/g30/sig_qruov_3q7L10shake_0.c"] = [==[
#include "../../v/42.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/sig_qruov_3q7L10shake.c"
]==],
            ["mcpp_generated/w/g30/sig_qruov_5q127L10aes_0.c"] = [==[
#include "../../v/59.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/sig_qruov_5q127L10aes.c"
]==],
            ["mcpp_generated/w/g30/sig_qruov_5q127L10shake_0.c"] = [==[
#include "../../v/60.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/sig_qruov_5q127L10shake.c"
]==],
            ["mcpp_generated/w/g30/sig_qruov_5q127L3aes_0.c"] = [==[
#include "../../v/57.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/sig_qruov_5q127L3aes.c"
]==],
            ["mcpp_generated/w/g30/sig_qruov_5q127L3shake_0.c"] = [==[
#include "../../v/58.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/sig_qruov_5q127L3shake.c"
]==],
            ["mcpp_generated/w/g30/sig_qruov_5q31L10aes_0.c"] = [==[
#include "../../v/55.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/sig_qruov_5q31L10aes.c"
]==],
            ["mcpp_generated/w/g30/sig_qruov_5q31L10shake_0.c"] = [==[
#include "../../v/56.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/sig_qruov_5q31L10shake.c"
]==],
            ["mcpp_generated/w/g30/sig_qruov_5q31L3aes_0.c"] = [==[
#include "../../v/53.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/sig_qruov_5q31L3aes.c"
]==],
            ["mcpp_generated/w/g30/sig_qruov_5q31L3shake_0.c"] = [==[
#include "../../v/54.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/sig_qruov_5q31L3shake.c"
]==],
            ["mcpp_generated/w/g30/sig_qruov_5q7L10aes_0.c"] = [==[
#include "../../v/51.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/sig_qruov_5q7L10aes.c"
]==],
            ["mcpp_generated/w/g30/sig_qruov_5q7L10shake_0.c"] = [==[
#include "../../v/52.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/sig_qruov_5q7L10shake.c"
]==],
            ["mcpp_generated/w/g30/sign_0.c"] = [==[
#include "../../v/31.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/sign.c"
]==],
            ["mcpp_generated/w/g30/sign_1.c"] = [==[
#include "../../v/32.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/sign.c"
]==],
            ["mcpp_generated/w/g30/sign_10.c"] = [==[
#include "../../v/41.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/sign.c"
]==],
            ["mcpp_generated/w/g30/sign_11.c"] = [==[
#include "../../v/42.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/sign.c"
]==],
            ["mcpp_generated/w/g30/sign_12.c"] = [==[
#include "../../v/43.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/sign.c"
]==],
            ["mcpp_generated/w/g30/sign_13.c"] = [==[
#include "../../v/44.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/sign.c"
]==],
            ["mcpp_generated/w/g30/sign_14.c"] = [==[
#include "../../v/45.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/sign.c"
]==],
            ["mcpp_generated/w/g30/sign_15.c"] = [==[
#include "../../v/46.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/sign.c"
]==],
            ["mcpp_generated/w/g30/sign_16.c"] = [==[
#include "../../v/47.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/sign.c"
]==],
            ["mcpp_generated/w/g30/sign_17.c"] = [==[
#include "../../v/48.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/sign.c"
]==],
            ["mcpp_generated/w/g30/sign_18.c"] = [==[
#include "../../v/49.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/sign.c"
]==],
            ["mcpp_generated/w/g30/sign_19.c"] = [==[
#include "../../v/50.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/sign.c"
]==],
            ["mcpp_generated/w/g30/sign_2.c"] = [==[
#include "../../v/33.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/sign.c"
]==],
            ["mcpp_generated/w/g30/sign_20.c"] = [==[
#include "../../v/51.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/sign.c"
]==],
            ["mcpp_generated/w/g30/sign_21.c"] = [==[
#include "../../v/52.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/sign.c"
]==],
            ["mcpp_generated/w/g30/sign_22.c"] = [==[
#include "../../v/53.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/sign.c"
]==],
            ["mcpp_generated/w/g30/sign_23.c"] = [==[
#include "../../v/54.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/sign.c"
]==],
            ["mcpp_generated/w/g30/sign_24.c"] = [==[
#include "../../v/55.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/sign.c"
]==],
            ["mcpp_generated/w/g30/sign_25.c"] = [==[
#include "../../v/56.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/sign.c"
]==],
            ["mcpp_generated/w/g30/sign_26.c"] = [==[
#include "../../v/57.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/sign.c"
]==],
            ["mcpp_generated/w/g30/sign_27.c"] = [==[
#include "../../v/58.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/sign.c"
]==],
            ["mcpp_generated/w/g30/sign_28.c"] = [==[
#include "../../v/59.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/sign.c"
]==],
            ["mcpp_generated/w/g30/sign_29.c"] = [==[
#include "../../v/60.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/sign.c"
]==],
            ["mcpp_generated/w/g30/sign_3.c"] = [==[
#include "../../v/34.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/sign.c"
]==],
            ["mcpp_generated/w/g30/sign_4.c"] = [==[
#include "../../v/35.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/sign.c"
]==],
            ["mcpp_generated/w/g30/sign_5.c"] = [==[
#include "../../v/36.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/sign.c"
]==],
            ["mcpp_generated/w/g30/sign_6.c"] = [==[
#include "../../v/37.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/sign.c"
]==],
            ["mcpp_generated/w/g30/sign_7.c"] = [==[
#include "../../v/38.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/sign.c"
]==],
            ["mcpp_generated/w/g30/sign_8.c"] = [==[
#include "../../v/39.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/sign.c"
]==],
            ["mcpp_generated/w/g30/sign_9.c"] = [==[
#include "../../v/40.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/sign.c"
]==],
            ["mcpp_generated/w/g30/signature_0.c"] = [==[
#include "../../v/31.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/signature.c"
]==],
            ["mcpp_generated/w/g30/signature_1.c"] = [==[
#include "../../v/32.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/signature.c"
]==],
            ["mcpp_generated/w/g30/signature_10.c"] = [==[
#include "../../v/41.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/signature.c"
]==],
            ["mcpp_generated/w/g30/signature_11.c"] = [==[
#include "../../v/42.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/signature.c"
]==],
            ["mcpp_generated/w/g30/signature_12.c"] = [==[
#include "../../v/43.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/signature.c"
]==],
            ["mcpp_generated/w/g30/signature_13.c"] = [==[
#include "../../v/44.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/signature.c"
]==],
            ["mcpp_generated/w/g30/signature_14.c"] = [==[
#include "../../v/45.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/signature.c"
]==],
            ["mcpp_generated/w/g30/signature_15.c"] = [==[
#include "../../v/46.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/signature.c"
]==],
            ["mcpp_generated/w/g30/signature_16.c"] = [==[
#include "../../v/47.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/signature.c"
]==],
            ["mcpp_generated/w/g30/signature_17.c"] = [==[
#include "../../v/48.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/signature.c"
]==],
            ["mcpp_generated/w/g30/signature_18.c"] = [==[
#include "../../v/49.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/signature.c"
]==],
            ["mcpp_generated/w/g30/signature_19.c"] = [==[
#include "../../v/50.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/signature.c"
]==],
            ["mcpp_generated/w/g30/signature_2.c"] = [==[
#include "../../v/33.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/signature.c"
]==],
            ["mcpp_generated/w/g30/signature_20.c"] = [==[
#include "../../v/51.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/signature.c"
]==],
            ["mcpp_generated/w/g30/signature_21.c"] = [==[
#include "../../v/52.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/signature.c"
]==],
            ["mcpp_generated/w/g30/signature_22.c"] = [==[
#include "../../v/53.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/signature.c"
]==],
            ["mcpp_generated/w/g30/signature_23.c"] = [==[
#include "../../v/54.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/signature.c"
]==],
            ["mcpp_generated/w/g30/signature_24.c"] = [==[
#include "../../v/55.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/signature.c"
]==],
            ["mcpp_generated/w/g30/signature_25.c"] = [==[
#include "../../v/56.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/signature.c"
]==],
            ["mcpp_generated/w/g30/signature_26.c"] = [==[
#include "../../v/57.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/signature.c"
]==],
            ["mcpp_generated/w/g30/signature_27.c"] = [==[
#include "../../v/58.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/signature.c"
]==],
            ["mcpp_generated/w/g30/signature_28.c"] = [==[
#include "../../v/59.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/signature.c"
]==],
            ["mcpp_generated/w/g30/signature_29.c"] = [==[
#include "../../v/60.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/signature.c"
]==],
            ["mcpp_generated/w/g30/signature_3.c"] = [==[
#include "../../v/34.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/signature.c"
]==],
            ["mcpp_generated/w/g30/signature_4.c"] = [==[
#include "../../v/35.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/signature.c"
]==],
            ["mcpp_generated/w/g30/signature_5.c"] = [==[
#include "../../v/36.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/signature.c"
]==],
            ["mcpp_generated/w/g30/signature_6.c"] = [==[
#include "../../v/37.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/signature.c"
]==],
            ["mcpp_generated/w/g30/signature_7.c"] = [==[
#include "../../v/38.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/signature.c"
]==],
            ["mcpp_generated/w/g30/signature_8.c"] = [==[
#include "../../v/39.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/signature.c"
]==],
            ["mcpp_generated/w/g30/signature_9.c"] = [==[
#include "../../v/40.h"
#include "../../../liboqs-0.17.0/src/sig/qruov/qruov_qruov_common/signature.c"
]==],
            ["mcpp_generated/w/g31/snova_opt_16_0.c"] = [==[
#include "../../v/61.h"
#include "../../../liboqs-0.17.0/src/sig/snova/snova_snova_opt_16/snova_opt_16.c"
]==],
            ["mcpp_generated/w/g31/snova_oqs_0.c"] = [==[
#include "../../v/61.h"
#include "../../../liboqs-0.17.0/src/sig/snova/snova_snova_opt_16/snova_oqs.c"
]==],
            ["mcpp_generated/w/g32/snova_opt_16_0.c"] = [==[
#include "../../v/62.h"
#include "../../../liboqs-0.17.0/src/sig/snova/snova_snova_opt_16/snova_opt_16.c"
]==],
            ["mcpp_generated/w/g32/snova_oqs_0.c"] = [==[
#include "../../v/62.h"
#include "../../../liboqs-0.17.0/src/sig/snova/snova_snova_opt_16/snova_oqs.c"
]==],
            ["mcpp_generated/w/g33/snova_opt_16_0.c"] = [==[
#include "../../v/63.h"
#include "../../../liboqs-0.17.0/src/sig/snova/snova_snova_opt_16/snova_opt_16.c"
]==],
            ["mcpp_generated/w/g33/snova_oqs_0.c"] = [==[
#include "../../v/63.h"
#include "../../../liboqs-0.17.0/src/sig/snova/snova_snova_opt_16/snova_oqs.c"
]==],
            ["mcpp_generated/w/g34/snova_opt_16_0.c"] = [==[
#include "../../v/64.h"
#include "../../../liboqs-0.17.0/src/sig/snova/snova_snova_opt_16/snova_opt_16.c"
]==],
            ["mcpp_generated/w/g34/snova_oqs_0.c"] = [==[
#include "../../v/64.h"
#include "../../../liboqs-0.17.0/src/sig/snova/snova_snova_opt_16/snova_oqs.c"
]==],
            ["mcpp_generated/w/g35/snova_opt_16_0.c"] = [==[
#include "../../v/65.h"
#include "../../../liboqs-0.17.0/src/sig/snova/snova_snova_opt_16/snova_opt_16.c"
]==],
            ["mcpp_generated/w/g35/snova_oqs_0.c"] = [==[
#include "../../v/65.h"
#include "../../../liboqs-0.17.0/src/sig/snova/snova_snova_opt_16/snova_oqs.c"
]==],
            ["mcpp_generated/w/g36/snova_opt_16_0.c"] = [==[
#include "../../v/66.h"
#include "../../../liboqs-0.17.0/src/sig/snova/snova_snova_opt_16/snova_opt_16.c"
]==],
            ["mcpp_generated/w/g36/snova_oqs_0.c"] = [==[
#include "../../v/66.h"
#include "../../../liboqs-0.17.0/src/sig/snova/snova_snova_opt_16/snova_oqs.c"
]==],
            ["mcpp_generated/w/g37/snova_opt_16_0.c"] = [==[
#include "../../v/67.h"
#include "../../../liboqs-0.17.0/src/sig/snova/snova_snova_opt_16/snova_opt_16.c"
]==],
            ["mcpp_generated/w/g37/snova_oqs_0.c"] = [==[
#include "../../v/67.h"
#include "../../../liboqs-0.17.0/src/sig/snova/snova_snova_opt_16/snova_oqs.c"
]==],
            ["mcpp_generated/w/g38/snova_opt_16_0.c"] = [==[
#include "../../v/68.h"
#include "../../../liboqs-0.17.0/src/sig/snova/snova_snova_opt_16/snova_opt_16.c"
]==],
            ["mcpp_generated/w/g38/snova_oqs_0.c"] = [==[
#include "../../v/68.h"
#include "../../../liboqs-0.17.0/src/sig/snova/snova_snova_opt_16/snova_oqs.c"
]==],
            ["mcpp_generated/w/g39/snova_opt_16_0.c"] = [==[
#include "../../v/69.h"
#include "../../../liboqs-0.17.0/src/sig/snova/snova_snova_opt_16/snova_opt_16.c"
]==],
            ["mcpp_generated/w/g39/snova_oqs_0.c"] = [==[
#include "../../v/69.h"
#include "../../../liboqs-0.17.0/src/sig/snova/snova_snova_opt_16/snova_oqs.c"
]==],
            ["mcpp_generated/w/g4/code_0.c"] = [==[
#include "../../v/5.h"
#include "../../../liboqs-0.17.0/src/kem/hqc/pqc-hqc_hqc_common/code.c"
]==],
            ["mcpp_generated/w/g4/gf2x_0.c"] = [==[
#include "../../v/5.h"
#include "../../../liboqs-0.17.0/src/kem/hqc/pqc-hqc_hqc_ref_common/gf2x.c"
]==],
            ["mcpp_generated/w/g4/gf_0.c"] = [==[
#include "../../v/5.h"
#include "../../../liboqs-0.17.0/src/kem/hqc/pqc-hqc_hqc_ref_common/gf.c"
]==],
            ["mcpp_generated/w/g4/hqc-kem_0.c"] = [==[
#include "../../v/5.h"
#include "../../../liboqs-0.17.0/src/kem/hqc/pqc-hqc_hqc_common/hqc-kem.c"
]==],
            ["mcpp_generated/w/g4/hqc_0.c"] = [==[
#include "../../v/5.h"
#include "../../../liboqs-0.17.0/src/kem/hqc/pqc-hqc_hqc_ref_common/hqc.c"
]==],
            ["mcpp_generated/w/g4/oqs_glue_0.c"] = [==[
#include "../../v/5.h"
#include "../../../liboqs-0.17.0/src/kem/hqc/pqc-hqc_hqc_shims/oqs_glue.c"
]==],
            ["mcpp_generated/w/g4/parsing_0.c"] = [==[
#include "../../v/5.h"
#include "../../../liboqs-0.17.0/src/kem/hqc/pqc-hqc_hqc_ref_common/parsing.c"
]==],
            ["mcpp_generated/w/g4/reed_muller_0.c"] = [==[
#include "../../v/5.h"
#include "../../../liboqs-0.17.0/src/kem/hqc/pqc-hqc_hqc_ref_common/reed_muller.c"
]==],
            ["mcpp_generated/w/g4/reed_solomon_0.c"] = [==[
#include "../../v/5.h"
#include "../../../liboqs-0.17.0/src/kem/hqc/pqc-hqc_hqc_ref_common/reed_solomon.c"
]==],
            ["mcpp_generated/w/g4/symmetric_0.c"] = [==[
#include "../../v/5.h"
#include "../../../liboqs-0.17.0/src/kem/hqc/pqc-hqc_hqc_shims/symmetric.c"
]==],
            ["mcpp_generated/w/g4/vector_0.c"] = [==[
#include "../../v/5.h"
#include "../../../liboqs-0.17.0/src/kem/hqc/pqc-hqc_hqc_ref_common/vector.c"
]==],
            ["mcpp_generated/w/g40/snova_opt_16_0.c"] = [==[
#include "../../v/70.h"
#include "../../../liboqs-0.17.0/src/sig/snova/snova_snova_opt_16/snova_opt_16.c"
]==],
            ["mcpp_generated/w/g40/snova_oqs_0.c"] = [==[
#include "../../v/70.h"
#include "../../../liboqs-0.17.0/src/sig/snova/snova_snova_opt_16/snova_oqs.c"
]==],
            ["mcpp_generated/w/g41/snova_opt_16_0.c"] = [==[
#include "../../v/71.h"
#include "../../../liboqs-0.17.0/src/sig/snova/snova_snova_opt_16/snova_opt_16.c"
]==],
            ["mcpp_generated/w/g41/snova_oqs_0.c"] = [==[
#include "../../v/71.h"
#include "../../../liboqs-0.17.0/src/sig/snova/snova_snova_opt_16/snova_oqs.c"
]==],
            ["mcpp_generated/w/g42/snova_opt_16_0.c"] = [==[
#include "../../v/72.h"
#include "../../../liboqs-0.17.0/src/sig/snova/snova_snova_opt_16/snova_opt_16.c"
]==],
            ["mcpp_generated/w/g42/snova_oqs_0.c"] = [==[
#include "../../v/72.h"
#include "../../../liboqs-0.17.0/src/sig/snova/snova_snova_opt_16/snova_oqs.c"
]==],
            ["mcpp_generated/w/g43/snova_opt_16_0.c"] = [==[
#include "../../v/73.h"
#include "../../../liboqs-0.17.0/src/sig/snova/snova_snova_opt_16/snova_opt_16.c"
]==],
            ["mcpp_generated/w/g43/snova_oqs_0.c"] = [==[
#include "../../v/73.h"
#include "../../../liboqs-0.17.0/src/sig/snova/snova_snova_opt_16/snova_oqs.c"
]==],
            ["mcpp_generated/w/g44/snova_opt_16_0.c"] = [==[
#include "../../v/74.h"
#include "../../../liboqs-0.17.0/src/sig/snova/snova_snova_opt_16/snova_opt_16.c"
]==],
            ["mcpp_generated/w/g44/snova_oqs_0.c"] = [==[
#include "../../v/74.h"
#include "../../../liboqs-0.17.0/src/sig/snova/snova_snova_opt_16/snova_oqs.c"
]==],
            ["mcpp_generated/w/g45/snova_opt_16_0.c"] = [==[
#include "../../v/75.h"
#include "../../../liboqs-0.17.0/src/sig/snova/snova_snova_opt_16/snova_opt_16.c"
]==],
            ["mcpp_generated/w/g45/snova_oqs_0.c"] = [==[
#include "../../v/75.h"
#include "../../../liboqs-0.17.0/src/sig/snova/snova_snova_opt_16/snova_oqs.c"
]==],
            ["mcpp_generated/w/g46/snova_opt_16_0.c"] = [==[
#include "../../v/76.h"
#include "../../../liboqs-0.17.0/src/sig/snova/snova_snova_opt_16/snova_opt_16.c"
]==],
            ["mcpp_generated/w/g46/snova_oqs_0.c"] = [==[
#include "../../v/76.h"
#include "../../../liboqs-0.17.0/src/sig/snova/snova_snova_opt_16/snova_oqs.c"
]==],
            ["mcpp_generated/w/g47/snova_opt_16_0.c"] = [==[
#include "../../v/77.h"
#include "../../../liboqs-0.17.0/src/sig/snova/snova_snova_opt_16/snova_opt_16.c"
]==],
            ["mcpp_generated/w/g47/snova_oqs_0.c"] = [==[
#include "../../v/77.h"
#include "../../../liboqs-0.17.0/src/sig/snova/snova_snova_opt_16/snova_oqs.c"
]==],
            ["mcpp_generated/w/g48/snova_opt_16_0.c"] = [==[
#include "../../v/78.h"
#include "../../../liboqs-0.17.0/src/sig/snova/snova_snova_opt_16/snova_opt_16.c"
]==],
            ["mcpp_generated/w/g48/snova_oqs_0.c"] = [==[
#include "../../v/78.h"
#include "../../../liboqs-0.17.0/src/sig/snova/snova_snova_opt_16/snova_oqs.c"
]==],
            ["mcpp_generated/w/g49/algebra_0.c"] = [==[
#include "../../v/79.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/algebra.c"
]==],
            ["mcpp_generated/w/g49/api_0.c"] = [==[
#include "../../v/79.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/api.c"
]==],
            ["mcpp_generated/w/g49/basis_0.c"] = [==[
#include "../../v/79.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/basis.c"
]==],
            ["mcpp_generated/w/g49/biextension_0.c"] = [==[
#include "../../v/79.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/biextension.c"
]==],
            ["mcpp_generated/w/g49/common_0.c"] = [==[
#include "../../v/79.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/common.c"
]==],
            ["mcpp_generated/w/g49/dim2_0.c"] = [==[
#include "../../v/79.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/dim2.c"
]==],
            ["mcpp_generated/w/g49/dim2id2iso_0.c"] = [==[
#include "../../v/79.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/dim2id2iso.c"
]==],
            ["mcpp_generated/w/g49/dim4_0.c"] = [==[
#include "../../v/79.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/dim4.c"
]==],
            ["mcpp_generated/w/g49/ec_0.c"] = [==[
#include "../../v/79.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/ec.c"
]==],
            ["mcpp_generated/w/g49/encode_public_0.c"] = [==[
#include "../../v/79.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/encode_public.c"
]==],
            ["mcpp_generated/w/g49/encode_secret_0.c"] = [==[
#include "../../v/79.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/encode_secret.c"
]==],
            ["mcpp_generated/w/g49/finit_0.c"] = [==[
#include "../../v/79.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/finit.c"
]==],
            ["mcpp_generated/w/g49/fp2_0.c"] = [==[
#include "../../v/79.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common_ref/fp2.c"
]==],
            ["mcpp_generated/w/g49/fp_0.c"] = [==[
#include "../../v/79.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common_ref/fp.c"
]==],
            ["mcpp_generated/w/g49/gaussian_xgcd_0.c"] = [==[
#include "../../v/79.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/gaussian_xgcd.c"
]==],
            ["mcpp_generated/w/g49/gluing_0.c"] = [==[
#include "../../v/79.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/gluing.c"
]==],
            ["mcpp_generated/w/g49/hd_0.c"] = [==[
#include "../../v/79.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/hd.c"
]==],
            ["mcpp_generated/w/g49/id2iso_0.c"] = [==[
#include "../../v/79.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/id2iso.c"
]==],
            ["mcpp_generated/w/g49/ideal_0.c"] = [==[
#include "../../v/79.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/ideal.c"
]==],
            ["mcpp_generated/w/g49/integers_0.c"] = [==[
#include "../../v/79.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/integers.c"
]==],
            ["mcpp_generated/w/g49/isog_0.c"] = [==[
#include "../../v/79.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/isog.c"
]==],
            ["mcpp_generated/w/g49/keygen_0.c"] = [==[
#include "../../v/79.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/keygen.c"
]==],
            ["mcpp_generated/w/g49/lattice_0.c"] = [==[
#include "../../v/79.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/lattice.c"
]==],
            ["mcpp_generated/w/g49/lehmer_xgcd_0.c"] = [==[
#include "../../v/79.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/lehmer_xgcd.c"
]==],
            ["mcpp_generated/w/g49/lll_applications_0.c"] = [==[
#include "../../v/79.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/lll_applications.c"
]==],
            ["mcpp_generated/w/g49/lll_dim4_0.c"] = [==[
#include "../../v/79.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/lll_dim4.c"
]==],
            ["mcpp_generated/w/g49/lll_lg2_0.c"] = [==[
#include "../../v/79.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/lll_lg2.c"
]==],
            ["mcpp_generated/w/g49/mem_0.c"] = [==[
#include "../../v/79.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/mem.c"
]==],
            ["mcpp_generated/w/g49/modqx_0.c"] = [==[
#include "../../v/79.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/modqx.c"
]==],
            ["mcpp_generated/w/g49/mp_0.c"] = [==[
#include "../../v/79.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/mp.c"
]==],
            ["mcpp_generated/w/g49/normalize_0.c"] = [==[
#include "../../v/79.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/normalize.c"
]==],
            ["mcpp_generated/w/g49/prng_0.c"] = [==[
#include "../../v/79.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/prng.c"
]==],
            ["mcpp_generated/w/g49/protocol_0.c"] = [==[
#include "../../v/79.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/protocol.c"
]==],
            ["mcpp_generated/w/g49/qlapoty_0.c"] = [==[
#include "../../v/79.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/qlapoty.c"
]==],
            ["mcpp_generated/w/g49/sig_0.c"] = [==[
#include "../../v/79.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/sig.c"
]==],
            ["mcpp_generated/w/g49/sign_0.c"] = [==[
#include "../../v/79.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/sign.c"
]==],
            ["mcpp_generated/w/g49/splitting_0.c"] = [==[
#include "../../v/79.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/splitting.c"
]==],
            ["mcpp_generated/w/g49/sqisign_0.c"] = [==[
#include "../../v/79.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/sqisign.c"
]==],
            ["mcpp_generated/w/g49/stdorder_0.c"] = [==[
#include "../../v/79.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/stdorder.c"
]==],
            ["mcpp_generated/w/g49/theta_isogenies_0.c"] = [==[
#include "../../v/79.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/theta_isogenies.c"
]==],
            ["mcpp_generated/w/g49/theta_structure_0.c"] = [==[
#include "../../v/79.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/theta_structure.c"
]==],
            ["mcpp_generated/w/g49/verify_0.c"] = [==[
#include "../../v/79.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/verify.c"
]==],
            ["mcpp_generated/w/g5/code_0.c"] = [==[
#include "../../v/6.h"
#include "../../../liboqs-0.17.0/src/kem/hqc/pqc-hqc_hqc_common/code.c"
]==],
            ["mcpp_generated/w/g5/gf2x_0.c"] = [==[
#include "../../v/6.h"
#include "../../../liboqs-0.17.0/src/kem/hqc/pqc-hqc_hqc_ref_common/gf2x.c"
]==],
            ["mcpp_generated/w/g5/gf_0.c"] = [==[
#include "../../v/6.h"
#include "../../../liboqs-0.17.0/src/kem/hqc/pqc-hqc_hqc_ref_common/gf.c"
]==],
            ["mcpp_generated/w/g5/hqc-kem_0.c"] = [==[
#include "../../v/6.h"
#include "../../../liboqs-0.17.0/src/kem/hqc/pqc-hqc_hqc_common/hqc-kem.c"
]==],
            ["mcpp_generated/w/g5/hqc_0.c"] = [==[
#include "../../v/6.h"
#include "../../../liboqs-0.17.0/src/kem/hqc/pqc-hqc_hqc_ref_common/hqc.c"
]==],
            ["mcpp_generated/w/g5/oqs_glue_0.c"] = [==[
#include "../../v/6.h"
#include "../../../liboqs-0.17.0/src/kem/hqc/pqc-hqc_hqc_shims/oqs_glue.c"
]==],
            ["mcpp_generated/w/g5/parsing_0.c"] = [==[
#include "../../v/6.h"
#include "../../../liboqs-0.17.0/src/kem/hqc/pqc-hqc_hqc_ref_common/parsing.c"
]==],
            ["mcpp_generated/w/g5/reed_muller_0.c"] = [==[
#include "../../v/6.h"
#include "../../../liboqs-0.17.0/src/kem/hqc/pqc-hqc_hqc_ref_common/reed_muller.c"
]==],
            ["mcpp_generated/w/g5/reed_solomon_0.c"] = [==[
#include "../../v/6.h"
#include "../../../liboqs-0.17.0/src/kem/hqc/pqc-hqc_hqc_ref_common/reed_solomon.c"
]==],
            ["mcpp_generated/w/g5/symmetric_0.c"] = [==[
#include "../../v/6.h"
#include "../../../liboqs-0.17.0/src/kem/hqc/pqc-hqc_hqc_shims/symmetric.c"
]==],
            ["mcpp_generated/w/g5/vector_0.c"] = [==[
#include "../../v/6.h"
#include "../../../liboqs-0.17.0/src/kem/hqc/pqc-hqc_hqc_ref_common/vector.c"
]==],
            ["mcpp_generated/w/g50/algebra_0.c"] = [==[
#include "../../v/80.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/algebra.c"
]==],
            ["mcpp_generated/w/g50/api_0.c"] = [==[
#include "../../v/80.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/api.c"
]==],
            ["mcpp_generated/w/g50/basis_0.c"] = [==[
#include "../../v/80.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/basis.c"
]==],
            ["mcpp_generated/w/g50/biextension_0.c"] = [==[
#include "../../v/80.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/biextension.c"
]==],
            ["mcpp_generated/w/g50/common_0.c"] = [==[
#include "../../v/80.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/common.c"
]==],
            ["mcpp_generated/w/g50/dim2_0.c"] = [==[
#include "../../v/80.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/dim2.c"
]==],
            ["mcpp_generated/w/g50/dim2id2iso_0.c"] = [==[
#include "../../v/80.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/dim2id2iso.c"
]==],
            ["mcpp_generated/w/g50/dim4_0.c"] = [==[
#include "../../v/80.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/dim4.c"
]==],
            ["mcpp_generated/w/g50/ec_0.c"] = [==[
#include "../../v/80.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/ec.c"
]==],
            ["mcpp_generated/w/g50/encode_public_0.c"] = [==[
#include "../../v/80.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/encode_public.c"
]==],
            ["mcpp_generated/w/g50/encode_secret_0.c"] = [==[
#include "../../v/80.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/encode_secret.c"
]==],
            ["mcpp_generated/w/g50/finit_0.c"] = [==[
#include "../../v/80.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/finit.c"
]==],
            ["mcpp_generated/w/g50/fp2_0.c"] = [==[
#include "../../v/80.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common_ref/fp2.c"
]==],
            ["mcpp_generated/w/g50/fp_0.c"] = [==[
#include "../../v/80.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common_ref/fp.c"
]==],
            ["mcpp_generated/w/g50/gaussian_xgcd_0.c"] = [==[
#include "../../v/80.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/gaussian_xgcd.c"
]==],
            ["mcpp_generated/w/g50/gluing_0.c"] = [==[
#include "../../v/80.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/gluing.c"
]==],
            ["mcpp_generated/w/g50/hd_0.c"] = [==[
#include "../../v/80.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/hd.c"
]==],
            ["mcpp_generated/w/g50/id2iso_0.c"] = [==[
#include "../../v/80.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/id2iso.c"
]==],
            ["mcpp_generated/w/g50/ideal_0.c"] = [==[
#include "../../v/80.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/ideal.c"
]==],
            ["mcpp_generated/w/g50/integers_0.c"] = [==[
#include "../../v/80.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/integers.c"
]==],
            ["mcpp_generated/w/g50/isog_0.c"] = [==[
#include "../../v/80.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/isog.c"
]==],
            ["mcpp_generated/w/g50/keygen_0.c"] = [==[
#include "../../v/80.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/keygen.c"
]==],
            ["mcpp_generated/w/g50/lattice_0.c"] = [==[
#include "../../v/80.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/lattice.c"
]==],
            ["mcpp_generated/w/g50/lehmer_xgcd_0.c"] = [==[
#include "../../v/80.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/lehmer_xgcd.c"
]==],
            ["mcpp_generated/w/g50/lll_applications_0.c"] = [==[
#include "../../v/80.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/lll_applications.c"
]==],
            ["mcpp_generated/w/g50/lll_dim4_0.c"] = [==[
#include "../../v/80.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/lll_dim4.c"
]==],
            ["mcpp_generated/w/g50/lll_lg2_0.c"] = [==[
#include "../../v/80.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/lll_lg2.c"
]==],
            ["mcpp_generated/w/g50/mem_0.c"] = [==[
#include "../../v/80.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/mem.c"
]==],
            ["mcpp_generated/w/g50/modqx_0.c"] = [==[
#include "../../v/80.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/modqx.c"
]==],
            ["mcpp_generated/w/g50/mp_0.c"] = [==[
#include "../../v/80.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/mp.c"
]==],
            ["mcpp_generated/w/g50/normalize_0.c"] = [==[
#include "../../v/80.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/normalize.c"
]==],
            ["mcpp_generated/w/g50/prng_0.c"] = [==[
#include "../../v/80.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/prng.c"
]==],
            ["mcpp_generated/w/g50/protocol_0.c"] = [==[
#include "../../v/80.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/protocol.c"
]==],
            ["mcpp_generated/w/g50/qlapoty_0.c"] = [==[
#include "../../v/80.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/qlapoty.c"
]==],
            ["mcpp_generated/w/g50/sig_0.c"] = [==[
#include "../../v/80.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/sig.c"
]==],
            ["mcpp_generated/w/g50/sign_0.c"] = [==[
#include "../../v/80.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/sign.c"
]==],
            ["mcpp_generated/w/g50/splitting_0.c"] = [==[
#include "../../v/80.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/splitting.c"
]==],
            ["mcpp_generated/w/g50/sqisign_0.c"] = [==[
#include "../../v/80.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/sqisign.c"
]==],
            ["mcpp_generated/w/g50/stdorder_0.c"] = [==[
#include "../../v/80.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/stdorder.c"
]==],
            ["mcpp_generated/w/g50/theta_isogenies_0.c"] = [==[
#include "../../v/80.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/theta_isogenies.c"
]==],
            ["mcpp_generated/w/g50/theta_structure_0.c"] = [==[
#include "../../v/80.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/theta_structure.c"
]==],
            ["mcpp_generated/w/g50/verify_0.c"] = [==[
#include "../../v/80.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/verify.c"
]==],
            ["mcpp_generated/w/g51/algebra_0.c"] = [==[
#include "../../v/81.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/algebra.c"
]==],
            ["mcpp_generated/w/g51/api_0.c"] = [==[
#include "../../v/81.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/api.c"
]==],
            ["mcpp_generated/w/g51/basis_0.c"] = [==[
#include "../../v/81.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/basis.c"
]==],
            ["mcpp_generated/w/g51/biextension_0.c"] = [==[
#include "../../v/81.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/biextension.c"
]==],
            ["mcpp_generated/w/g51/common_0.c"] = [==[
#include "../../v/81.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/common.c"
]==],
            ["mcpp_generated/w/g51/dim2_0.c"] = [==[
#include "../../v/81.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/dim2.c"
]==],
            ["mcpp_generated/w/g51/dim2id2iso_0.c"] = [==[
#include "../../v/81.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/dim2id2iso.c"
]==],
            ["mcpp_generated/w/g51/dim4_0.c"] = [==[
#include "../../v/81.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/dim4.c"
]==],
            ["mcpp_generated/w/g51/ec_0.c"] = [==[
#include "../../v/81.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/ec.c"
]==],
            ["mcpp_generated/w/g51/encode_public_0.c"] = [==[
#include "../../v/81.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/encode_public.c"
]==],
            ["mcpp_generated/w/g51/encode_secret_0.c"] = [==[
#include "../../v/81.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/encode_secret.c"
]==],
            ["mcpp_generated/w/g51/finit_0.c"] = [==[
#include "../../v/81.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/finit.c"
]==],
            ["mcpp_generated/w/g51/fp2_0.c"] = [==[
#include "../../v/81.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common_ref/fp2.c"
]==],
            ["mcpp_generated/w/g51/fp_0.c"] = [==[
#include "../../v/81.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common_ref/fp.c"
]==],
            ["mcpp_generated/w/g51/gaussian_xgcd_0.c"] = [==[
#include "../../v/81.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/gaussian_xgcd.c"
]==],
            ["mcpp_generated/w/g51/gluing_0.c"] = [==[
#include "../../v/81.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/gluing.c"
]==],
            ["mcpp_generated/w/g51/hd_0.c"] = [==[
#include "../../v/81.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/hd.c"
]==],
            ["mcpp_generated/w/g51/id2iso_0.c"] = [==[
#include "../../v/81.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/id2iso.c"
]==],
            ["mcpp_generated/w/g51/ideal_0.c"] = [==[
#include "../../v/81.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/ideal.c"
]==],
            ["mcpp_generated/w/g51/integers_0.c"] = [==[
#include "../../v/81.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/integers.c"
]==],
            ["mcpp_generated/w/g51/isog_0.c"] = [==[
#include "../../v/81.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/isog.c"
]==],
            ["mcpp_generated/w/g51/keygen_0.c"] = [==[
#include "../../v/81.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/keygen.c"
]==],
            ["mcpp_generated/w/g51/lattice_0.c"] = [==[
#include "../../v/81.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/lattice.c"
]==],
            ["mcpp_generated/w/g51/lehmer_xgcd_0.c"] = [==[
#include "../../v/81.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/lehmer_xgcd.c"
]==],
            ["mcpp_generated/w/g51/lll_applications_0.c"] = [==[
#include "../../v/81.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/lll_applications.c"
]==],
            ["mcpp_generated/w/g51/lll_dim4_0.c"] = [==[
#include "../../v/81.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/lll_dim4.c"
]==],
            ["mcpp_generated/w/g51/lll_lg2_0.c"] = [==[
#include "../../v/81.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/lll_lg2.c"
]==],
            ["mcpp_generated/w/g51/mem_0.c"] = [==[
#include "../../v/81.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/mem.c"
]==],
            ["mcpp_generated/w/g51/modqx_0.c"] = [==[
#include "../../v/81.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/modqx.c"
]==],
            ["mcpp_generated/w/g51/mp_0.c"] = [==[
#include "../../v/81.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/mp.c"
]==],
            ["mcpp_generated/w/g51/normalize_0.c"] = [==[
#include "../../v/81.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/normalize.c"
]==],
            ["mcpp_generated/w/g51/prng_0.c"] = [==[
#include "../../v/81.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/prng.c"
]==],
            ["mcpp_generated/w/g51/protocol_0.c"] = [==[
#include "../../v/81.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/protocol.c"
]==],
            ["mcpp_generated/w/g51/qlapoty_0.c"] = [==[
#include "../../v/81.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/qlapoty.c"
]==],
            ["mcpp_generated/w/g51/sig_0.c"] = [==[
#include "../../v/81.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/sig.c"
]==],
            ["mcpp_generated/w/g51/sign_0.c"] = [==[
#include "../../v/81.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/sign.c"
]==],
            ["mcpp_generated/w/g51/splitting_0.c"] = [==[
#include "../../v/81.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/splitting.c"
]==],
            ["mcpp_generated/w/g51/sqisign_0.c"] = [==[
#include "../../v/81.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/sqisign.c"
]==],
            ["mcpp_generated/w/g51/stdorder_0.c"] = [==[
#include "../../v/81.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/stdorder.c"
]==],
            ["mcpp_generated/w/g51/theta_isogenies_0.c"] = [==[
#include "../../v/81.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/theta_isogenies.c"
]==],
            ["mcpp_generated/w/g51/theta_structure_0.c"] = [==[
#include "../../v/81.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/theta_structure.c"
]==],
            ["mcpp_generated/w/g51/verify_0.c"] = [==[
#include "../../v/81.h"
#include "../../../liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common/verify.c"
]==],
            ["mcpp_generated/w/g6/compress_0.c"] = [==[
#include "../../v/7.h"
#include "../../../liboqs-0.17.0/src/kem/ml_kem/mlkem-native_ml-kem-1024_ref/mlkem/src/compress.c"
]==],
            ["mcpp_generated/w/g6/debug_0.c"] = [==[
#include "../../v/7.h"
#include "../../../liboqs-0.17.0/src/kem/ml_kem/mlkem-native_ml-kem-1024_ref/mlkem/src/debug.c"
]==],
            ["mcpp_generated/w/g6/indcpa_0.c"] = [==[
#include "../../v/7.h"
#include "../../../liboqs-0.17.0/src/kem/ml_kem/mlkem-native_ml-kem-1024_ref/mlkem/src/indcpa.c"
]==],
            ["mcpp_generated/w/g6/kem_0.c"] = [==[
#include "../../v/7.h"
#include "../../../liboqs-0.17.0/src/kem/ml_kem/mlkem-native_ml-kem-1024_ref/mlkem/src/kem.c"
]==],
            ["mcpp_generated/w/g6/kem_glue_0.c"] = [==[
#include "../../v/7.h"
#include "../../../liboqs-0.17.0/src/kem/ml_kem/mlkem-native_ml-kem-1024_ref/integration/liboqs/kem_glue.c"
]==],
            ["mcpp_generated/w/g6/kem_ml_kem_1024_0.c"] = [==[
#include "../../v/7.h"
#include "../../../liboqs-0.17.0/src/kem/ml_kem/kem_ml_kem_1024.c"
]==],
            ["mcpp_generated/w/g6/poly_0.c"] = [==[
#include "../../v/7.h"
#include "../../../liboqs-0.17.0/src/kem/ml_kem/mlkem-native_ml-kem-1024_ref/mlkem/src/poly.c"
]==],
            ["mcpp_generated/w/g6/poly_k_0.c"] = [==[
#include "../../v/7.h"
#include "../../../liboqs-0.17.0/src/kem/ml_kem/mlkem-native_ml-kem-1024_ref/mlkem/src/poly_k.c"
]==],
            ["mcpp_generated/w/g6/sampling_0.c"] = [==[
#include "../../v/7.h"
#include "../../../liboqs-0.17.0/src/kem/ml_kem/mlkem-native_ml-kem-1024_ref/mlkem/src/sampling.c"
]==],
            ["mcpp_generated/w/g6/verify_0.c"] = [==[
#include "../../v/7.h"
#include "../../../liboqs-0.17.0/src/kem/ml_kem/mlkem-native_ml-kem-1024_ref/mlkem/src/verify.c"
]==],
            ["mcpp_generated/w/g7/compress_0.c"] = [==[
#include "../../v/8.h"
#include "../../../liboqs-0.17.0/src/kem/ml_kem/mlkem-native_ml-kem-512_ref/mlkem/src/compress.c"
]==],
            ["mcpp_generated/w/g7/debug_0.c"] = [==[
#include "../../v/8.h"
#include "../../../liboqs-0.17.0/src/kem/ml_kem/mlkem-native_ml-kem-512_ref/mlkem/src/debug.c"
]==],
            ["mcpp_generated/w/g7/indcpa_0.c"] = [==[
#include "../../v/8.h"
#include "../../../liboqs-0.17.0/src/kem/ml_kem/mlkem-native_ml-kem-512_ref/mlkem/src/indcpa.c"
]==],
            ["mcpp_generated/w/g7/kem_0.c"] = [==[
#include "../../v/8.h"
#include "../../../liboqs-0.17.0/src/kem/ml_kem/mlkem-native_ml-kem-512_ref/mlkem/src/kem.c"
]==],
            ["mcpp_generated/w/g7/kem_glue_0.c"] = [==[
#include "../../v/8.h"
#include "../../../liboqs-0.17.0/src/kem/ml_kem/mlkem-native_ml-kem-512_ref/integration/liboqs/kem_glue.c"
]==],
            ["mcpp_generated/w/g7/kem_ml_kem_512_0.c"] = [==[
#include "../../v/8.h"
#include "../../../liboqs-0.17.0/src/kem/ml_kem/kem_ml_kem_512.c"
]==],
            ["mcpp_generated/w/g7/poly_0.c"] = [==[
#include "../../v/8.h"
#include "../../../liboqs-0.17.0/src/kem/ml_kem/mlkem-native_ml-kem-512_ref/mlkem/src/poly.c"
]==],
            ["mcpp_generated/w/g7/poly_k_0.c"] = [==[
#include "../../v/8.h"
#include "../../../liboqs-0.17.0/src/kem/ml_kem/mlkem-native_ml-kem-512_ref/mlkem/src/poly_k.c"
]==],
            ["mcpp_generated/w/g7/sampling_0.c"] = [==[
#include "../../v/8.h"
#include "../../../liboqs-0.17.0/src/kem/ml_kem/mlkem-native_ml-kem-512_ref/mlkem/src/sampling.c"
]==],
            ["mcpp_generated/w/g7/verify_0.c"] = [==[
#include "../../v/8.h"
#include "../../../liboqs-0.17.0/src/kem/ml_kem/mlkem-native_ml-kem-512_ref/mlkem/src/verify.c"
]==],
            ["mcpp_generated/w/g8/compress_0.c"] = [==[
#include "../../v/9.h"
#include "../../../liboqs-0.17.0/src/kem/ml_kem/mlkem-native_ml-kem-768_ref/mlkem/src/compress.c"
]==],
            ["mcpp_generated/w/g8/debug_0.c"] = [==[
#include "../../v/9.h"
#include "../../../liboqs-0.17.0/src/kem/ml_kem/mlkem-native_ml-kem-768_ref/mlkem/src/debug.c"
]==],
            ["mcpp_generated/w/g8/indcpa_0.c"] = [==[
#include "../../v/9.h"
#include "../../../liboqs-0.17.0/src/kem/ml_kem/mlkem-native_ml-kem-768_ref/mlkem/src/indcpa.c"
]==],
            ["mcpp_generated/w/g8/kem_0.c"] = [==[
#include "../../v/9.h"
#include "../../../liboqs-0.17.0/src/kem/ml_kem/mlkem-native_ml-kem-768_ref/mlkem/src/kem.c"
]==],
            ["mcpp_generated/w/g8/kem_glue_0.c"] = [==[
#include "../../v/9.h"
#include "../../../liboqs-0.17.0/src/kem/ml_kem/mlkem-native_ml-kem-768_ref/integration/liboqs/kem_glue.c"
]==],
            ["mcpp_generated/w/g8/kem_ml_kem_768_0.c"] = [==[
#include "../../v/9.h"
#include "../../../liboqs-0.17.0/src/kem/ml_kem/kem_ml_kem_768.c"
]==],
            ["mcpp_generated/w/g8/poly_0.c"] = [==[
#include "../../v/9.h"
#include "../../../liboqs-0.17.0/src/kem/ml_kem/mlkem-native_ml-kem-768_ref/mlkem/src/poly.c"
]==],
            ["mcpp_generated/w/g8/poly_k_0.c"] = [==[
#include "../../v/9.h"
#include "../../../liboqs-0.17.0/src/kem/ml_kem/mlkem-native_ml-kem-768_ref/mlkem/src/poly_k.c"
]==],
            ["mcpp_generated/w/g8/sampling_0.c"] = [==[
#include "../../v/9.h"
#include "../../../liboqs-0.17.0/src/kem/ml_kem/mlkem-native_ml-kem-768_ref/mlkem/src/sampling.c"
]==],
            ["mcpp_generated/w/g8/verify_0.c"] = [==[
#include "../../v/9.h"
#include "../../../liboqs-0.17.0/src/kem/ml_kem/mlkem-native_ml-kem-768_ref/mlkem/src/verify.c"
]==],
            ["mcpp_generated/w/g9/ct_0.c"] = [==[
#include "../../v/10.h"
#include "../../../liboqs-0.17.0/src/sig/ml_dsa/mldsa-native_ml-dsa-44_ref/mldsa/src/ct.c"
]==],
            ["mcpp_generated/w/g9/debug_0.c"] = [==[
#include "../../v/10.h"
#include "../../../liboqs-0.17.0/src/sig/ml_dsa/mldsa-native_ml-dsa-44_ref/mldsa/src/debug.c"
]==],
            ["mcpp_generated/w/g9/packing_0.c"] = [==[
#include "../../v/10.h"
#include "../../../liboqs-0.17.0/src/sig/ml_dsa/mldsa-native_ml-dsa-44_ref/mldsa/src/packing.c"
]==],
            ["mcpp_generated/w/g9/poly_0.c"] = [==[
#include "../../v/10.h"
#include "../../../liboqs-0.17.0/src/sig/ml_dsa/mldsa-native_ml-dsa-44_ref/mldsa/src/poly.c"
]==],
            ["mcpp_generated/w/g9/poly_kl_0.c"] = [==[
#include "../../v/10.h"
#include "../../../liboqs-0.17.0/src/sig/ml_dsa/mldsa-native_ml-dsa-44_ref/mldsa/src/poly_kl.c"
]==],
            ["mcpp_generated/w/g9/polyvec_0.c"] = [==[
#include "../../v/10.h"
#include "../../../liboqs-0.17.0/src/sig/ml_dsa/mldsa-native_ml-dsa-44_ref/mldsa/src/polyvec.c"
]==],
            ["mcpp_generated/w/g9/polyvec_lazy_0.c"] = [==[
#include "../../v/10.h"
#include "../../../liboqs-0.17.0/src/sig/ml_dsa/mldsa-native_ml-dsa-44_ref/mldsa/src/polyvec_lazy.c"
]==],
            ["mcpp_generated/w/g9/sig_glue_0.c"] = [==[
#include "../../v/10.h"
#include "../../../liboqs-0.17.0/src/sig/ml_dsa/mldsa-native_ml-dsa-44_ref/integration/liboqs/sig_glue.c"
]==],
            ["mcpp_generated/w/g9/sig_ml_dsa_44_0.c"] = [==[
#include "../../v/10.h"
#include "../../../liboqs-0.17.0/src/sig/ml_dsa/sig_ml_dsa_44.c"
]==],
            ["mcpp_generated/w/g9/sign_0.c"] = [==[
#include "../../v/10.h"
#include "../../../liboqs-0.17.0/src/sig/ml_dsa/mldsa-native_ml-dsa-44_ref/mldsa/src/sign.c"
]==],
        },
        cflags          = { "-DNDEBUG" },
        sources         = {
            "liboqs-0.17.0/src/kem/frodokem/external/efrodo/efrodo1344aes.c",
            "liboqs-0.17.0/src/kem/frodokem/external/efrodo/efrodo1344shake.c",
            "liboqs-0.17.0/src/kem/frodokem/external/efrodo/efrodo640aes.c",
            "liboqs-0.17.0/src/kem/frodokem/external/efrodo/efrodo640shake.c",
            "liboqs-0.17.0/src/kem/frodokem/external/efrodo/efrodo976aes.c",
            "liboqs-0.17.0/src/kem/frodokem/external/efrodo/efrodo976shake.c",
            "liboqs-0.17.0/src/kem/frodokem/external/frodo/frodo1344aes.c",
            "liboqs-0.17.0/src/kem/frodokem/external/frodo/frodo1344shake.c",
            "liboqs-0.17.0/src/kem/frodokem/external/frodo/frodo640aes.c",
            "liboqs-0.17.0/src/kem/frodokem/external/frodo/frodo640shake.c",
            "liboqs-0.17.0/src/kem/frodokem/external/frodo/frodo976aes.c",
            "liboqs-0.17.0/src/kem/frodokem/external/frodo/frodo976shake.c",
            "liboqs-0.17.0/src/kem/frodokem/*.c",
            "liboqs-0.17.0/src/kem/hqc/kem_hqc_1.c",
            "liboqs-0.17.0/src/kem/hqc/kem_hqc_3.c",
            "liboqs-0.17.0/src/kem/hqc/kem_hqc_5.c",
            "liboqs-0.17.0/src/kem/kem.c",
            "liboqs-0.17.0/src/sig/sig.c",
            "liboqs-0.17.0/src/sig_stfl/sig_stfl.c",
            "liboqs-0.17.0/src/kem/kyber/kem_kyber_1024.c",
            "liboqs-0.17.0/src/kem/kyber/pqcrystals-kyber_kyber1024_ref/*.c",
            "liboqs-0.17.0/src/kem/kyber/kem_kyber_512.c",
            "liboqs-0.17.0/src/kem/kyber/pqcrystals-kyber_kyber512_ref/*.c",
            "liboqs-0.17.0/src/kem/kyber/kem_kyber_768.c",
            "liboqs-0.17.0/src/kem/kyber/pqcrystals-kyber_kyber768_ref/*.c",
            "liboqs-0.17.0/src/kem/ntru/kem_ntru_hps2048509.c",
            "liboqs-0.17.0/src/kem/ntru/pqclean_ntruhps2048509_clean/*.c",
            "liboqs-0.17.0/src/kem/ntru/kem_ntru_hps2048677.c",
            "liboqs-0.17.0/src/kem/ntru/pqclean_ntruhps2048677_clean/*.c",
            "liboqs-0.17.0/src/kem/ntru/kem_ntru_hps40961229.c",
            "liboqs-0.17.0/src/kem/ntru/pqclean_ntruhps40961229_clean/*.c",
            "liboqs-0.17.0/src/kem/ntru/kem_ntru_hps4096821.c",
            "liboqs-0.17.0/src/kem/ntru/pqclean_ntruhps4096821_clean/*.c",
            "liboqs-0.17.0/src/kem/ntru/kem_ntru_hrss1373.c",
            "liboqs-0.17.0/src/kem/ntru/pqclean_ntruhrss1373_clean/*.c",
            "liboqs-0.17.0/src/kem/ntru/kem_ntru_hrss701.c",
            "liboqs-0.17.0/src/kem/ntru/pqclean_ntruhrss701_clean/*.c",
            "liboqs-0.17.0/src/kem/ntruprime/kem_ntruprime_sntrup761.c",
            "liboqs-0.17.0/src/kem/ntruprime/sntrup761_openssh/sntrup761.c",
            "liboqs-0.17.0/src/sig/cross/sig_cross_rsdp_128_balanced.c",
            "liboqs-0.17.0/src/sig/cross/upcross_cross-rsdp-128-balanced_clean/*.c",
            "liboqs-0.17.0/src/sig/cross/sig_cross_rsdp_128_fast.c",
            "liboqs-0.17.0/src/sig/cross/upcross_cross-rsdp-128-fast_clean/*.c",
            "liboqs-0.17.0/src/sig/cross/sig_cross_rsdp_128_small.c",
            "liboqs-0.17.0/src/sig/cross/upcross_cross-rsdp-128-small_clean/*.c",
            "liboqs-0.17.0/src/sig/cross/sig_cross_rsdp_192_balanced.c",
            "liboqs-0.17.0/src/sig/cross/upcross_cross-rsdp-192-balanced_clean/*.c",
            "liboqs-0.17.0/src/sig/cross/sig_cross_rsdp_192_fast.c",
            "liboqs-0.17.0/src/sig/cross/upcross_cross-rsdp-192-fast_clean/*.c",
            "liboqs-0.17.0/src/sig/cross/sig_cross_rsdp_192_small.c",
            "liboqs-0.17.0/src/sig/cross/upcross_cross-rsdp-192-small_clean/*.c",
            "liboqs-0.17.0/src/sig/cross/sig_cross_rsdp_256_balanced.c",
            "liboqs-0.17.0/src/sig/cross/upcross_cross-rsdp-256-balanced_clean/*.c",
            "liboqs-0.17.0/src/sig/cross/sig_cross_rsdp_256_fast.c",
            "liboqs-0.17.0/src/sig/cross/upcross_cross-rsdp-256-fast_clean/*.c",
            "liboqs-0.17.0/src/sig/cross/sig_cross_rsdp_256_small.c",
            "liboqs-0.17.0/src/sig/cross/upcross_cross-rsdp-256-small_clean/*.c",
            "liboqs-0.17.0/src/sig/cross/sig_cross_rsdpg_128_balanced.c",
            "liboqs-0.17.0/src/sig/cross/upcross_cross-rsdpg-128-balanced_clean/*.c",
            "liboqs-0.17.0/src/sig/cross/sig_cross_rsdpg_128_fast.c",
            "liboqs-0.17.0/src/sig/cross/upcross_cross-rsdpg-128-fast_clean/*.c",
            "liboqs-0.17.0/src/sig/cross/sig_cross_rsdpg_128_small.c",
            "liboqs-0.17.0/src/sig/cross/upcross_cross-rsdpg-128-small_clean/*.c",
            "liboqs-0.17.0/src/sig/cross/sig_cross_rsdpg_192_balanced.c",
            "liboqs-0.17.0/src/sig/cross/upcross_cross-rsdpg-192-balanced_clean/*.c",
            "liboqs-0.17.0/src/sig/cross/sig_cross_rsdpg_192_fast.c",
            "liboqs-0.17.0/src/sig/cross/upcross_cross-rsdpg-192-fast_clean/*.c",
            "liboqs-0.17.0/src/sig/cross/sig_cross_rsdpg_192_small.c",
            "liboqs-0.17.0/src/sig/cross/upcross_cross-rsdpg-192-small_clean/*.c",
            "liboqs-0.17.0/src/sig/cross/sig_cross_rsdpg_256_balanced.c",
            "liboqs-0.17.0/src/sig/cross/upcross_cross-rsdpg-256-balanced_clean/*.c",
            "liboqs-0.17.0/src/sig/cross/sig_cross_rsdpg_256_fast.c",
            "liboqs-0.17.0/src/sig/cross/upcross_cross-rsdpg-256-fast_clean/*.c",
            "liboqs-0.17.0/src/sig/cross/sig_cross_rsdpg_256_small.c",
            "liboqs-0.17.0/src/sig/cross/upcross_cross-rsdpg-256-small_clean/*.c",
            "liboqs-0.17.0/src/sig/faest/faest-ref_faest-128f_ref/*.c",
            "liboqs-0.17.0/src/sig/faest/sig_faest_128f.c",
            "liboqs-0.17.0/src/sig/faest/faest-ref_faest-128s_ref/*.c",
            "liboqs-0.17.0/src/sig/faest/sig_faest_128s.c",
            "liboqs-0.17.0/src/sig/faest/faest-ref_faest-192f_ref/*.c",
            "liboqs-0.17.0/src/sig/faest/sig_faest_192f.c",
            "liboqs-0.17.0/src/sig/faest/faest-ref_faest-192s_ref/*.c",
            "liboqs-0.17.0/src/sig/faest/sig_faest_192s.c",
            "liboqs-0.17.0/src/sig/faest/faest-ref_faest-256f_ref/*.c",
            "liboqs-0.17.0/src/sig/faest/sig_faest_256f.c",
            "liboqs-0.17.0/src/sig/faest/faest-ref_faest-256s_ref/*.c",
            "liboqs-0.17.0/src/sig/faest/sig_faest_256s.c",
            "liboqs-0.17.0/src/sig/faest/faest-ref_faest-em-128f_ref/*.c",
            "liboqs-0.17.0/src/sig/faest/sig_faest_em_128f.c",
            "liboqs-0.17.0/src/sig/faest/faest-ref_faest-em-128s_ref/*.c",
            "liboqs-0.17.0/src/sig/faest/sig_faest_em_128s.c",
            "liboqs-0.17.0/src/sig/faest/faest-ref_faest-em-192f_ref/*.c",
            "liboqs-0.17.0/src/sig/faest/sig_faest_em_192f.c",
            "liboqs-0.17.0/src/sig/faest/faest-ref_faest-em-192s_ref/*.c",
            "liboqs-0.17.0/src/sig/faest/sig_faest_em_192s.c",
            "liboqs-0.17.0/src/sig/faest/faest-ref_faest-em-256f_ref/*.c",
            "liboqs-0.17.0/src/sig/faest/sig_faest_em_256f.c",
            "liboqs-0.17.0/src/sig/faest/faest-ref_faest-em-256s_ref/*.c",
            "liboqs-0.17.0/src/sig/faest/sig_faest_em_256s.c",
            "liboqs-0.17.0/src/sig/faest/faest-ref_faest_common/*.c",
            "liboqs-0.17.0/src/sig/falcon/pqclean_falcon-1024_clean/*.c",
            "liboqs-0.17.0/src/sig/falcon/sig_falcon_1024.c",
            "liboqs-0.17.0/src/sig/falcon/pqclean_falcon-512_clean/*.c",
            "liboqs-0.17.0/src/sig/falcon/sig_falcon_512.c",
            "liboqs-0.17.0/src/sig/falcon/pqclean_falcon-padded-1024_clean/*.c",
            "liboqs-0.17.0/src/sig/falcon/sig_falcon_padded_1024.c",
            "liboqs-0.17.0/src/sig/falcon/pqclean_falcon-padded-512_clean/*.c",
            "liboqs-0.17.0/src/sig/falcon/sig_falcon_padded_512.c",
            "liboqs-0.17.0/src/sig/mayo/pqmayo_mayo-1_opt/*.c",
            "liboqs-0.17.0/src/sig/mayo/sig_mayo_1.c",
            "liboqs-0.17.0/src/sig/mayo/pqmayo_mayo-2_opt/*.c",
            "liboqs-0.17.0/src/sig/mayo/sig_mayo_2.c",
            "liboqs-0.17.0/src/sig/mayo/pqmayo_mayo-3_opt/*.c",
            "liboqs-0.17.0/src/sig/mayo/sig_mayo_3.c",
            "liboqs-0.17.0/src/sig/mayo/pqmayo_mayo-5_opt/*.c",
            "liboqs-0.17.0/src/sig/mayo/sig_mayo_5.c",
            "liboqs-0.17.0/src/sig/ml_dsa/sig_ml_dsa_44_extmu.c",
            "liboqs-0.17.0/src/sig/ml_dsa/sig_ml_dsa_65_extmu.c",
            "liboqs-0.17.0/src/sig/ml_dsa/sig_ml_dsa_87_extmu.c",
            "liboqs-0.17.0/src/sig/mqom/sig_mqom_mqom3_cat1_gf16_fast_ct.c",
            "liboqs-0.17.0/src/sig/mqom/sig_mqom_mqom3_cat1_gf16_fast_ot.c",
            "liboqs-0.17.0/src/sig/mqom/sig_mqom_mqom3_cat1_gf16_short_ct.c",
            "liboqs-0.17.0/src/sig/mqom/sig_mqom_mqom3_cat1_gf16_short_ot.c",
            "liboqs-0.17.0/src/sig/mqom/sig_mqom_mqom3_cat1_gf2_shorter_ct.c",
            "liboqs-0.17.0/src/sig/mqom/sig_mqom_mqom3_cat1_gf2_shorter_ot.c",
            "liboqs-0.17.0/src/sig/mqom/sig_mqom_mqom3_cat3_gf16_fast_ct.c",
            "liboqs-0.17.0/src/sig/mqom/sig_mqom_mqom3_cat3_gf16_fast_ot.c",
            "liboqs-0.17.0/src/sig/mqom/sig_mqom_mqom3_cat3_gf16_short_ct.c",
            "liboqs-0.17.0/src/sig/mqom/sig_mqom_mqom3_cat3_gf16_short_ot.c",
            "liboqs-0.17.0/src/sig/mqom/sig_mqom_mqom3_cat3_gf2_shorter_ct.c",
            "liboqs-0.17.0/src/sig/mqom/sig_mqom_mqom3_cat3_gf2_shorter_ot.c",
            "liboqs-0.17.0/src/sig/mqom/sig_mqom_mqom3_cat5_gf16_fast_ct.c",
            "liboqs-0.17.0/src/sig/mqom/sig_mqom_mqom3_cat5_gf16_fast_ot.c",
            "liboqs-0.17.0/src/sig/mqom/sig_mqom_mqom3_cat5_gf16_short_ct.c",
            "liboqs-0.17.0/src/sig/mqom/sig_mqom_mqom3_cat5_gf16_short_ot.c",
            "liboqs-0.17.0/src/sig/mqom/sig_mqom_mqom3_cat5_gf2_shorter_ct.c",
            "liboqs-0.17.0/src/sig/mqom/sig_mqom_mqom3_cat5_gf2_shorter_ot.c",
            "liboqs-0.17.0/src/sig/slh_dsa/slh_dsa_c/*.c",
            "liboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_224/*.c",
            "liboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_256/*.c",
            "liboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_384/*.c",
            "liboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_512/*.c",
            "liboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_512_224/*.c",
            "liboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_512_256/*.c",
            "liboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_224/*.c",
            "liboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_256/*.c",
            "liboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_384/*.c",
            "liboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_512/*.c",
            "liboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_shake_128/*.c",
            "liboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_shake_256/*.c",
            "liboqs-0.17.0/src/sig/slh_dsa/wrappers/pure/*.c",
            "liboqs-0.17.0/src/sig/snova/sig_snova_SNOVA_III_B.c",
            "liboqs-0.17.0/src/sig/snova/sig_snova_SNOVA_III_B_AES.c",
            "liboqs-0.17.0/src/sig/snova/sig_snova_SNOVA_III_K.c",
            "liboqs-0.17.0/src/sig/snova/sig_snova_SNOVA_III_K_AES.c",
            "liboqs-0.17.0/src/sig/snova/sig_snova_SNOVA_III_S.c",
            "liboqs-0.17.0/src/sig/snova/sig_snova_SNOVA_III_S_AES.c",
            "liboqs-0.17.0/src/sig/snova/sig_snova_SNOVA_I_B.c",
            "liboqs-0.17.0/src/sig/snova/sig_snova_SNOVA_I_B_AES.c",
            "liboqs-0.17.0/src/sig/snova/sig_snova_SNOVA_I_K.c",
            "liboqs-0.17.0/src/sig/snova/sig_snova_SNOVA_I_K_AES.c",
            "liboqs-0.17.0/src/sig/snova/sig_snova_SNOVA_I_S.c",
            "liboqs-0.17.0/src/sig/snova/sig_snova_SNOVA_I_S_AES.c",
            "liboqs-0.17.0/src/sig/snova/sig_snova_SNOVA_V_B.c",
            "liboqs-0.17.0/src/sig/snova/sig_snova_SNOVA_V_B_AES.c",
            "liboqs-0.17.0/src/sig/snova/sig_snova_SNOVA_V_K.c",
            "liboqs-0.17.0/src/sig/snova/sig_snova_SNOVA_V_K_AES.c",
            "liboqs-0.17.0/src/sig/snova/sig_snova_SNOVA_V_S.c",
            "liboqs-0.17.0/src/sig/snova/sig_snova_SNOVA_V_S_AES.c",
            "liboqs-0.17.0/src/sig/sqisign/sig_sqisign_p324_3.c",
            "liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common_p324_3/*.c",
            "liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_p324_3_ref/fp_p324_3.c",
            "liboqs-0.17.0/src/sig/sqisign/sig_sqisign_p500_27.c",
            "liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common_p500_27/*.c",
            "liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_p500_27_ref/fp_p500_27.c",
            "liboqs-0.17.0/src/sig/sqisign/sig_sqisign_p664_17.c",
            "liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common_p664_17/*.c",
            "liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_p664_17_ref/fp_p664_17.c",
            "liboqs-0.17.0/src/sig/uov/pqov_ov_III_pkc_ref/*.c",
            "liboqs-0.17.0/src/sig/uov/sig_uov_ov_III_pkc.c",
            "liboqs-0.17.0/src/sig/uov/pqov_ov_III_pkc_skc_ref/*.c",
            "liboqs-0.17.0/src/sig/uov/sig_uov_ov_III_pkc_skc.c",
            "liboqs-0.17.0/src/sig/uov/pqov_ov_III_ref/*.c",
            "liboqs-0.17.0/src/sig/uov/sig_uov_ov_III.c",
            "liboqs-0.17.0/src/sig/uov/pqov_ov_Ip_pkc_ref/*.c",
            "liboqs-0.17.0/src/sig/uov/sig_uov_ov_Ip_pkc.c",
            "liboqs-0.17.0/src/sig/uov/pqov_ov_Ip_pkc_skc_ref/*.c",
            "liboqs-0.17.0/src/sig/uov/sig_uov_ov_Ip_pkc_skc.c",
            "liboqs-0.17.0/src/sig/uov/pqov_ov_Ip_ref/*.c",
            "liboqs-0.17.0/src/sig/uov/sig_uov_ov_Ip.c",
            "liboqs-0.17.0/src/sig/uov/pqov_ov_Is_pkc_ref/*.c",
            "liboqs-0.17.0/src/sig/uov/sig_uov_ov_Is_pkc.c",
            "liboqs-0.17.0/src/sig/uov/pqov_ov_Is_pkc_skc_ref/*.c",
            "liboqs-0.17.0/src/sig/uov/sig_uov_ov_Is_pkc_skc.c",
            "liboqs-0.17.0/src/sig/uov/pqov_ov_Is_ref/*.c",
            "liboqs-0.17.0/src/sig/uov/sig_uov_ov_Is.c",
            "liboqs-0.17.0/src/sig/uov/pqov_ov_V_pkc_ref/*.c",
            "liboqs-0.17.0/src/sig/uov/sig_uov_ov_V_pkc.c",
            "liboqs-0.17.0/src/sig/uov/pqov_ov_V_pkc_skc_ref/*.c",
            "liboqs-0.17.0/src/sig/uov/sig_uov_ov_V_pkc_skc.c",
            "liboqs-0.17.0/src/sig/uov/pqov_ov_V_ref/*.c",
            "liboqs-0.17.0/src/sig/uov/sig_uov_ov_V.c",
            "mcpp_generated/w/g0/*.c",
            "mcpp_generated/w/g1/*.c",
            "mcpp_generated/w/g3/*.c",
            "mcpp_generated/w/g4/*.c",
            "mcpp_generated/w/g5/*.c",
            "mcpp_generated/w/g6/*.c",
            "mcpp_generated/w/g7/*.c",
            "mcpp_generated/w/g8/*.c",
            "mcpp_generated/w/g9/*.c",
            "mcpp_generated/w/g10/*.c",
            "mcpp_generated/w/g11/*.c",
            "mcpp_generated/w/g12/*.c",
            "mcpp_generated/w/g13/*.c",
            "mcpp_generated/w/g14/*.c",
            "mcpp_generated/w/g15/*.c",
            "mcpp_generated/w/g16/*.c",
            "mcpp_generated/w/g17/*.c",
            "mcpp_generated/w/g18/*.c",
            "mcpp_generated/w/g19/*.c",
            "mcpp_generated/w/g20/*.c",
            "mcpp_generated/w/g21/*.c",
            "mcpp_generated/w/g22/*.c",
            "mcpp_generated/w/g23/*.c",
            "mcpp_generated/w/g24/*.c",
            "mcpp_generated/w/g25/*.c",
            "mcpp_generated/w/g26/*.c",
            "mcpp_generated/w/g27/*.c",
            "mcpp_generated/w/g28/*.c",
            "mcpp_generated/w/g29/*.c",
            "mcpp_generated/w/g30/*.c",
            "mcpp_generated/w/g31/*.c",
            "mcpp_generated/w/g32/*.c",
            "mcpp_generated/w/g33/*.c",
            "mcpp_generated/w/g34/*.c",
            "mcpp_generated/w/g35/*.c",
            "mcpp_generated/w/g36/*.c",
            "mcpp_generated/w/g37/*.c",
            "mcpp_generated/w/g38/*.c",
            "mcpp_generated/w/g39/*.c",
            "mcpp_generated/w/g40/*.c",
            "mcpp_generated/w/g41/*.c",
            "mcpp_generated/w/g42/*.c",
            "mcpp_generated/w/g43/*.c",
            "mcpp_generated/w/g44/*.c",
            "mcpp_generated/w/g45/*.c",
            "mcpp_generated/w/g46/*.c",
            "mcpp_generated/w/g47/*.c",
            "mcpp_generated/w/g48/*.c",
            "mcpp_generated/w/g49/*.c",
            "mcpp_generated/w/g50/*.c",
            "mcpp_generated/w/g51/*.c",
        },
        flags           = {
            { glob = "liboqs-0.17.0/src/kem/hqc/kem_hqc_1.c", cflags = { "-Iliboqs-0.17.0/src/kem/hqc/pqc-hqc_hqc-1_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/kem/hqc/pqc-hqc_hqc_shims", "-Iliboqs-0.17.0/src/kem/hqc/pqc-hqc_hqc_common", "-Iliboqs-0.17.0/src/kem/hqc/pqc-hqc_hqc_ref_common", "-DHQC_PARAMETER_SET=1", "-DHQC_NAMESPACE_PREFIX=PQCHQC_HQC1_C" } },
            { glob = "liboqs-0.17.0/src/kem/hqc/kem_hqc_3.c", cflags = { "-Iliboqs-0.17.0/src/kem/hqc/pqc-hqc_hqc-3_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/kem/hqc/pqc-hqc_hqc_shims", "-Iliboqs-0.17.0/src/kem/hqc/pqc-hqc_hqc_common", "-Iliboqs-0.17.0/src/kem/hqc/pqc-hqc_hqc_ref_common", "-DHQC_PARAMETER_SET=3", "-DHQC_NAMESPACE_PREFIX=PQCHQC_HQC3_C" } },
            { glob = "liboqs-0.17.0/src/kem/hqc/kem_hqc_5.c", cflags = { "-Iliboqs-0.17.0/src/kem/hqc/pqc-hqc_hqc-5_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/kem/hqc/pqc-hqc_hqc_shims", "-Iliboqs-0.17.0/src/kem/hqc/pqc-hqc_hqc_common", "-Iliboqs-0.17.0/src/kem/hqc/pqc-hqc_hqc_ref_common", "-DHQC_PARAMETER_SET=5", "-DHQC_NAMESPACE_PREFIX=PQCHQC_HQC5_C" } },
            { glob = "liboqs-0.17.0/src/kem/kem.c", cflags = { "-Iliboqs-0.17.0/src" } },
            { glob = "liboqs-0.17.0/src/sig/sig.c", cflags = { "-Iliboqs-0.17.0/src" } },
            { glob = "liboqs-0.17.0/src/sig_stfl/sig_stfl.c", cflags = { "-Iliboqs-0.17.0/src" } },
            { glob = "liboqs-0.17.0/src/kem/kyber/kem_kyber_1024.c", cflags = { "-Iliboqs-0.17.0/src/kem/kyber/pqcrystals-kyber_kyber1024_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-DKYBER_K=4" } },
            { glob = "liboqs-0.17.0/src/kem/kyber/pqcrystals-kyber_kyber1024_ref/*.c", cflags = { "-Iliboqs-0.17.0/src/kem/kyber/pqcrystals-kyber_kyber1024_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-DKYBER_K=4" } },
            { glob = "liboqs-0.17.0/src/kem/kyber/kem_kyber_512.c", cflags = { "-Iliboqs-0.17.0/src/kem/kyber/pqcrystals-kyber_kyber512_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-DKYBER_K=2" } },
            { glob = "liboqs-0.17.0/src/kem/kyber/pqcrystals-kyber_kyber512_ref/*.c", cflags = { "-Iliboqs-0.17.0/src/kem/kyber/pqcrystals-kyber_kyber512_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-DKYBER_K=2" } },
            { glob = "liboqs-0.17.0/src/kem/kyber/kem_kyber_768.c", cflags = { "-Iliboqs-0.17.0/src/kem/kyber/pqcrystals-kyber_kyber768_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-DKYBER_K=3" } },
            { glob = "liboqs-0.17.0/src/kem/kyber/pqcrystals-kyber_kyber768_ref/*.c", cflags = { "-Iliboqs-0.17.0/src/kem/kyber/pqcrystals-kyber_kyber768_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-DKYBER_K=3" } },
            { glob = "liboqs-0.17.0/src/kem/ntru/kem_ntru_hps2048509.c", cflags = { "-Iliboqs-0.17.0/src/kem/ntru/pqclean_ntruhps2048509_clean", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "liboqs-0.17.0/src/kem/ntru/pqclean_ntruhps2048509_clean/*.c", cflags = { "-Iliboqs-0.17.0/src/kem/ntru/pqclean_ntruhps2048509_clean", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "liboqs-0.17.0/src/kem/ntru/kem_ntru_hps2048677.c", cflags = { "-Iliboqs-0.17.0/src/kem/ntru/pqclean_ntruhps2048677_clean", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "liboqs-0.17.0/src/kem/ntru/pqclean_ntruhps2048677_clean/*.c", cflags = { "-Iliboqs-0.17.0/src/kem/ntru/pqclean_ntruhps2048677_clean", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "liboqs-0.17.0/src/kem/ntru/kem_ntru_hps40961229.c", cflags = { "-Iliboqs-0.17.0/src/kem/ntru/pqclean_ntruhps40961229_clean", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "liboqs-0.17.0/src/kem/ntru/pqclean_ntruhps40961229_clean/*.c", cflags = { "-Iliboqs-0.17.0/src/kem/ntru/pqclean_ntruhps40961229_clean", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "liboqs-0.17.0/src/kem/ntru/kem_ntru_hps4096821.c", cflags = { "-Iliboqs-0.17.0/src/kem/ntru/pqclean_ntruhps4096821_clean", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "liboqs-0.17.0/src/kem/ntru/pqclean_ntruhps4096821_clean/*.c", cflags = { "-Iliboqs-0.17.0/src/kem/ntru/pqclean_ntruhps4096821_clean", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "liboqs-0.17.0/src/kem/ntru/kem_ntru_hrss1373.c", cflags = { "-Iliboqs-0.17.0/src/kem/ntru/pqclean_ntruhrss1373_clean", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "liboqs-0.17.0/src/kem/ntru/pqclean_ntruhrss1373_clean/*.c", cflags = { "-Iliboqs-0.17.0/src/kem/ntru/pqclean_ntruhrss1373_clean", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "liboqs-0.17.0/src/kem/ntru/kem_ntru_hrss701.c", cflags = { "-Iliboqs-0.17.0/src/kem/ntru/pqclean_ntruhrss701_clean", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "liboqs-0.17.0/src/kem/ntru/pqclean_ntruhrss701_clean/*.c", cflags = { "-Iliboqs-0.17.0/src/kem/ntru/pqclean_ntruhrss701_clean", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "liboqs-0.17.0/src/kem/ntruprime/kem_ntruprime_sntrup761.c", cflags = { "-Iliboqs-0.17.0/src/kem/ntruprime/sntrup761_openssh" } },
            { glob = "liboqs-0.17.0/src/kem/ntruprime/sntrup761_openssh/sntrup761.c", cflags = { "-Iliboqs-0.17.0/src/kem/ntruprime/sntrup761_openssh" } },
            { glob = "liboqs-0.17.0/src/sig/cross/sig_cross_rsdp_128_balanced.c", cflags = { "-Iliboqs-0.17.0/src/sig/cross/upcross_cross-rsdp-128-balanced_clean", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "liboqs-0.17.0/src/sig/cross/upcross_cross-rsdp-128-balanced_clean/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/cross/upcross_cross-rsdp-128-balanced_clean", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "liboqs-0.17.0/src/sig/cross/sig_cross_rsdp_128_fast.c", cflags = { "-Iliboqs-0.17.0/src/sig/cross/upcross_cross-rsdp-128-fast_clean", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "liboqs-0.17.0/src/sig/cross/upcross_cross-rsdp-128-fast_clean/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/cross/upcross_cross-rsdp-128-fast_clean", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "liboqs-0.17.0/src/sig/cross/sig_cross_rsdp_128_small.c", cflags = { "-Iliboqs-0.17.0/src/sig/cross/upcross_cross-rsdp-128-small_clean", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "liboqs-0.17.0/src/sig/cross/upcross_cross-rsdp-128-small_clean/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/cross/upcross_cross-rsdp-128-small_clean", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "liboqs-0.17.0/src/sig/cross/sig_cross_rsdp_192_balanced.c", cflags = { "-Iliboqs-0.17.0/src/sig/cross/upcross_cross-rsdp-192-balanced_clean", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "liboqs-0.17.0/src/sig/cross/upcross_cross-rsdp-192-balanced_clean/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/cross/upcross_cross-rsdp-192-balanced_clean", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "liboqs-0.17.0/src/sig/cross/sig_cross_rsdp_192_fast.c", cflags = { "-Iliboqs-0.17.0/src/sig/cross/upcross_cross-rsdp-192-fast_clean", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "liboqs-0.17.0/src/sig/cross/upcross_cross-rsdp-192-fast_clean/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/cross/upcross_cross-rsdp-192-fast_clean", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "liboqs-0.17.0/src/sig/cross/sig_cross_rsdp_192_small.c", cflags = { "-Iliboqs-0.17.0/src/sig/cross/upcross_cross-rsdp-192-small_clean", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "liboqs-0.17.0/src/sig/cross/upcross_cross-rsdp-192-small_clean/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/cross/upcross_cross-rsdp-192-small_clean", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "liboqs-0.17.0/src/sig/cross/sig_cross_rsdp_256_balanced.c", cflags = { "-Iliboqs-0.17.0/src/sig/cross/upcross_cross-rsdp-256-balanced_clean", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "liboqs-0.17.0/src/sig/cross/upcross_cross-rsdp-256-balanced_clean/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/cross/upcross_cross-rsdp-256-balanced_clean", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "liboqs-0.17.0/src/sig/cross/sig_cross_rsdp_256_fast.c", cflags = { "-Iliboqs-0.17.0/src/sig/cross/upcross_cross-rsdp-256-fast_clean", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "liboqs-0.17.0/src/sig/cross/upcross_cross-rsdp-256-fast_clean/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/cross/upcross_cross-rsdp-256-fast_clean", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "liboqs-0.17.0/src/sig/cross/sig_cross_rsdp_256_small.c", cflags = { "-Iliboqs-0.17.0/src/sig/cross/upcross_cross-rsdp-256-small_clean", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "liboqs-0.17.0/src/sig/cross/upcross_cross-rsdp-256-small_clean/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/cross/upcross_cross-rsdp-256-small_clean", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "liboqs-0.17.0/src/sig/cross/sig_cross_rsdpg_128_balanced.c", cflags = { "-Iliboqs-0.17.0/src/sig/cross/upcross_cross-rsdpg-128-balanced_clean", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "liboqs-0.17.0/src/sig/cross/upcross_cross-rsdpg-128-balanced_clean/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/cross/upcross_cross-rsdpg-128-balanced_clean", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "liboqs-0.17.0/src/sig/cross/sig_cross_rsdpg_128_fast.c", cflags = { "-Iliboqs-0.17.0/src/sig/cross/upcross_cross-rsdpg-128-fast_clean", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "liboqs-0.17.0/src/sig/cross/upcross_cross-rsdpg-128-fast_clean/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/cross/upcross_cross-rsdpg-128-fast_clean", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "liboqs-0.17.0/src/sig/cross/sig_cross_rsdpg_128_small.c", cflags = { "-Iliboqs-0.17.0/src/sig/cross/upcross_cross-rsdpg-128-small_clean", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "liboqs-0.17.0/src/sig/cross/upcross_cross-rsdpg-128-small_clean/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/cross/upcross_cross-rsdpg-128-small_clean", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "liboqs-0.17.0/src/sig/cross/sig_cross_rsdpg_192_balanced.c", cflags = { "-Iliboqs-0.17.0/src/sig/cross/upcross_cross-rsdpg-192-balanced_clean", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "liboqs-0.17.0/src/sig/cross/upcross_cross-rsdpg-192-balanced_clean/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/cross/upcross_cross-rsdpg-192-balanced_clean", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "liboqs-0.17.0/src/sig/cross/sig_cross_rsdpg_192_fast.c", cflags = { "-Iliboqs-0.17.0/src/sig/cross/upcross_cross-rsdpg-192-fast_clean", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "liboqs-0.17.0/src/sig/cross/upcross_cross-rsdpg-192-fast_clean/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/cross/upcross_cross-rsdpg-192-fast_clean", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "liboqs-0.17.0/src/sig/cross/sig_cross_rsdpg_192_small.c", cflags = { "-Iliboqs-0.17.0/src/sig/cross/upcross_cross-rsdpg-192-small_clean", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "liboqs-0.17.0/src/sig/cross/upcross_cross-rsdpg-192-small_clean/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/cross/upcross_cross-rsdpg-192-small_clean", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "liboqs-0.17.0/src/sig/cross/sig_cross_rsdpg_256_balanced.c", cflags = { "-Iliboqs-0.17.0/src/sig/cross/upcross_cross-rsdpg-256-balanced_clean", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "liboqs-0.17.0/src/sig/cross/upcross_cross-rsdpg-256-balanced_clean/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/cross/upcross_cross-rsdpg-256-balanced_clean", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "liboqs-0.17.0/src/sig/cross/sig_cross_rsdpg_256_fast.c", cflags = { "-Iliboqs-0.17.0/src/sig/cross/upcross_cross-rsdpg-256-fast_clean", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "liboqs-0.17.0/src/sig/cross/upcross_cross-rsdpg-256-fast_clean/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/cross/upcross_cross-rsdpg-256-fast_clean", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "liboqs-0.17.0/src/sig/cross/sig_cross_rsdpg_256_small.c", cflags = { "-Iliboqs-0.17.0/src/sig/cross/upcross_cross-rsdpg-256-small_clean", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "liboqs-0.17.0/src/sig/cross/upcross_cross-rsdpg-256-small_clean/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/cross/upcross_cross-rsdpg-256-small_clean", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "liboqs-0.17.0/src/sig/faest/faest-ref_faest-128f_ref/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/faest/faest-ref_faest-128f_ref", "-Iliboqs-0.17.0/src/sig/faest/faest-ref_faest_common_headers", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-DOQS", "-DHAVE_CONFIG_H", "-DFAEST_STATIC", "-DFAEST_FIELDS=FAEST_FIELDS_USE_U64" } },
            { glob = "liboqs-0.17.0/src/sig/faest/sig_faest_128f.c", cflags = { "-Iliboqs-0.17.0/src/sig/faest/faest-ref_faest-128f_ref", "-Iliboqs-0.17.0/src/sig/faest/faest-ref_faest_common_headers", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-DOQS", "-DHAVE_CONFIG_H", "-DFAEST_STATIC", "-DFAEST_FIELDS=FAEST_FIELDS_USE_U64" } },
            { glob = "liboqs-0.17.0/src/sig/faest/faest-ref_faest-128s_ref/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/faest/faest-ref_faest-128s_ref", "-Iliboqs-0.17.0/src/sig/faest/faest-ref_faest_common_headers", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-DOQS", "-DHAVE_CONFIG_H", "-DFAEST_STATIC", "-DFAEST_FIELDS=FAEST_FIELDS_USE_U64" } },
            { glob = "liboqs-0.17.0/src/sig/faest/sig_faest_128s.c", cflags = { "-Iliboqs-0.17.0/src/sig/faest/faest-ref_faest-128s_ref", "-Iliboqs-0.17.0/src/sig/faest/faest-ref_faest_common_headers", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-DOQS", "-DHAVE_CONFIG_H", "-DFAEST_STATIC", "-DFAEST_FIELDS=FAEST_FIELDS_USE_U64" } },
            { glob = "liboqs-0.17.0/src/sig/faest/faest-ref_faest-192f_ref/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/faest/faest-ref_faest-192f_ref", "-Iliboqs-0.17.0/src/sig/faest/faest-ref_faest_common_headers", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-DOQS", "-DHAVE_CONFIG_H", "-DFAEST_STATIC", "-DFAEST_FIELDS=FAEST_FIELDS_USE_U64" } },
            { glob = "liboqs-0.17.0/src/sig/faest/sig_faest_192f.c", cflags = { "-Iliboqs-0.17.0/src/sig/faest/faest-ref_faest-192f_ref", "-Iliboqs-0.17.0/src/sig/faest/faest-ref_faest_common_headers", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-DOQS", "-DHAVE_CONFIG_H", "-DFAEST_STATIC", "-DFAEST_FIELDS=FAEST_FIELDS_USE_U64" } },
            { glob = "liboqs-0.17.0/src/sig/faest/faest-ref_faest-192s_ref/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/faest/faest-ref_faest-192s_ref", "-Iliboqs-0.17.0/src/sig/faest/faest-ref_faest_common_headers", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-DOQS", "-DHAVE_CONFIG_H", "-DFAEST_STATIC", "-DFAEST_FIELDS=FAEST_FIELDS_USE_U64" } },
            { glob = "liboqs-0.17.0/src/sig/faest/sig_faest_192s.c", cflags = { "-Iliboqs-0.17.0/src/sig/faest/faest-ref_faest-192s_ref", "-Iliboqs-0.17.0/src/sig/faest/faest-ref_faest_common_headers", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-DOQS", "-DHAVE_CONFIG_H", "-DFAEST_STATIC", "-DFAEST_FIELDS=FAEST_FIELDS_USE_U64" } },
            { glob = "liboqs-0.17.0/src/sig/faest/faest-ref_faest-256f_ref/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/faest/faest-ref_faest-256f_ref", "-Iliboqs-0.17.0/src/sig/faest/faest-ref_faest_common_headers", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-DOQS", "-DHAVE_CONFIG_H", "-DFAEST_STATIC", "-DFAEST_FIELDS=FAEST_FIELDS_USE_U64" } },
            { glob = "liboqs-0.17.0/src/sig/faest/sig_faest_256f.c", cflags = { "-Iliboqs-0.17.0/src/sig/faest/faest-ref_faest-256f_ref", "-Iliboqs-0.17.0/src/sig/faest/faest-ref_faest_common_headers", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-DOQS", "-DHAVE_CONFIG_H", "-DFAEST_STATIC", "-DFAEST_FIELDS=FAEST_FIELDS_USE_U64" } },
            { glob = "liboqs-0.17.0/src/sig/faest/faest-ref_faest-256s_ref/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/faest/faest-ref_faest-256s_ref", "-Iliboqs-0.17.0/src/sig/faest/faest-ref_faest_common_headers", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-DOQS", "-DHAVE_CONFIG_H", "-DFAEST_STATIC", "-DFAEST_FIELDS=FAEST_FIELDS_USE_U64" } },
            { glob = "liboqs-0.17.0/src/sig/faest/sig_faest_256s.c", cflags = { "-Iliboqs-0.17.0/src/sig/faest/faest-ref_faest-256s_ref", "-Iliboqs-0.17.0/src/sig/faest/faest-ref_faest_common_headers", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-DOQS", "-DHAVE_CONFIG_H", "-DFAEST_STATIC", "-DFAEST_FIELDS=FAEST_FIELDS_USE_U64" } },
            { glob = "liboqs-0.17.0/src/sig/faest/faest-ref_faest-em-128f_ref/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/faest/faest-ref_faest-em-128f_ref", "-Iliboqs-0.17.0/src/sig/faest/faest-ref_faest_common_headers", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-DOQS", "-DHAVE_CONFIG_H", "-DFAEST_STATIC", "-DFAEST_FIELDS=FAEST_FIELDS_USE_U64" } },
            { glob = "liboqs-0.17.0/src/sig/faest/sig_faest_em_128f.c", cflags = { "-Iliboqs-0.17.0/src/sig/faest/faest-ref_faest-em-128f_ref", "-Iliboqs-0.17.0/src/sig/faest/faest-ref_faest_common_headers", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-DOQS", "-DHAVE_CONFIG_H", "-DFAEST_STATIC", "-DFAEST_FIELDS=FAEST_FIELDS_USE_U64" } },
            { glob = "liboqs-0.17.0/src/sig/faest/faest-ref_faest-em-128s_ref/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/faest/faest-ref_faest-em-128s_ref", "-Iliboqs-0.17.0/src/sig/faest/faest-ref_faest_common_headers", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-DOQS", "-DHAVE_CONFIG_H", "-DFAEST_STATIC", "-DFAEST_FIELDS=FAEST_FIELDS_USE_U64" } },
            { glob = "liboqs-0.17.0/src/sig/faest/sig_faest_em_128s.c", cflags = { "-Iliboqs-0.17.0/src/sig/faest/faest-ref_faest-em-128s_ref", "-Iliboqs-0.17.0/src/sig/faest/faest-ref_faest_common_headers", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-DOQS", "-DHAVE_CONFIG_H", "-DFAEST_STATIC", "-DFAEST_FIELDS=FAEST_FIELDS_USE_U64" } },
            { glob = "liboqs-0.17.0/src/sig/faest/faest-ref_faest-em-192f_ref/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/faest/faest-ref_faest-em-192f_ref", "-Iliboqs-0.17.0/src/sig/faest/faest-ref_faest_common_headers", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-DOQS", "-DHAVE_CONFIG_H", "-DFAEST_STATIC", "-DFAEST_FIELDS=FAEST_FIELDS_USE_U64" } },
            { glob = "liboqs-0.17.0/src/sig/faest/sig_faest_em_192f.c", cflags = { "-Iliboqs-0.17.0/src/sig/faest/faest-ref_faest-em-192f_ref", "-Iliboqs-0.17.0/src/sig/faest/faest-ref_faest_common_headers", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-DOQS", "-DHAVE_CONFIG_H", "-DFAEST_STATIC", "-DFAEST_FIELDS=FAEST_FIELDS_USE_U64" } },
            { glob = "liboqs-0.17.0/src/sig/faest/faest-ref_faest-em-192s_ref/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/faest/faest-ref_faest-em-192s_ref", "-Iliboqs-0.17.0/src/sig/faest/faest-ref_faest_common_headers", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-DOQS", "-DHAVE_CONFIG_H", "-DFAEST_STATIC", "-DFAEST_FIELDS=FAEST_FIELDS_USE_U64" } },
            { glob = "liboqs-0.17.0/src/sig/faest/sig_faest_em_192s.c", cflags = { "-Iliboqs-0.17.0/src/sig/faest/faest-ref_faest-em-192s_ref", "-Iliboqs-0.17.0/src/sig/faest/faest-ref_faest_common_headers", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-DOQS", "-DHAVE_CONFIG_H", "-DFAEST_STATIC", "-DFAEST_FIELDS=FAEST_FIELDS_USE_U64" } },
            { glob = "liboqs-0.17.0/src/sig/faest/faest-ref_faest-em-256f_ref/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/faest/faest-ref_faest-em-256f_ref", "-Iliboqs-0.17.0/src/sig/faest/faest-ref_faest_common_headers", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-DOQS", "-DHAVE_CONFIG_H", "-DFAEST_STATIC", "-DFAEST_FIELDS=FAEST_FIELDS_USE_U64" } },
            { glob = "liboqs-0.17.0/src/sig/faest/sig_faest_em_256f.c", cflags = { "-Iliboqs-0.17.0/src/sig/faest/faest-ref_faest-em-256f_ref", "-Iliboqs-0.17.0/src/sig/faest/faest-ref_faest_common_headers", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-DOQS", "-DHAVE_CONFIG_H", "-DFAEST_STATIC", "-DFAEST_FIELDS=FAEST_FIELDS_USE_U64" } },
            { glob = "liboqs-0.17.0/src/sig/faest/faest-ref_faest-em-256s_ref/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/faest/faest-ref_faest-em-256s_ref", "-Iliboqs-0.17.0/src/sig/faest/faest-ref_faest_common_headers", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-DOQS", "-DHAVE_CONFIG_H", "-DFAEST_STATIC", "-DFAEST_FIELDS=FAEST_FIELDS_USE_U64" } },
            { glob = "liboqs-0.17.0/src/sig/faest/sig_faest_em_256s.c", cflags = { "-Iliboqs-0.17.0/src/sig/faest/faest-ref_faest-em-256s_ref", "-Iliboqs-0.17.0/src/sig/faest/faest-ref_faest_common_headers", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-DOQS", "-DHAVE_CONFIG_H", "-DFAEST_STATIC", "-DFAEST_FIELDS=FAEST_FIELDS_USE_U64" } },
            { glob = "liboqs-0.17.0/src/sig/faest/faest-ref_faest_common/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/faest/faest-ref_faest_common", "-DOQS", "-DHAVE_CONFIG_H", "-DFAEST_STATIC", "-DFAEST_FIELDS=FAEST_FIELDS_USE_U64" } },
            { glob = "liboqs-0.17.0/src/sig/falcon/pqclean_falcon-1024_clean/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/falcon/pqclean_falcon-1024_clean", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "liboqs-0.17.0/src/sig/falcon/sig_falcon_1024.c", cflags = { "-Iliboqs-0.17.0/src/sig/falcon/pqclean_falcon-1024_clean", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "liboqs-0.17.0/src/sig/falcon/pqclean_falcon-512_clean/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/falcon/pqclean_falcon-512_clean", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "liboqs-0.17.0/src/sig/falcon/sig_falcon_512.c", cflags = { "-Iliboqs-0.17.0/src/sig/falcon/pqclean_falcon-512_clean", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "liboqs-0.17.0/src/sig/falcon/pqclean_falcon-padded-1024_clean/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/falcon/pqclean_falcon-padded-1024_clean", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "liboqs-0.17.0/src/sig/falcon/sig_falcon_padded_1024.c", cflags = { "-Iliboqs-0.17.0/src/sig/falcon/pqclean_falcon-padded-1024_clean", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "liboqs-0.17.0/src/sig/falcon/pqclean_falcon-padded-512_clean/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/falcon/pqclean_falcon-padded-512_clean", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "liboqs-0.17.0/src/sig/falcon/sig_falcon_padded_512.c", cflags = { "-Iliboqs-0.17.0/src/sig/falcon/pqclean_falcon-padded-512_clean", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "liboqs-0.17.0/src/sig/mayo/pqmayo_mayo-1_opt/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/mayo/pqmayo_mayo-1_opt", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-DMAYO_VARIANT=MAYO_1", "-DMAYO_BUILD_TYPE_OPT", "-DHAVE_RANDOMBYTES_NORETVAL", "-DHAVE_STACKEFFICIENT", "-DAES_128_CTR=pqmayo_MAYO_1_opt_AES_128_CTR", "-DAES_128_ECB_C=pqmayo_MAYO_1_opt_AES_128_ECB_C" } },
            { glob = "liboqs-0.17.0/src/sig/mayo/sig_mayo_1.c", cflags = { "-Iliboqs-0.17.0/src/sig/mayo/pqmayo_mayo-1_opt", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-DMAYO_VARIANT=MAYO_1", "-DMAYO_BUILD_TYPE_OPT", "-DHAVE_RANDOMBYTES_NORETVAL", "-DHAVE_STACKEFFICIENT", "-DAES_128_CTR=pqmayo_MAYO_1_opt_AES_128_CTR", "-DAES_128_ECB_C=pqmayo_MAYO_1_opt_AES_128_ECB_C" } },
            { glob = "liboqs-0.17.0/src/sig/mayo/pqmayo_mayo-2_opt/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/mayo/pqmayo_mayo-2_opt", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-DMAYO_VARIANT=MAYO_2", "-DMAYO_BUILD_TYPE_OPT", "-DHAVE_RANDOMBYTES_NORETVAL", "-DAES_128_CTR=pqmayo_MAYO_2_opt_AES_128_CTR", "-DAES_128_ECB_C=pqmayo_MAYO_2_opt_AES_128_ECB_C" } },
            { glob = "liboqs-0.17.0/src/sig/mayo/sig_mayo_2.c", cflags = { "-Iliboqs-0.17.0/src/sig/mayo/pqmayo_mayo-2_opt", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-DMAYO_VARIANT=MAYO_2", "-DMAYO_BUILD_TYPE_OPT", "-DHAVE_RANDOMBYTES_NORETVAL", "-DAES_128_CTR=pqmayo_MAYO_2_opt_AES_128_CTR", "-DAES_128_ECB_C=pqmayo_MAYO_2_opt_AES_128_ECB_C" } },
            { glob = "liboqs-0.17.0/src/sig/mayo/pqmayo_mayo-3_opt/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/mayo/pqmayo_mayo-3_opt", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-DMAYO_VARIANT=MAYO_3", "-DMAYO_BUILD_TYPE_OPT", "-DHAVE_RANDOMBYTES_NORETVAL", "-DHAVE_STACKEFFICIENT", "-DAES_128_CTR=pqmayo_MAYO_3_opt_AES_128_CTR", "-DAES_128_ECB_C=pqmayo_MAYO_3_opt_AES_128_ECB_C" } },
            { glob = "liboqs-0.17.0/src/sig/mayo/sig_mayo_3.c", cflags = { "-Iliboqs-0.17.0/src/sig/mayo/pqmayo_mayo-3_opt", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-DMAYO_VARIANT=MAYO_3", "-DMAYO_BUILD_TYPE_OPT", "-DHAVE_RANDOMBYTES_NORETVAL", "-DHAVE_STACKEFFICIENT", "-DAES_128_CTR=pqmayo_MAYO_3_opt_AES_128_CTR", "-DAES_128_ECB_C=pqmayo_MAYO_3_opt_AES_128_ECB_C" } },
            { glob = "liboqs-0.17.0/src/sig/mayo/pqmayo_mayo-5_opt/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/mayo/pqmayo_mayo-5_opt", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-DMAYO_VARIANT=MAYO_5", "-DMAYO_BUILD_TYPE_OPT", "-DHAVE_RANDOMBYTES_NORETVAL", "-DHAVE_STACKEFFICIENT", "-DAES_128_CTR=pqmayo_MAYO_5_opt_AES_128_CTR", "-DAES_128_ECB_C=pqmayo_MAYO_5_opt_AES_128_ECB_C" } },
            { glob = "liboqs-0.17.0/src/sig/mayo/sig_mayo_5.c", cflags = { "-Iliboqs-0.17.0/src/sig/mayo/pqmayo_mayo-5_opt", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-DMAYO_VARIANT=MAYO_5", "-DMAYO_BUILD_TYPE_OPT", "-DHAVE_RANDOMBYTES_NORETVAL", "-DHAVE_STACKEFFICIENT", "-DAES_128_CTR=pqmayo_MAYO_5_opt_AES_128_CTR", "-DAES_128_ECB_C=pqmayo_MAYO_5_opt_AES_128_ECB_C" } },
            { glob = "liboqs-0.17.0/src/sig/ml_dsa/sig_ml_dsa_44_extmu.c", cflags = { "-Iliboqs-0.17.0/src/sig/ml_dsa/mldsa-native_ml-dsa-44_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "liboqs-0.17.0/src/sig/ml_dsa/sig_ml_dsa_65_extmu.c", cflags = { "-Iliboqs-0.17.0/src/sig/ml_dsa/mldsa-native_ml-dsa-65_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "liboqs-0.17.0/src/sig/ml_dsa/sig_ml_dsa_87_extmu.c", cflags = { "-Iliboqs-0.17.0/src/sig/ml_dsa/mldsa-native_ml-dsa-87_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "liboqs-0.17.0/src/sig/mqom/sig_mqom_mqom3_cat1_gf16_fast_ct.c", cflags = { "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom3_cat1_gf16_fast_ct_default", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom_common", "-DMQOM3_FOR_LIBOQS", "-DAPPLY_PUBLIC_API_NAMESPACE=oqs_sig_pubapi_mqom3_cat1_gf16_fast_ct_default_", "-DAPPLY_NAMESPACE=oqs_sig_private_mqom3_cat1_gf16_fast_ct_default_", "-DMQOM3_PARAM_SECURITY=128", "-DMQOM3_PARAM_BASE_FIELD=4", "-DMQOM3_PARAM_TRADEOFF=0", "-DMQOM3_PARAM_OT_VARIANT=0", "-DNO_EMBEDDED_SRAM_SECTION", "-DAES_GRINDING_X4", "-DBLC_SEEDEXPAND_CACHE", "-DUSE_PIOP_CACHE", "-DPIOP_BITSLICE", "-DUSE_XOF_X4", "-DUSE_ENC_X8", "-DLARGE_TREE_BFS" } },
            { glob = "liboqs-0.17.0/src/sig/mqom/sig_mqom_mqom3_cat1_gf16_fast_ot.c", cflags = { "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom3_cat1_gf16_fast_ot_default", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom_common", "-DMQOM3_FOR_LIBOQS", "-DAPPLY_PUBLIC_API_NAMESPACE=oqs_sig_pubapi_mqom3_cat1_gf16_fast_ot_default_", "-DAPPLY_NAMESPACE=oqs_sig_private_mqom3_cat1_gf16_fast_ot_default_", "-DMQOM3_PARAM_SECURITY=128", "-DMQOM3_PARAM_BASE_FIELD=4", "-DMQOM3_PARAM_TRADEOFF=0", "-DMQOM3_PARAM_OT_VARIANT=1", "-DNO_EMBEDDED_SRAM_SECTION", "-DAES_GRINDING_X4", "-DBLC_SEEDEXPAND_CACHE", "-DUSE_PIOP_CACHE", "-DPIOP_BITSLICE", "-DUSE_XOF_X4", "-DUSE_ENC_X8", "-DLARGE_TREE_BFS" } },
            { glob = "liboqs-0.17.0/src/sig/mqom/sig_mqom_mqom3_cat1_gf16_short_ct.c", cflags = { "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom3_cat1_gf16_short_ct_default", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom_common", "-DMQOM3_FOR_LIBOQS", "-DAPPLY_PUBLIC_API_NAMESPACE=oqs_sig_pubapi_mqom3_cat1_gf16_short_ct_default_", "-DAPPLY_NAMESPACE=oqs_sig_private_mqom3_cat1_gf16_short_ct_default_", "-DMQOM3_PARAM_SECURITY=128", "-DMQOM3_PARAM_BASE_FIELD=4", "-DMQOM3_PARAM_TRADEOFF=1", "-DMQOM3_PARAM_OT_VARIANT=0", "-DNO_EMBEDDED_SRAM_SECTION", "-DAES_GRINDING_X4", "-DBLC_SEEDEXPAND_CACHE", "-DUSE_PIOP_CACHE", "-DPIOP_BITSLICE", "-DUSE_XOF_X4", "-DUSE_ENC_X8", "-DLARGE_TREE_BFS" } },
            { glob = "liboqs-0.17.0/src/sig/mqom/sig_mqom_mqom3_cat1_gf16_short_ot.c", cflags = { "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom3_cat1_gf16_short_ot_default", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom_common", "-DMQOM3_FOR_LIBOQS", "-DAPPLY_PUBLIC_API_NAMESPACE=oqs_sig_pubapi_mqom3_cat1_gf16_short_ot_default_", "-DAPPLY_NAMESPACE=oqs_sig_private_mqom3_cat1_gf16_short_ot_default_", "-DMQOM3_PARAM_SECURITY=128", "-DMQOM3_PARAM_BASE_FIELD=4", "-DMQOM3_PARAM_TRADEOFF=1", "-DMQOM3_PARAM_OT_VARIANT=1", "-DNO_EMBEDDED_SRAM_SECTION", "-DAES_GRINDING_X4", "-DBLC_SEEDEXPAND_CACHE", "-DUSE_PIOP_CACHE", "-DPIOP_BITSLICE", "-DUSE_XOF_X4", "-DUSE_ENC_X8", "-DLARGE_TREE_BFS" } },
            { glob = "liboqs-0.17.0/src/sig/mqom/sig_mqom_mqom3_cat1_gf2_shorter_ct.c", cflags = { "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom3_cat1_gf2_shorter_ct_default", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom_common", "-DMQOM3_FOR_LIBOQS", "-DAPPLY_PUBLIC_API_NAMESPACE=oqs_sig_pubapi_mqom3_cat1_gf2_shorter_ct_default_", "-DAPPLY_NAMESPACE=oqs_sig_private_mqom3_cat1_gf2_shorter_ct_default_", "-DMQOM3_PARAM_SECURITY=128", "-DMQOM3_PARAM_BASE_FIELD=1", "-DMQOM3_PARAM_TRADEOFF=2", "-DMQOM3_PARAM_OT_VARIANT=0", "-DNO_EMBEDDED_SRAM_SECTION", "-DAES_GRINDING_X4", "-DBLC_SEEDEXPAND_CACHE", "-DUSE_PIOP_CACHE", "-DPIOP_BITSLICE", "-DUSE_XOF_X4", "-DUSE_ENC_X8", "-DLARGE_TREE_BFS" } },
            { glob = "liboqs-0.17.0/src/sig/mqom/sig_mqom_mqom3_cat1_gf2_shorter_ot.c", cflags = { "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom3_cat1_gf2_shorter_ot_default", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom_common", "-DMQOM3_FOR_LIBOQS", "-DAPPLY_PUBLIC_API_NAMESPACE=oqs_sig_pubapi_mqom3_cat1_gf2_shorter_ot_default_", "-DAPPLY_NAMESPACE=oqs_sig_private_mqom3_cat1_gf2_shorter_ot_default_", "-DMQOM3_PARAM_SECURITY=128", "-DMQOM3_PARAM_BASE_FIELD=1", "-DMQOM3_PARAM_TRADEOFF=2", "-DMQOM3_PARAM_OT_VARIANT=1", "-DNO_EMBEDDED_SRAM_SECTION", "-DAES_GRINDING_X4", "-DBLC_SEEDEXPAND_CACHE", "-DUSE_PIOP_CACHE", "-DPIOP_BITSLICE", "-DUSE_XOF_X4", "-DUSE_ENC_X8", "-DLARGE_TREE_BFS" } },
            { glob = "liboqs-0.17.0/src/sig/mqom/sig_mqom_mqom3_cat3_gf16_fast_ct.c", cflags = { "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom3_cat3_gf16_fast_ct_default", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom_common", "-DMQOM3_FOR_LIBOQS", "-DAPPLY_PUBLIC_API_NAMESPACE=oqs_sig_pubapi_mqom3_cat3_gf16_fast_ct_default_", "-DAPPLY_NAMESPACE=oqs_sig_private_mqom3_cat3_gf16_fast_ct_default_", "-DMQOM3_PARAM_SECURITY=192", "-DMQOM3_PARAM_BASE_FIELD=4", "-DMQOM3_PARAM_TRADEOFF=0", "-DMQOM3_PARAM_OT_VARIANT=0", "-DNO_EMBEDDED_SRAM_SECTION", "-DAES_GRINDING_X4", "-DBLC_SEEDEXPAND_CACHE", "-DUSE_PIOP_CACHE", "-DPIOP_BITSLICE", "-DUSE_XOF_X4", "-DUSE_ENC_X8", "-DLARGE_TREE_BFS" } },
            { glob = "liboqs-0.17.0/src/sig/mqom/sig_mqom_mqom3_cat3_gf16_fast_ot.c", cflags = { "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom3_cat3_gf16_fast_ot_default", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom_common", "-DMQOM3_FOR_LIBOQS", "-DAPPLY_PUBLIC_API_NAMESPACE=oqs_sig_pubapi_mqom3_cat3_gf16_fast_ot_default_", "-DAPPLY_NAMESPACE=oqs_sig_private_mqom3_cat3_gf16_fast_ot_default_", "-DMQOM3_PARAM_SECURITY=192", "-DMQOM3_PARAM_BASE_FIELD=4", "-DMQOM3_PARAM_TRADEOFF=0", "-DMQOM3_PARAM_OT_VARIANT=1", "-DNO_EMBEDDED_SRAM_SECTION", "-DAES_GRINDING_X4", "-DBLC_SEEDEXPAND_CACHE", "-DUSE_PIOP_CACHE", "-DPIOP_BITSLICE", "-DUSE_XOF_X4", "-DUSE_ENC_X8", "-DLARGE_TREE_BFS" } },
            { glob = "liboqs-0.17.0/src/sig/mqom/sig_mqom_mqom3_cat3_gf16_short_ct.c", cflags = { "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom3_cat3_gf16_short_ct_default", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom_common", "-DMQOM3_FOR_LIBOQS", "-DAPPLY_PUBLIC_API_NAMESPACE=oqs_sig_pubapi_mqom3_cat3_gf16_short_ct_default_", "-DAPPLY_NAMESPACE=oqs_sig_private_mqom3_cat3_gf16_short_ct_default_", "-DMQOM3_PARAM_SECURITY=192", "-DMQOM3_PARAM_BASE_FIELD=4", "-DMQOM3_PARAM_TRADEOFF=1", "-DMQOM3_PARAM_OT_VARIANT=0", "-DNO_EMBEDDED_SRAM_SECTION", "-DAES_GRINDING_X4", "-DBLC_SEEDEXPAND_CACHE", "-DUSE_PIOP_CACHE", "-DPIOP_BITSLICE", "-DUSE_XOF_X4", "-DUSE_ENC_X8", "-DLARGE_TREE_BFS" } },
            { glob = "liboqs-0.17.0/src/sig/mqom/sig_mqom_mqom3_cat3_gf16_short_ot.c", cflags = { "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom3_cat3_gf16_short_ot_default", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom_common", "-DMQOM3_FOR_LIBOQS", "-DAPPLY_PUBLIC_API_NAMESPACE=oqs_sig_pubapi_mqom3_cat3_gf16_short_ot_default_", "-DAPPLY_NAMESPACE=oqs_sig_private_mqom3_cat3_gf16_short_ot_default_", "-DMQOM3_PARAM_SECURITY=192", "-DMQOM3_PARAM_BASE_FIELD=4", "-DMQOM3_PARAM_TRADEOFF=1", "-DMQOM3_PARAM_OT_VARIANT=1", "-DNO_EMBEDDED_SRAM_SECTION", "-DAES_GRINDING_X4", "-DBLC_SEEDEXPAND_CACHE", "-DUSE_PIOP_CACHE", "-DPIOP_BITSLICE", "-DUSE_XOF_X4", "-DUSE_ENC_X8", "-DLARGE_TREE_BFS" } },
            { glob = "liboqs-0.17.0/src/sig/mqom/sig_mqom_mqom3_cat3_gf2_shorter_ct.c", cflags = { "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom3_cat3_gf2_shorter_ct_default", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom_common", "-DMQOM3_FOR_LIBOQS", "-DAPPLY_PUBLIC_API_NAMESPACE=oqs_sig_pubapi_mqom3_cat3_gf2_shorter_ct_default_", "-DAPPLY_NAMESPACE=oqs_sig_private_mqom3_cat3_gf2_shorter_ct_default_", "-DMQOM3_PARAM_SECURITY=192", "-DMQOM3_PARAM_BASE_FIELD=1", "-DMQOM3_PARAM_TRADEOFF=2", "-DMQOM3_PARAM_OT_VARIANT=0", "-DNO_EMBEDDED_SRAM_SECTION", "-DAES_GRINDING_X4", "-DBLC_SEEDEXPAND_CACHE", "-DUSE_PIOP_CACHE", "-DPIOP_BITSLICE", "-DUSE_XOF_X4", "-DUSE_ENC_X8", "-DLARGE_TREE_BFS" } },
            { glob = "liboqs-0.17.0/src/sig/mqom/sig_mqom_mqom3_cat3_gf2_shorter_ot.c", cflags = { "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom3_cat3_gf2_shorter_ot_default", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom_common", "-DMQOM3_FOR_LIBOQS", "-DAPPLY_PUBLIC_API_NAMESPACE=oqs_sig_pubapi_mqom3_cat3_gf2_shorter_ot_default_", "-DAPPLY_NAMESPACE=oqs_sig_private_mqom3_cat3_gf2_shorter_ot_default_", "-DMQOM3_PARAM_SECURITY=192", "-DMQOM3_PARAM_BASE_FIELD=1", "-DMQOM3_PARAM_TRADEOFF=2", "-DMQOM3_PARAM_OT_VARIANT=1", "-DNO_EMBEDDED_SRAM_SECTION", "-DAES_GRINDING_X4", "-DBLC_SEEDEXPAND_CACHE", "-DUSE_PIOP_CACHE", "-DPIOP_BITSLICE", "-DUSE_XOF_X4", "-DUSE_ENC_X8", "-DLARGE_TREE_BFS" } },
            { glob = "liboqs-0.17.0/src/sig/mqom/sig_mqom_mqom3_cat5_gf16_fast_ct.c", cflags = { "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom3_cat5_gf16_fast_ct_default", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom_common", "-DMQOM3_FOR_LIBOQS", "-DAPPLY_PUBLIC_API_NAMESPACE=oqs_sig_pubapi_mqom3_cat5_gf16_fast_ct_default_", "-DAPPLY_NAMESPACE=oqs_sig_private_mqom3_cat5_gf16_fast_ct_default_", "-DMQOM3_PARAM_SECURITY=256", "-DMQOM3_PARAM_BASE_FIELD=4", "-DMQOM3_PARAM_TRADEOFF=0", "-DMQOM3_PARAM_OT_VARIANT=0", "-DNO_EMBEDDED_SRAM_SECTION", "-DAES_GRINDING_X4", "-DBLC_SEEDEXPAND_CACHE", "-DUSE_PIOP_CACHE", "-DPIOP_BITSLICE", "-DUSE_XOF_X4", "-DUSE_ENC_X8", "-DLARGE_TREE_BFS" } },
            { glob = "liboqs-0.17.0/src/sig/mqom/sig_mqom_mqom3_cat5_gf16_fast_ot.c", cflags = { "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom3_cat5_gf16_fast_ot_default", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom_common", "-DMQOM3_FOR_LIBOQS", "-DAPPLY_PUBLIC_API_NAMESPACE=oqs_sig_pubapi_mqom3_cat5_gf16_fast_ot_default_", "-DAPPLY_NAMESPACE=oqs_sig_private_mqom3_cat5_gf16_fast_ot_default_", "-DMQOM3_PARAM_SECURITY=256", "-DMQOM3_PARAM_BASE_FIELD=4", "-DMQOM3_PARAM_TRADEOFF=0", "-DMQOM3_PARAM_OT_VARIANT=1", "-DNO_EMBEDDED_SRAM_SECTION", "-DAES_GRINDING_X4", "-DBLC_SEEDEXPAND_CACHE", "-DUSE_PIOP_CACHE", "-DPIOP_BITSLICE", "-DUSE_XOF_X4", "-DUSE_ENC_X8", "-DLARGE_TREE_BFS" } },
            { glob = "liboqs-0.17.0/src/sig/mqom/sig_mqom_mqom3_cat5_gf16_short_ct.c", cflags = { "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom3_cat5_gf16_short_ct_default", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom_common", "-DMQOM3_FOR_LIBOQS", "-DAPPLY_PUBLIC_API_NAMESPACE=oqs_sig_pubapi_mqom3_cat5_gf16_short_ct_default_", "-DAPPLY_NAMESPACE=oqs_sig_private_mqom3_cat5_gf16_short_ct_default_", "-DMQOM3_PARAM_SECURITY=256", "-DMQOM3_PARAM_BASE_FIELD=4", "-DMQOM3_PARAM_TRADEOFF=1", "-DMQOM3_PARAM_OT_VARIANT=0", "-DNO_EMBEDDED_SRAM_SECTION", "-DAES_GRINDING_X4", "-DBLC_SEEDEXPAND_CACHE", "-DUSE_PIOP_CACHE", "-DPIOP_BITSLICE", "-DUSE_XOF_X4", "-DUSE_ENC_X8", "-DLARGE_TREE_BFS" } },
            { glob = "liboqs-0.17.0/src/sig/mqom/sig_mqom_mqom3_cat5_gf16_short_ot.c", cflags = { "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom3_cat5_gf16_short_ot_default", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom_common", "-DMQOM3_FOR_LIBOQS", "-DAPPLY_PUBLIC_API_NAMESPACE=oqs_sig_pubapi_mqom3_cat5_gf16_short_ot_default_", "-DAPPLY_NAMESPACE=oqs_sig_private_mqom3_cat5_gf16_short_ot_default_", "-DMQOM3_PARAM_SECURITY=256", "-DMQOM3_PARAM_BASE_FIELD=4", "-DMQOM3_PARAM_TRADEOFF=1", "-DMQOM3_PARAM_OT_VARIANT=1", "-DNO_EMBEDDED_SRAM_SECTION", "-DAES_GRINDING_X4", "-DBLC_SEEDEXPAND_CACHE", "-DUSE_PIOP_CACHE", "-DPIOP_BITSLICE", "-DUSE_XOF_X4", "-DUSE_ENC_X8", "-DLARGE_TREE_BFS" } },
            { glob = "liboqs-0.17.0/src/sig/mqom/sig_mqom_mqom3_cat5_gf2_shorter_ct.c", cflags = { "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom3_cat5_gf2_shorter_ct_default", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom_common", "-DMQOM3_FOR_LIBOQS", "-DAPPLY_PUBLIC_API_NAMESPACE=oqs_sig_pubapi_mqom3_cat5_gf2_shorter_ct_default_", "-DAPPLY_NAMESPACE=oqs_sig_private_mqom3_cat5_gf2_shorter_ct_default_", "-DMQOM3_PARAM_SECURITY=256", "-DMQOM3_PARAM_BASE_FIELD=1", "-DMQOM3_PARAM_TRADEOFF=2", "-DMQOM3_PARAM_OT_VARIANT=0", "-DNO_EMBEDDED_SRAM_SECTION", "-DAES_GRINDING_X4", "-DBLC_SEEDEXPAND_CACHE", "-DUSE_PIOP_CACHE", "-DPIOP_BITSLICE", "-DUSE_XOF_X4", "-DUSE_ENC_X8", "-DLARGE_TREE_BFS" } },
            { glob = "liboqs-0.17.0/src/sig/mqom/sig_mqom_mqom3_cat5_gf2_shorter_ot.c", cflags = { "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom3_cat5_gf2_shorter_ot_default", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom_common", "-DMQOM3_FOR_LIBOQS", "-DAPPLY_PUBLIC_API_NAMESPACE=oqs_sig_pubapi_mqom3_cat5_gf2_shorter_ot_default_", "-DAPPLY_NAMESPACE=oqs_sig_private_mqom3_cat5_gf2_shorter_ot_default_", "-DMQOM3_PARAM_SECURITY=256", "-DMQOM3_PARAM_BASE_FIELD=1", "-DMQOM3_PARAM_TRADEOFF=2", "-DMQOM3_PARAM_OT_VARIANT=1", "-DNO_EMBEDDED_SRAM_SECTION", "-DAES_GRINDING_X4", "-DBLC_SEEDEXPAND_CACHE", "-DUSE_PIOP_CACHE", "-DPIOP_BITSLICE", "-DUSE_XOF_X4", "-DUSE_ENC_X8", "-DLARGE_TREE_BFS" } },
            { glob = "liboqs-0.17.0/src/sig/slh_dsa/slh_dsa_c/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/slh_dsa/slh_dsa_c", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/pure", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_224", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_256", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_384", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_512", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_512_224", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_512_256", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_224", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_256", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_384", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_512", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_shake_128", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_shake_256" } },
            { glob = "liboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_224/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/slh_dsa/slh_dsa_c", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/pure", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_224", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_256", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_384", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_512", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_512_224", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_512_256", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_224", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_256", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_384", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_512", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_shake_128", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_shake_256" } },
            { glob = "liboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_256/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/slh_dsa/slh_dsa_c", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/pure", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_224", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_256", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_384", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_512", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_512_224", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_512_256", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_224", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_256", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_384", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_512", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_shake_128", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_shake_256" } },
            { glob = "liboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_384/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/slh_dsa/slh_dsa_c", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/pure", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_224", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_256", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_384", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_512", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_512_224", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_512_256", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_224", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_256", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_384", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_512", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_shake_128", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_shake_256" } },
            { glob = "liboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_512/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/slh_dsa/slh_dsa_c", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/pure", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_224", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_256", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_384", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_512", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_512_224", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_512_256", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_224", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_256", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_384", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_512", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_shake_128", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_shake_256" } },
            { glob = "liboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_512_224/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/slh_dsa/slh_dsa_c", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/pure", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_224", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_256", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_384", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_512", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_512_224", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_512_256", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_224", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_256", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_384", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_512", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_shake_128", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_shake_256" } },
            { glob = "liboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_512_256/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/slh_dsa/slh_dsa_c", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/pure", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_224", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_256", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_384", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_512", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_512_224", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_512_256", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_224", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_256", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_384", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_512", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_shake_128", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_shake_256" } },
            { glob = "liboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_224/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/slh_dsa/slh_dsa_c", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/pure", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_224", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_256", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_384", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_512", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_512_224", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_512_256", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_224", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_256", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_384", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_512", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_shake_128", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_shake_256" } },
            { glob = "liboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_256/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/slh_dsa/slh_dsa_c", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/pure", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_224", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_256", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_384", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_512", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_512_224", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_512_256", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_224", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_256", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_384", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_512", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_shake_128", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_shake_256" } },
            { glob = "liboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_384/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/slh_dsa/slh_dsa_c", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/pure", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_224", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_256", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_384", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_512", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_512_224", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_512_256", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_224", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_256", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_384", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_512", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_shake_128", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_shake_256" } },
            { glob = "liboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_512/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/slh_dsa/slh_dsa_c", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/pure", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_224", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_256", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_384", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_512", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_512_224", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_512_256", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_224", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_256", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_384", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_512", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_shake_128", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_shake_256" } },
            { glob = "liboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_shake_128/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/slh_dsa/slh_dsa_c", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/pure", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_224", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_256", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_384", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_512", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_512_224", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_512_256", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_224", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_256", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_384", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_512", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_shake_128", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_shake_256" } },
            { glob = "liboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_shake_256/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/slh_dsa/slh_dsa_c", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/pure", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_224", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_256", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_384", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_512", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_512_224", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_512_256", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_224", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_256", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_384", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_512", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_shake_128", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_shake_256" } },
            { glob = "liboqs-0.17.0/src/sig/slh_dsa/wrappers/pure/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/slh_dsa/slh_dsa_c", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/pure", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_224", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_256", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_384", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_512", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_512_224", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha2_512_256", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_224", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_256", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_384", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_sha3_512", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_shake_128", "-Iliboqs-0.17.0/src/sig/slh_dsa/wrappers/prehash_shake_256" } },
            { glob = "liboqs-0.17.0/src/sig/snova/sig_snova_SNOVA_III_B.c", cflags = { "-Iliboqs-0.17.0/src/sig/snova/snova_SNOVA_III_B_opt", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/snova/snova_snova_opt_16", "-DSNOVA_OPT=10", "-DSNOVA_NAME=SNOVA_III_B", "-DSNOVA_v=38", "-DSNOVA_o=5", "-DSNOVA_q=16", "-DSNOVA_l=4", "-DSNOVA_r=6" } },
            { glob = "liboqs-0.17.0/src/sig/snova/sig_snova_SNOVA_III_B_AES.c", cflags = { "-Iliboqs-0.17.0/src/sig/snova/snova_SNOVA_III_B_AES_opt", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/snova/snova_snova_opt_16", "-DSNOVA_OPT=10", "-DSNOVA_NAME=SNOVA_III_B_AES", "-DSNOVA_v=38", "-DSNOVA_o=5", "-DSNOVA_q=16", "-DSNOVA_l=4", "-DSNOVA_r=6", "-DAESCTR" } },
            { glob = "liboqs-0.17.0/src/sig/snova/sig_snova_SNOVA_III_K.c", cflags = { "-Iliboqs-0.17.0/src/sig/snova/snova_SNOVA_III_K_opt", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/snova/snova_snova_opt_16", "-DSNOVA_OPT=10", "-DSNOVA_NAME=SNOVA_III_K", "-DSNOVA_v=38", "-DSNOVA_o=4", "-DSNOVA_q=16", "-DSNOVA_l=4", "-DSNOVA_r=8", "-DSNOVA_m1=7" } },
            { glob = "liboqs-0.17.0/src/sig/snova/sig_snova_SNOVA_III_K_AES.c", cflags = { "-Iliboqs-0.17.0/src/sig/snova/snova_SNOVA_III_K_AES_opt", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/snova/snova_snova_opt_16", "-DSNOVA_OPT=10", "-DSNOVA_NAME=SNOVA_III_K_AES", "-DSNOVA_v=38", "-DSNOVA_o=4", "-DSNOVA_q=16", "-DSNOVA_l=4", "-DSNOVA_r=8", "-DSNOVA_m1=7", "-DAESCTR" } },
            { glob = "liboqs-0.17.0/src/sig/snova/sig_snova_SNOVA_III_S.c", cflags = { "-Iliboqs-0.17.0/src/sig/snova/snova_SNOVA_III_S_opt", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/snova/snova_snova_opt_16", "-DSNOVA_OPT=10", "-DSNOVA_NAME=SNOVA_III_S", "-DSNOVA_v=38", "-DSNOVA_o=6", "-DSNOVA_q=16", "-DSNOVA_l=4", "-DSNOVA_r=5" } },
            { glob = "liboqs-0.17.0/src/sig/snova/sig_snova_SNOVA_III_S_AES.c", cflags = { "-Iliboqs-0.17.0/src/sig/snova/snova_SNOVA_III_S_AES_opt", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/snova/snova_snova_opt_16", "-DSNOVA_OPT=10", "-DSNOVA_NAME=SNOVA_III_S_AES", "-DSNOVA_v=38", "-DSNOVA_o=6", "-DSNOVA_q=16", "-DSNOVA_l=4", "-DSNOVA_r=5", "-DAESCTR" } },
            { glob = "liboqs-0.17.0/src/sig/snova/sig_snova_SNOVA_I_B.c", cflags = { "-Iliboqs-0.17.0/src/sig/snova/snova_SNOVA_I_B_opt", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/snova/snova_snova_opt_16", "-DSNOVA_OPT=10", "-DSNOVA_NAME=SNOVA_I_B", "-DSNOVA_v=27", "-DSNOVA_o=4", "-DSNOVA_q=16", "-DSNOVA_l=4", "-DSNOVA_r=6", "-DSNOVA_m1=5" } },
            { glob = "liboqs-0.17.0/src/sig/snova/sig_snova_SNOVA_I_B_AES.c", cflags = { "-Iliboqs-0.17.0/src/sig/snova/snova_SNOVA_I_B_AES_opt", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/snova/snova_snova_opt_16", "-DSNOVA_OPT=10", "-DSNOVA_NAME=SNOVA_I_B_AES", "-DSNOVA_v=27", "-DSNOVA_o=4", "-DSNOVA_q=16", "-DSNOVA_l=4", "-DSNOVA_r=6", "-DSNOVA_m1=5", "-DAESCTR" } },
            { glob = "liboqs-0.17.0/src/sig/snova/sig_snova_SNOVA_I_K.c", cflags = { "-Iliboqs-0.17.0/src/sig/snova/snova_SNOVA_I_K_opt", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/snova/snova_snova_opt_16", "-DSNOVA_OPT=10", "-DSNOVA_NAME=SNOVA_I_K", "-DSNOVA_v=29", "-DSNOVA_o=3", "-DSNOVA_q=16", "-DSNOVA_l=4", "-DSNOVA_r=8", "-DSNOVA_m1=5" } },
            { glob = "liboqs-0.17.0/src/sig/snova/sig_snova_SNOVA_I_K_AES.c", cflags = { "-Iliboqs-0.17.0/src/sig/snova/snova_SNOVA_I_K_AES_opt", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/snova/snova_snova_opt_16", "-DSNOVA_OPT=10", "-DSNOVA_NAME=SNOVA_I_K_AES", "-DSNOVA_v=29", "-DSNOVA_o=3", "-DSNOVA_q=16", "-DSNOVA_l=4", "-DSNOVA_r=8", "-DSNOVA_m1=5", "-DAESCTR" } },
            { glob = "liboqs-0.17.0/src/sig/snova/sig_snova_SNOVA_I_S.c", cflags = { "-Iliboqs-0.17.0/src/sig/snova/snova_SNOVA_I_S_opt", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/snova/snova_snova_opt_16", "-DSNOVA_OPT=10", "-DSNOVA_NAME=SNOVA_I_S", "-DSNOVA_v=27", "-DSNOVA_o=5", "-DSNOVA_q=16", "-DSNOVA_l=4" } },
            { glob = "liboqs-0.17.0/src/sig/snova/sig_snova_SNOVA_I_S_AES.c", cflags = { "-Iliboqs-0.17.0/src/sig/snova/snova_SNOVA_I_S_AES_opt", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/snova/snova_snova_opt_16", "-DSNOVA_OPT=10", "-DSNOVA_NAME=SNOVA_I_S_AES", "-DSNOVA_v=27", "-DSNOVA_o=5", "-DSNOVA_q=16", "-DSNOVA_l=4", "-DAESCTR" } },
            { glob = "liboqs-0.17.0/src/sig/snova/sig_snova_SNOVA_V_B.c", cflags = { "-Iliboqs-0.17.0/src/sig/snova/snova_SNOVA_V_B_opt", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/snova/snova_snova_opt_16", "-DSNOVA_OPT=10", "-DSNOVA_NAME=SNOVA_V_B", "-DSNOVA_v=40", "-DSNOVA_o=5", "-DSNOVA_q=16", "-DSNOVA_l=5", "-DSNOVA_r=6" } },
            { glob = "liboqs-0.17.0/src/sig/snova/sig_snova_SNOVA_V_B_AES.c", cflags = { "-Iliboqs-0.17.0/src/sig/snova/snova_SNOVA_V_B_AES_opt", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/snova/snova_snova_opt_16", "-DSNOVA_OPT=10", "-DSNOVA_NAME=SNOVA_V_B_AES", "-DSNOVA_v=40", "-DSNOVA_o=5", "-DSNOVA_q=16", "-DSNOVA_l=5", "-DSNOVA_r=6", "-DAESCTR" } },
            { glob = "liboqs-0.17.0/src/sig/snova/sig_snova_SNOVA_V_K.c", cflags = { "-Iliboqs-0.17.0/src/sig/snova/snova_SNOVA_V_K_opt", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/snova/snova_snova_opt_16", "-DSNOVA_OPT=10", "-DSNOVA_NAME=SNOVA_V_K", "-DSNOVA_v=40", "-DSNOVA_o=4", "-DSNOVA_q=16", "-DSNOVA_l=5", "-DSNOVA_r=8" } },
            { glob = "liboqs-0.17.0/src/sig/snova/sig_snova_SNOVA_V_K_AES.c", cflags = { "-Iliboqs-0.17.0/src/sig/snova/snova_SNOVA_V_K_AES_opt", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/snova/snova_snova_opt_16", "-DSNOVA_OPT=10", "-DSNOVA_NAME=SNOVA_V_K_AES", "-DSNOVA_v=40", "-DSNOVA_o=4", "-DSNOVA_q=16", "-DSNOVA_l=5", "-DSNOVA_r=8", "-DAESCTR" } },
            { glob = "liboqs-0.17.0/src/sig/snova/sig_snova_SNOVA_V_S.c", cflags = { "-Iliboqs-0.17.0/src/sig/snova/snova_SNOVA_V_S_opt", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/snova/snova_snova_opt_16", "-DSNOVA_OPT=10", "-DSNOVA_NAME=SNOVA_V_S", "-DSNOVA_v=40", "-DSNOVA_o=6", "-DSNOVA_q=16", "-DSNOVA_l=5" } },
            { glob = "liboqs-0.17.0/src/sig/snova/sig_snova_SNOVA_V_S_AES.c", cflags = { "-Iliboqs-0.17.0/src/sig/snova/snova_SNOVA_V_S_AES_opt", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/snova/snova_snova_opt_16", "-DSNOVA_OPT=10", "-DSNOVA_NAME=SNOVA_V_S_AES", "-DSNOVA_v=40", "-DSNOVA_o=6", "-DSNOVA_q=16", "-DSNOVA_l=5", "-DAESCTR" } },
            { glob = "liboqs-0.17.0/src/sig/sqisign/sig_sqisign_p324_3.c", cflags = { "-Iliboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_p324_3_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common", "-Iliboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common_ref", "-Iliboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common_p324_3", "-DSQISIGN_BUILD_TYPE_REF=ON", "-DSQISIGN_VARIANT=p324_3", "-DSQISIGN_GF_IMPL_REF=ON", "-DENABLE_SIGN=ON", "-DSQISIGN_NAMESPACE_GENERIC_AS_VARIANT=1" } },
            { glob = "liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common_p324_3/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_p324_3_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common", "-Iliboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common_ref", "-Iliboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common_p324_3", "-DSQISIGN_BUILD_TYPE_REF=ON", "-DSQISIGN_VARIANT=p324_3", "-DSQISIGN_GF_IMPL_REF=ON", "-DENABLE_SIGN=ON", "-DSQISIGN_NAMESPACE_GENERIC_AS_VARIANT=1" } },
            { glob = "liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_p324_3_ref/fp_p324_3.c", cflags = { "-Iliboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_p324_3_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common", "-Iliboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common_ref", "-Iliboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common_p324_3", "-DSQISIGN_BUILD_TYPE_REF=ON", "-DSQISIGN_VARIANT=p324_3", "-DSQISIGN_GF_IMPL_REF=ON", "-DENABLE_SIGN=ON", "-DSQISIGN_NAMESPACE_GENERIC_AS_VARIANT=1" } },
            { glob = "liboqs-0.17.0/src/sig/sqisign/sig_sqisign_p500_27.c", cflags = { "-Iliboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_p500_27_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common", "-Iliboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common_ref", "-Iliboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common_p500_27", "-DSQISIGN_BUILD_TYPE_REF=ON", "-DSQISIGN_VARIANT=p500_27", "-DSQISIGN_GF_IMPL_REF=ON", "-DENABLE_SIGN=ON", "-DSQISIGN_NAMESPACE_GENERIC_AS_VARIANT=1" } },
            { glob = "liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common_p500_27/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_p500_27_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common", "-Iliboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common_ref", "-Iliboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common_p500_27", "-DSQISIGN_BUILD_TYPE_REF=ON", "-DSQISIGN_VARIANT=p500_27", "-DSQISIGN_GF_IMPL_REF=ON", "-DENABLE_SIGN=ON", "-DSQISIGN_NAMESPACE_GENERIC_AS_VARIANT=1" } },
            { glob = "liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_p500_27_ref/fp_p500_27.c", cflags = { "-Iliboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_p500_27_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common", "-Iliboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common_ref", "-Iliboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common_p500_27", "-DSQISIGN_BUILD_TYPE_REF=ON", "-DSQISIGN_VARIANT=p500_27", "-DSQISIGN_GF_IMPL_REF=ON", "-DENABLE_SIGN=ON", "-DSQISIGN_NAMESPACE_GENERIC_AS_VARIANT=1" } },
            { glob = "liboqs-0.17.0/src/sig/sqisign/sig_sqisign_p664_17.c", cflags = { "-Iliboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_p664_17_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common", "-Iliboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common_ref", "-Iliboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common_p664_17", "-DSQISIGN_BUILD_TYPE_REF=ON", "-DSQISIGN_VARIANT=p664_17", "-DSQISIGN_GF_IMPL_REF=ON", "-DENABLE_SIGN=ON", "-DSQISIGN_NAMESPACE_GENERIC_AS_VARIANT=1" } },
            { glob = "liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common_p664_17/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_p664_17_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common", "-Iliboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common_ref", "-Iliboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common_p664_17", "-DSQISIGN_BUILD_TYPE_REF=ON", "-DSQISIGN_VARIANT=p664_17", "-DSQISIGN_GF_IMPL_REF=ON", "-DENABLE_SIGN=ON", "-DSQISIGN_NAMESPACE_GENERIC_AS_VARIANT=1" } },
            { glob = "liboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_p664_17_ref/fp_p664_17.c", cflags = { "-Iliboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_p664_17_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common", "-Iliboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common_ref", "-Iliboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common_p664_17", "-DSQISIGN_BUILD_TYPE_REF=ON", "-DSQISIGN_VARIANT=p664_17", "-DSQISIGN_GF_IMPL_REF=ON", "-DENABLE_SIGN=ON", "-DSQISIGN_NAMESPACE_GENERIC_AS_VARIANT=1" } },
            { glob = "liboqs-0.17.0/src/sig/uov/pqov_ov_III_pkc_ref/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/uov/pqov_ov_III_pkc_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-D_OV256_193_72", "-D_OV_PKC", "-D_UTILS_OQS_" } },
            { glob = "liboqs-0.17.0/src/sig/uov/sig_uov_ov_III_pkc.c", cflags = { "-Iliboqs-0.17.0/src/sig/uov/pqov_ov_III_pkc_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-D_OV256_193_72", "-D_OV_PKC", "-D_UTILS_OQS_" } },
            { glob = "liboqs-0.17.0/src/sig/uov/pqov_ov_III_pkc_skc_ref/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/uov/pqov_ov_III_pkc_skc_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-D_OV256_193_72", "-D_OV_PKC_SKC", "-D_UTILS_OQS_" } },
            { glob = "liboqs-0.17.0/src/sig/uov/sig_uov_ov_III_pkc_skc.c", cflags = { "-Iliboqs-0.17.0/src/sig/uov/pqov_ov_III_pkc_skc_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-D_OV256_193_72", "-D_OV_PKC_SKC", "-D_UTILS_OQS_" } },
            { glob = "liboqs-0.17.0/src/sig/uov/pqov_ov_III_ref/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/uov/pqov_ov_III_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-D_OV256_193_72", "-D_OV_CLASSIC", "-D_UTILS_OQS_" } },
            { glob = "liboqs-0.17.0/src/sig/uov/sig_uov_ov_III.c", cflags = { "-Iliboqs-0.17.0/src/sig/uov/pqov_ov_III_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-D_OV256_193_72", "-D_OV_CLASSIC", "-D_UTILS_OQS_" } },
            { glob = "liboqs-0.17.0/src/sig/uov/pqov_ov_Ip_pkc_ref/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/uov/pqov_ov_Ip_pkc_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-D_OV256_119_45", "-D_OV_PKC", "-D_UTILS_OQS_" } },
            { glob = "liboqs-0.17.0/src/sig/uov/sig_uov_ov_Ip_pkc.c", cflags = { "-Iliboqs-0.17.0/src/sig/uov/pqov_ov_Ip_pkc_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-D_OV256_119_45", "-D_OV_PKC", "-D_UTILS_OQS_" } },
            { glob = "liboqs-0.17.0/src/sig/uov/pqov_ov_Ip_pkc_skc_ref/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/uov/pqov_ov_Ip_pkc_skc_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-D_OV256_119_45", "-D_OV_PKC_SKC", "-D_UTILS_OQS_" } },
            { glob = "liboqs-0.17.0/src/sig/uov/sig_uov_ov_Ip_pkc_skc.c", cflags = { "-Iliboqs-0.17.0/src/sig/uov/pqov_ov_Ip_pkc_skc_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-D_OV256_119_45", "-D_OV_PKC_SKC", "-D_UTILS_OQS_" } },
            { glob = "liboqs-0.17.0/src/sig/uov/pqov_ov_Ip_ref/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/uov/pqov_ov_Ip_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-D_OV256_119_45", "-D_OV_CLASSIC", "-D_UTILS_OQS_" } },
            { glob = "liboqs-0.17.0/src/sig/uov/sig_uov_ov_Ip.c", cflags = { "-Iliboqs-0.17.0/src/sig/uov/pqov_ov_Ip_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-D_OV256_119_45", "-D_OV_CLASSIC", "-D_UTILS_OQS_" } },
            { glob = "liboqs-0.17.0/src/sig/uov/pqov_ov_Is_pkc_ref/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/uov/pqov_ov_Is_pkc_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-D_OV16_160_64", "-D_OV_PKC", "-D_UTILS_OQS_" } },
            { glob = "liboqs-0.17.0/src/sig/uov/sig_uov_ov_Is_pkc.c", cflags = { "-Iliboqs-0.17.0/src/sig/uov/pqov_ov_Is_pkc_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-D_OV16_160_64", "-D_OV_PKC", "-D_UTILS_OQS_" } },
            { glob = "liboqs-0.17.0/src/sig/uov/pqov_ov_Is_pkc_skc_ref/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/uov/pqov_ov_Is_pkc_skc_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-D_OV16_160_64", "-D_OV_PKC_SKC", "-D_UTILS_OQS_" } },
            { glob = "liboqs-0.17.0/src/sig/uov/sig_uov_ov_Is_pkc_skc.c", cflags = { "-Iliboqs-0.17.0/src/sig/uov/pqov_ov_Is_pkc_skc_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-D_OV16_160_64", "-D_OV_PKC_SKC", "-D_UTILS_OQS_" } },
            { glob = "liboqs-0.17.0/src/sig/uov/pqov_ov_Is_ref/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/uov/pqov_ov_Is_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-D_OV16_160_64", "-D_OV_CLASSIC", "-D_UTILS_OQS_" } },
            { glob = "liboqs-0.17.0/src/sig/uov/sig_uov_ov_Is.c", cflags = { "-Iliboqs-0.17.0/src/sig/uov/pqov_ov_Is_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-D_OV16_160_64", "-D_OV_CLASSIC", "-D_UTILS_OQS_" } },
            { glob = "liboqs-0.17.0/src/sig/uov/pqov_ov_V_pkc_ref/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/uov/pqov_ov_V_pkc_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-D_OV256_259_96", "-D_OV_PKC", "-D_UTILS_OQS_" } },
            { glob = "liboqs-0.17.0/src/sig/uov/sig_uov_ov_V_pkc.c", cflags = { "-Iliboqs-0.17.0/src/sig/uov/pqov_ov_V_pkc_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-D_OV256_259_96", "-D_OV_PKC", "-D_UTILS_OQS_" } },
            { glob = "liboqs-0.17.0/src/sig/uov/pqov_ov_V_pkc_skc_ref/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/uov/pqov_ov_V_pkc_skc_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-D_OV256_259_96", "-D_OV_PKC_SKC", "-D_UTILS_OQS_" } },
            { glob = "liboqs-0.17.0/src/sig/uov/sig_uov_ov_V_pkc_skc.c", cflags = { "-Iliboqs-0.17.0/src/sig/uov/pqov_ov_V_pkc_skc_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-D_OV256_259_96", "-D_OV_PKC_SKC", "-D_UTILS_OQS_" } },
            { glob = "liboqs-0.17.0/src/sig/uov/pqov_ov_V_ref/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/uov/pqov_ov_V_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-D_OV256_259_96", "-D_OV_CLASSIC", "-D_UTILS_OQS_" } },
            { glob = "liboqs-0.17.0/src/sig/uov/sig_uov_ov_V.c", cflags = { "-Iliboqs-0.17.0/src/sig/uov/pqov_ov_V_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-D_OV256_259_96", "-D_OV_CLASSIC", "-D_UTILS_OQS_" } },
            { glob = "mcpp_generated/w/g1/*.c", cflags = { "-Iliboqs-0.17.0/src/common/sha3/xkcp_low/KeccakP-1600/plain-64bits" } },
            { glob = "mcpp_generated/w/g3/*.c", cflags = { "-Iliboqs-0.17.0/src/kem/hqc/pqc-hqc_hqc-1_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/kem/hqc/pqc-hqc_hqc_shims", "-Iliboqs-0.17.0/src/kem/hqc/pqc-hqc_hqc_common", "-Iliboqs-0.17.0/src/kem/hqc/pqc-hqc_hqc_ref_common" } },
            { glob = "mcpp_generated/w/g4/*.c", cflags = { "-Iliboqs-0.17.0/src/kem/hqc/pqc-hqc_hqc-3_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/kem/hqc/pqc-hqc_hqc_shims", "-Iliboqs-0.17.0/src/kem/hqc/pqc-hqc_hqc_common", "-Iliboqs-0.17.0/src/kem/hqc/pqc-hqc_hqc_ref_common" } },
            { glob = "mcpp_generated/w/g5/*.c", cflags = { "-Iliboqs-0.17.0/src/kem/hqc/pqc-hqc_hqc-5_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/kem/hqc/pqc-hqc_hqc_shims", "-Iliboqs-0.17.0/src/kem/hqc/pqc-hqc_hqc_common", "-Iliboqs-0.17.0/src/kem/hqc/pqc-hqc_hqc_ref_common" } },
            { glob = "mcpp_generated/w/g6/*.c", cflags = { "-Iliboqs-0.17.0/src/kem/ml_kem/mlkem-native_ml-kem-1024_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "mcpp_generated/w/g7/*.c", cflags = { "-Iliboqs-0.17.0/src/kem/ml_kem/mlkem-native_ml-kem-512_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "mcpp_generated/w/g8/*.c", cflags = { "-Iliboqs-0.17.0/src/kem/ml_kem/mlkem-native_ml-kem-768_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "mcpp_generated/w/g9/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/ml_dsa/mldsa-native_ml-dsa-44_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "mcpp_generated/w/g10/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/ml_dsa/mldsa-native_ml-dsa-65_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "mcpp_generated/w/g11/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/ml_dsa/mldsa-native_ml-dsa-87_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims" } },
            { glob = "mcpp_generated/w/g12/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom3_cat1_gf16_fast_ct_default", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom_common" } },
            { glob = "mcpp_generated/w/g13/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom3_cat1_gf16_fast_ot_default", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom_common" } },
            { glob = "mcpp_generated/w/g14/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom3_cat1_gf16_short_ct_default", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom_common" } },
            { glob = "mcpp_generated/w/g15/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom3_cat1_gf16_short_ot_default", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom_common" } },
            { glob = "mcpp_generated/w/g16/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom3_cat1_gf2_shorter_ct_default", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom_common" } },
            { glob = "mcpp_generated/w/g17/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom3_cat1_gf2_shorter_ot_default", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom_common" } },
            { glob = "mcpp_generated/w/g18/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom3_cat3_gf16_fast_ct_default", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom_common" } },
            { glob = "mcpp_generated/w/g19/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom3_cat3_gf16_fast_ot_default", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom_common" } },
            { glob = "mcpp_generated/w/g20/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom3_cat3_gf16_short_ct_default", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom_common" } },
            { glob = "mcpp_generated/w/g21/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom3_cat3_gf16_short_ot_default", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom_common" } },
            { glob = "mcpp_generated/w/g22/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom3_cat3_gf2_shorter_ct_default", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom_common" } },
            { glob = "mcpp_generated/w/g23/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom3_cat3_gf2_shorter_ot_default", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom_common" } },
            { glob = "mcpp_generated/w/g24/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom3_cat5_gf16_fast_ct_default", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom_common" } },
            { glob = "mcpp_generated/w/g25/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom3_cat5_gf16_fast_ot_default", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom_common" } },
            { glob = "mcpp_generated/w/g26/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom3_cat5_gf16_short_ct_default", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom_common" } },
            { glob = "mcpp_generated/w/g27/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom3_cat5_gf16_short_ot_default", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom_common" } },
            { glob = "mcpp_generated/w/g28/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom3_cat5_gf2_shorter_ct_default", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom_common" } },
            { glob = "mcpp_generated/w/g29/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom3_cat5_gf2_shorter_ot_default", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/mqom/mqom_mqom_common" } },
            { glob = "mcpp_generated/w/g30/*.c", cflags = { "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/qruov/qruov_qruov_common", "-Iliboqs-0.17.0/src/sig/qruov/qruov_qruov_ref" } },
            { glob = "mcpp_generated/w/g31/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/snova/snova_SNOVA_I_K_opt", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/snova/snova_snova_opt_16" } },
            { glob = "mcpp_generated/w/g32/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/snova/snova_SNOVA_I_K_AES_opt", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/snova/snova_snova_opt_16" } },
            { glob = "mcpp_generated/w/g33/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/snova/snova_SNOVA_I_B_opt", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/snova/snova_snova_opt_16" } },
            { glob = "mcpp_generated/w/g34/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/snova/snova_SNOVA_I_B_AES_opt", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/snova/snova_snova_opt_16" } },
            { glob = "mcpp_generated/w/g35/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/snova/snova_SNOVA_I_S_opt", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/snova/snova_snova_opt_16" } },
            { glob = "mcpp_generated/w/g36/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/snova/snova_SNOVA_I_S_AES_opt", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/snova/snova_snova_opt_16" } },
            { glob = "mcpp_generated/w/g37/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/snova/snova_SNOVA_III_K_opt", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/snova/snova_snova_opt_16" } },
            { glob = "mcpp_generated/w/g38/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/snova/snova_SNOVA_III_K_AES_opt", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/snova/snova_snova_opt_16" } },
            { glob = "mcpp_generated/w/g39/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/snova/snova_SNOVA_III_B_opt", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/snova/snova_snova_opt_16" } },
            { glob = "mcpp_generated/w/g40/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/snova/snova_SNOVA_III_B_AES_opt", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/snova/snova_snova_opt_16" } },
            { glob = "mcpp_generated/w/g41/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/snova/snova_SNOVA_III_S_opt", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/snova/snova_snova_opt_16" } },
            { glob = "mcpp_generated/w/g42/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/snova/snova_SNOVA_III_S_AES_opt", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/snova/snova_snova_opt_16" } },
            { glob = "mcpp_generated/w/g43/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/snova/snova_SNOVA_V_K_opt", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/snova/snova_snova_opt_16" } },
            { glob = "mcpp_generated/w/g44/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/snova/snova_SNOVA_V_K_AES_opt", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/snova/snova_snova_opt_16" } },
            { glob = "mcpp_generated/w/g45/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/snova/snova_SNOVA_V_B_opt", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/snova/snova_snova_opt_16" } },
            { glob = "mcpp_generated/w/g46/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/snova/snova_SNOVA_V_B_AES_opt", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/snova/snova_snova_opt_16" } },
            { glob = "mcpp_generated/w/g47/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/snova/snova_SNOVA_V_S_opt", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/snova/snova_snova_opt_16" } },
            { glob = "mcpp_generated/w/g48/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/snova/snova_SNOVA_V_S_AES_opt", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/snova/snova_snova_opt_16" } },
            { glob = "mcpp_generated/w/g49/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_p324_3_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common", "-Iliboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common_ref", "-Iliboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common_p324_3" } },
            { glob = "mcpp_generated/w/g50/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_p500_27_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common", "-Iliboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common_ref", "-Iliboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common_p500_27" } },
            { glob = "mcpp_generated/w/g51/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_p664_17_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common", "-Iliboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common_ref", "-Iliboqs-0.17.0/src/sig/sqisign/the-sqisign_sqisign_common_p664_17" } },
        },
        target_cfg      = {
            ['cfg(any(os = "linux", os = "macos"))'] = {
                sources = {
                    "liboqs-0.17.0/src/kem/bike/kem_bike.c",
                    "liboqs-0.17.0/src/sig/sdith/sdith_l1_gf2_fast_cipherpow_ref/api.c",
                    "liboqs-0.17.0/src/sig/sdith/sig_sdith_l1_gf2_fast_cipherpow.c",
                    "liboqs-0.17.0/src/sig/sdith/sdith_l1_gf2_fast_ref/api.c",
                    "liboqs-0.17.0/src/sig/sdith/sig_sdith_l1_gf2_fast.c",
                    "liboqs-0.17.0/src/sig/sdith/sdith_l1_gf2_short_cipherpow_ref/api.c",
                    "liboqs-0.17.0/src/sig/sdith/sig_sdith_l1_gf2_short_cipherpow.c",
                    "liboqs-0.17.0/src/sig/sdith/sdith_l1_gf2_short_ref/api.c",
                    "liboqs-0.17.0/src/sig/sdith/sig_sdith_l1_gf2_short.c",
                    "liboqs-0.17.0/src/sig/sdith/sdith_l3_gf2_fast_cipherpow_ref/api.c",
                    "liboqs-0.17.0/src/sig/sdith/sig_sdith_l3_gf2_fast_cipherpow.c",
                    "liboqs-0.17.0/src/sig/sdith/sdith_l3_gf2_fast_ref/api.c",
                    "liboqs-0.17.0/src/sig/sdith/sig_sdith_l3_gf2_fast.c",
                    "liboqs-0.17.0/src/sig/sdith/sdith_l3_gf2_short_cipherpow_ref/api.c",
                    "liboqs-0.17.0/src/sig/sdith/sig_sdith_l3_gf2_short_cipherpow.c",
                    "liboqs-0.17.0/src/sig/sdith/sdith_l3_gf2_short_ref/api.c",
                    "liboqs-0.17.0/src/sig/sdith/sig_sdith_l3_gf2_short.c",
                    "liboqs-0.17.0/src/sig/sdith/sdith_l5_gf2_fast_cipherpow_ref/api.c",
                    "liboqs-0.17.0/src/sig/sdith/sig_sdith_l5_gf2_fast_cipherpow.c",
                    "liboqs-0.17.0/src/sig/sdith/sdith_l5_gf2_fast_ref/api.c",
                    "liboqs-0.17.0/src/sig/sdith/sig_sdith_l5_gf2_fast.c",
                    "liboqs-0.17.0/src/sig/sdith/sdith_l5_gf2_short_cipherpow_ref/api.c",
                    "liboqs-0.17.0/src/sig/sdith/sig_sdith_l5_gf2_short_cipherpow.c",
                    "liboqs-0.17.0/src/sig/sdith/sdith_l5_gf2_short_ref/api.c",
                    "liboqs-0.17.0/src/sig/sdith/sig_sdith_l5_gf2_short.c",
                    "liboqs-0.17.0/src/sig/sdith/sdith_sdith_common/*.c",
                    "mcpp_generated/w/g2/*.c",
                },
                flags = {
                    { glob = "liboqs-0.17.0/src/sig/sdith/sdith_l1_gf2_fast_cipherpow_ref/api.c", cflags = { "-Iliboqs-0.17.0/src/sig/sdith/sdith_l1_gf2_fast_cipherpow_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/sdith/sdith_sdith_common_headers" } },
                    { glob = "liboqs-0.17.0/src/sig/sdith/sig_sdith_l1_gf2_fast_cipherpow.c", cflags = { "-Iliboqs-0.17.0/src/sig/sdith/sdith_l1_gf2_fast_cipherpow_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/sdith/sdith_sdith_common_headers" } },
                    { glob = "liboqs-0.17.0/src/sig/sdith/sdith_l1_gf2_fast_ref/api.c", cflags = { "-Iliboqs-0.17.0/src/sig/sdith/sdith_l1_gf2_fast_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/sdith/sdith_sdith_common_headers" } },
                    { glob = "liboqs-0.17.0/src/sig/sdith/sig_sdith_l1_gf2_fast.c", cflags = { "-Iliboqs-0.17.0/src/sig/sdith/sdith_l1_gf2_fast_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/sdith/sdith_sdith_common_headers" } },
                    { glob = "liboqs-0.17.0/src/sig/sdith/sdith_l1_gf2_short_cipherpow_ref/api.c", cflags = { "-Iliboqs-0.17.0/src/sig/sdith/sdith_l1_gf2_short_cipherpow_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/sdith/sdith_sdith_common_headers" } },
                    { glob = "liboqs-0.17.0/src/sig/sdith/sig_sdith_l1_gf2_short_cipherpow.c", cflags = { "-Iliboqs-0.17.0/src/sig/sdith/sdith_l1_gf2_short_cipherpow_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/sdith/sdith_sdith_common_headers" } },
                    { glob = "liboqs-0.17.0/src/sig/sdith/sdith_l1_gf2_short_ref/api.c", cflags = { "-Iliboqs-0.17.0/src/sig/sdith/sdith_l1_gf2_short_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/sdith/sdith_sdith_common_headers" } },
                    { glob = "liboqs-0.17.0/src/sig/sdith/sig_sdith_l1_gf2_short.c", cflags = { "-Iliboqs-0.17.0/src/sig/sdith/sdith_l1_gf2_short_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/sdith/sdith_sdith_common_headers" } },
                    { glob = "liboqs-0.17.0/src/sig/sdith/sdith_l3_gf2_fast_cipherpow_ref/api.c", cflags = { "-Iliboqs-0.17.0/src/sig/sdith/sdith_l3_gf2_fast_cipherpow_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/sdith/sdith_sdith_common_headers" } },
                    { glob = "liboqs-0.17.0/src/sig/sdith/sig_sdith_l3_gf2_fast_cipherpow.c", cflags = { "-Iliboqs-0.17.0/src/sig/sdith/sdith_l3_gf2_fast_cipherpow_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/sdith/sdith_sdith_common_headers" } },
                    { glob = "liboqs-0.17.0/src/sig/sdith/sdith_l3_gf2_fast_ref/api.c", cflags = { "-Iliboqs-0.17.0/src/sig/sdith/sdith_l3_gf2_fast_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/sdith/sdith_sdith_common_headers" } },
                    { glob = "liboqs-0.17.0/src/sig/sdith/sig_sdith_l3_gf2_fast.c", cflags = { "-Iliboqs-0.17.0/src/sig/sdith/sdith_l3_gf2_fast_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/sdith/sdith_sdith_common_headers" } },
                    { glob = "liboqs-0.17.0/src/sig/sdith/sdith_l3_gf2_short_cipherpow_ref/api.c", cflags = { "-Iliboqs-0.17.0/src/sig/sdith/sdith_l3_gf2_short_cipherpow_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/sdith/sdith_sdith_common_headers" } },
                    { glob = "liboqs-0.17.0/src/sig/sdith/sig_sdith_l3_gf2_short_cipherpow.c", cflags = { "-Iliboqs-0.17.0/src/sig/sdith/sdith_l3_gf2_short_cipherpow_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/sdith/sdith_sdith_common_headers" } },
                    { glob = "liboqs-0.17.0/src/sig/sdith/sdith_l3_gf2_short_ref/api.c", cflags = { "-Iliboqs-0.17.0/src/sig/sdith/sdith_l3_gf2_short_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/sdith/sdith_sdith_common_headers" } },
                    { glob = "liboqs-0.17.0/src/sig/sdith/sig_sdith_l3_gf2_short.c", cflags = { "-Iliboqs-0.17.0/src/sig/sdith/sdith_l3_gf2_short_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/sdith/sdith_sdith_common_headers" } },
                    { glob = "liboqs-0.17.0/src/sig/sdith/sdith_l5_gf2_fast_cipherpow_ref/api.c", cflags = { "-Iliboqs-0.17.0/src/sig/sdith/sdith_l5_gf2_fast_cipherpow_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/sdith/sdith_sdith_common_headers" } },
                    { glob = "liboqs-0.17.0/src/sig/sdith/sig_sdith_l5_gf2_fast_cipherpow.c", cflags = { "-Iliboqs-0.17.0/src/sig/sdith/sdith_l5_gf2_fast_cipherpow_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/sdith/sdith_sdith_common_headers" } },
                    { glob = "liboqs-0.17.0/src/sig/sdith/sdith_l5_gf2_fast_ref/api.c", cflags = { "-Iliboqs-0.17.0/src/sig/sdith/sdith_l5_gf2_fast_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/sdith/sdith_sdith_common_headers" } },
                    { glob = "liboqs-0.17.0/src/sig/sdith/sig_sdith_l5_gf2_fast.c", cflags = { "-Iliboqs-0.17.0/src/sig/sdith/sdith_l5_gf2_fast_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/sdith/sdith_sdith_common_headers" } },
                    { glob = "liboqs-0.17.0/src/sig/sdith/sdith_l5_gf2_short_cipherpow_ref/api.c", cflags = { "-Iliboqs-0.17.0/src/sig/sdith/sdith_l5_gf2_short_cipherpow_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/sdith/sdith_sdith_common_headers" } },
                    { glob = "liboqs-0.17.0/src/sig/sdith/sig_sdith_l5_gf2_short_cipherpow.c", cflags = { "-Iliboqs-0.17.0/src/sig/sdith/sdith_l5_gf2_short_cipherpow_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/sdith/sdith_sdith_common_headers" } },
                    { glob = "liboqs-0.17.0/src/sig/sdith/sdith_l5_gf2_short_ref/api.c", cflags = { "-Iliboqs-0.17.0/src/sig/sdith/sdith_l5_gf2_short_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/sdith/sdith_sdith_common_headers" } },
                    { glob = "liboqs-0.17.0/src/sig/sdith/sig_sdith_l5_gf2_short.c", cflags = { "-Iliboqs-0.17.0/src/sig/sdith/sdith_l5_gf2_short_ref", "-Iliboqs-0.17.0/src/common/pqclean_shims", "-Iliboqs-0.17.0/src/sig/sdith/sdith_sdith_common_headers" } },
                    { glob = "liboqs-0.17.0/src/sig/sdith/sdith_sdith_common/*.c", cflags = { "-Iliboqs-0.17.0/src/sig/sdith/sdith_sdith_common", "-DSDITH3_FOR_LIBOQS", "-DONLY_REF_IMPLEMENTATION", "-DAPPLY_NAMESPACE=oqs_sig_private_sdith_ref_" } },
                    { glob = "mcpp_generated/w/g2/*.c", cflags = { "-Iliboqs-0.17.0/src/kem/bike/additional_r4" } },
                },
            },
            ['cfg(compiler = "msvc")'] = { cflags = { "/std:c17", "/wd4146", "/FImcpp_liboqs_names.h" } },
            ['cfg(not(compiler = "msvc"))'] = { cflags = { "-include", "mcpp_liboqs_names.h" } },
        },
        windows = {
            sources = { "mcpp_generated/win/int128.c" },
            runtime = { libraries = { "bcrypt" } },
        },
    },
}
