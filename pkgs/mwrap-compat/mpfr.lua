-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.mpfr -- GNU MPFR 4.2.2, multiple-precision floating point with correct rounding, on compat.gmp.
--
-- The sources of upstream's src/Makefile.am, compiled by mcpp; no configure. config.h holds what configure finds,
-- decided by the preprocessor; mparam.h is the generic thresholds; get_patches.c is what tools/get_patches.sh writes
-- for a release without patches. Thread safe (thread-local caches and flags). Off: decimal and __float128 conversions
-- (MPFR_WANT_DECIMAL_FLOATS, MPFR_WANT_FLOAT128), which only some compilers have, and GMP internals.
--
-- mpfr.h and mpf2mpfr.h are forwarding headers: upstream's src/ holds the private headers beside them, so it stays off
-- the consumers' include path.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "mpfr",
    description = "GNU MPFR: multiple-precision floating-point computations with correct rounding (static)",
    licenses    = { "LGPL-3.0-or-later" },
    repo        = "https://www.mpfr.org/",
    type        = "package",

    xpm = {
        linux = {
            ["4.2.2"] = {
                url = {
                    GLOBAL = "https://mirrors.kernel.org/gnu/mpfr/mpfr-4.2.2.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/mpfr/releases/download/4.2.2/mpfr-4.2.2.tar.gz",
                },
                sha256 = "826cbb24610bd193f36fde172233fb8c009f3f5c2ad99f644d0dea2e16a20e42",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language             = "c++23",
        import_std           = false,
        c_standard           = "c11",
        license_files        = { "*/COPYING", "*/COPYING.LESSER" },
        include_dirs         = { "mcpp_generated/include", "mcpp_generated/config", "*/src" },
        private_include_dirs = { "mcpp_generated/config", "*/src" },
        cflags               = { "-DHAVE_CONFIG_H", "-w" },
        generated_files      = {
            ["mcpp_generated/include/mpfr.h"] = [==[
#include "../../mpfr-4.2.2/src/mpfr.h"
]==],
            ["mcpp_generated/include/mpf2mpfr.h"] = [==[
#include "../../mpfr-4.2.2/src/mpf2mpfr.h"
]==],
            ["mcpp_generated/config/config.h"] = [==[
#ifndef MCPP_MPFR_CONFIG_H
#define MCPP_MPFR_CONFIG_H
/* What upstream's configure finds, decided by the preprocessor for the three platforms. Decimal and __float128
   support stay off: they exist with some compilers only. GMP's internals are not used. */
#define HAVE_STDIO_H 1
#define HAVE_INTTYPES_H 1
#define HAVE_STDINT_H 1
#define HAVE_LITTLE_ENDIAN 1
#define HAVE_LOCALE_H 1
#define HAVE_WCHAR_H 1
#define HAVE_STDARG 1
#define HAVE_STRUCT_LCONV_DECIMAL_POINT 1
#define HAVE_STRUCT_LCONV_THOUSANDS_SEP 1
#define HAVE_UINTPTR_T 1
#define HAVE_VA_COPY 1
#define HAVE_SETLOCALE 1
#define HAVE_SIGNAL 1
#define HAVE_LONG_LONG 1
#define HAVE_INTMAX_T 1
#define MPFR_HAVE_INTMAX_MAX 1
#define HAVE_SUBNORM_DBL 1
#define HAVE_SUBNORM_FLT 1
#define HAVE_SIGNEDZ 1
#define HAVE_ROUND 1
#define HAVE_TRUNC 1
#define HAVE_FLOOR 1
#define HAVE_CEIL 1
#define HAVE_NEARBYINT 1
#define HAVE_DOUBLE_IEEE_LITTLE_ENDIAN 1
#define HAVE_ALLOCA 1
#define PRINTF_L 1
#define PRINTF_T 1
#define PRINTF_A 1
#define MPFR_LONG_WITHIN_LIMB 1
#define MPFR_INTMAX_WITHIN_LIMB 1
#define MPFR_USE_STATIC_ASSERT 1
#define MPFR_USE_THREAD_SAFE 1
#define MPFR_HAVE_FESETROUND 1

#if defined(_MSC_VER) || (defined(__APPLE__) && defined(__aarch64__))
#define HAVE_LDOUBLE_IS_DOUBLE 1
#elif defined(__x86_64__)
#define HAVE_LDOUBLE_IEEE_EXT_LITTLE 1
#elif defined(__aarch64__)
#define HAVE_LDOUBLE_IEEE_QUAD_LITTLE 1
#endif

#if !defined(_MSC_VER)
#define MPFR_USE_C11_THREAD_SAFE 1
#define HAVE_ALLOCA_H 1
#define HAVE_CLOCK_GETTIME 1
#define HAVE_GETTIMEOFDAY 1
#define HAVE_SIGACTION 1
#define HAVE_ATTRIBUTE_MODE 1
#define PRINTF_GROUPFLAG 1
#define MPFR_HAVE_NORETURN 1
#define MPFR_HAVE_BUILTIN_UNREACHABLE 1
#define MPFR_HAVE_CONSTRUCTOR_ATTR 1
#endif
#endif
]==],
            ["mcpp_generated/config/mparam.h"] = [==[
#define MPFR_TUNE_CASE "default"
#include "generic/mparam.h"
]==],
            ["mcpp_generated/get_patches.c"] = [==[
#include "mpfr-impl.h"

const char *
mpfr_get_patches (void)
{
  return "";
}
]==],
        },
        sources              = {
            "*/src/exceptions.c",
            "*/src/extract.c",
            "*/src/uceil_exp2.c",
            "*/src/uceil_log2.c",
            "*/src/ufloor_log2.c",
            "*/src/add.c",
            "*/src/add1.c",
            "*/src/add_ui.c",
            "*/src/agm.c",
            "*/src/clear.c",
            "*/src/cmp.c",
            "*/src/cmpabs.c",
            "*/src/cmp_si.c",
            "*/src/cmp_ui.c",
            "*/src/comparisons.c",
            "*/src/div_2exp.c",
            "*/src/div_2si.c",
            "*/src/div_2ui.c",
            "*/src/div.c",
            "*/src/div_ui.c",
            "*/src/dot.c",
            "*/src/dump.c",
            "*/src/eq.c",
            "*/src/exp10.c",
            "*/src/exp2.c",
            "*/src/exp3.c",
            "*/src/exp.c",
            "*/src/frac.c",
            "*/src/frexp.c",
            "*/src/get_d.c",
            "*/src/get_exp.c",
            "*/src/get_str.c",
            "*/src/init.c",
            "*/src/inp_str.c",
            "*/src/isinteger.c",
            "*/src/isinf.c",
            "*/src/isnan.c",
            "*/src/isnum.c",
            "*/src/const_log2.c",
            "*/src/log.c",
            "*/src/modf.c",
            "*/src/mul_2exp.c",
            "*/src/mul_2si.c",
            "*/src/mul_2ui.c",
            "*/src/mul.c",
            "*/src/mul_ui.c",
            "*/src/neg.c",
            "*/src/next.c",
            "*/src/out_str.c",
            "*/src/printf.c",
            "*/src/vasprintf.c",
            "*/src/const_pi.c",
            "*/src/pow.c",
            "*/src/pow_si.c",
            "*/src/pow_ui.c",
            "*/src/pow_sj.c",
            "*/src/pow_uj.c",
            "*/src/print_raw.c",
            "*/src/print_rnd_mode.c",
            "*/src/reldiff.c",
            "*/src/round_prec.c",
            "*/src/set.c",
            "*/src/setmax.c",
            "*/src/setmin.c",
            "*/src/set_d.c",
            "*/src/set_dfl_prec.c",
            "*/src/set_exp.c",
            "*/src/set_rnd.c",
            "*/src/set_f.c",
            "*/src/set_prc_raw.c",
            "*/src/set_prec.c",
            "*/src/set_q.c",
            "*/src/set_si.c",
            "*/src/set_str.c",
            "*/src/set_str_raw.c",
            "*/src/set_ui.c",
            "*/src/set_z.c",
            "*/src/sqrt.c",
            "*/src/sqrt_ui.c",
            "*/src/sub.c",
            "*/src/sub1.c",
            "*/src/sub_ui.c",
            "*/src/rint.c",
            "*/src/ui_div.c",
            "*/src/ui_sub.c",
            "*/src/urandom.c",
            "*/src/urandomb.c",
            "*/src/get_z_2exp.c",
            "*/src/swap.c",
            "*/src/factorial.c",
            "*/src/cosh.c",
            "*/src/sinh.c",
            "*/src/tanh.c",
            "*/src/sinh_cosh.c",
            "*/src/acosh.c",
            "*/src/asinh.c",
            "*/src/atanh.c",
            "*/src/atan.c",
            "*/src/cmp2.c",
            "*/src/exp_2.c",
            "*/src/asin.c",
            "*/src/const_euler.c",
            "*/src/cos.c",
            "*/src/sin.c",
            "*/src/tan.c",
            "*/src/fma.c",
            "*/src/fms.c",
            "*/src/hypot.c",
            "*/src/log1p.c",
            "*/src/expm1.c",
            "*/src/log2.c",
            "*/src/log2p1.c",
            "*/src/log10.c",
            "*/src/log10p1.c",
            "*/src/ui_pow.c",
            "*/src/ui_pow_ui.c",
            "*/src/minmax.c",
            "*/src/dim.c",
            "*/src/signbit.c",
            "*/src/copysign.c",
            "*/src/setsign.c",
            "*/src/gmp_op.c",
            "*/src/init2.c",
            "*/src/acos.c",
            "*/src/sin_cos.c",
            "*/src/set_nan.c",
            "*/src/set_inf.c",
            "*/src/set_zero.c",
            "*/src/powerof2.c",
            "*/src/gamma.c",
            "*/src/set_ld.c",
            "*/src/get_ld.c",
            "*/src/cbrt.c",
            "*/src/volatile.c",
            "*/src/fits_sshort.c",
            "*/src/fits_sint.c",
            "*/src/fits_slong.c",
            "*/src/fits_ushort.c",
            "*/src/fits_uint.c",
            "*/src/fits_ulong.c",
            "*/src/fits_uintmax.c",
            "*/src/fits_intmax.c",
            "*/src/get_si.c",
            "*/src/get_ui.c",
            "*/src/zeta.c",
            "*/src/cmp_d.c",
            "*/src/erf.c",
            "*/src/inits.c",
            "*/src/inits2.c",
            "*/src/clears.c",
            "*/src/sgn.c",
            "*/src/check.c",
            "*/src/sub1sp.c",
            "*/src/version.c",
            "*/src/mpn_exp.c",
            "*/src/mpfr-gmp.c",
            "*/src/mp_clz_tab.c",
            "*/src/sum.c",
            "*/src/add1sp.c",
            "*/src/free_cache.c",
            "*/src/si_op.c",
            "*/src/cmp_ld.c",
            "*/src/set_ui_2exp.c",
            "*/src/set_si_2exp.c",
            "*/src/set_uj.c",
            "*/src/set_sj.c",
            "*/src/get_sj.c",
            "*/src/get_uj.c",
            "*/src/get_z.c",
            "*/src/iszero.c",
            "*/src/cache.c",
            "*/src/sqr.c",
            "*/src/int_ceil_log2.c",
            "*/src/isqrt.c",
            "*/src/strtofr.c",
            "*/src/pow_z.c",
            "*/src/logging.c",
            "*/src/mulders.c",
            "*/src/get_f.c",
            "*/src/round_p.c",
            "*/src/erfc.c",
            "*/src/atan2.c",
            "*/src/atan2u.c",
            "*/src/subnormal.c",
            "*/src/const_catalan.c",
            "*/src/root.c",
            "*/src/sec.c",
            "*/src/csc.c",
            "*/src/cot.c",
            "*/src/eint.c",
            "*/src/sech.c",
            "*/src/csch.c",
            "*/src/coth.c",
            "*/src/round_near_x.c",
            "*/src/constant.c",
            "*/src/abort_prec_max.c",
            "*/src/stack_interface.c",
            "*/src/lngamma.c",
            "*/src/zeta_ui.c",
            "*/src/set_d64.c",
            "*/src/get_d64.c",
            "*/src/jn.c",
            "*/src/yn.c",
            "*/src/rem1.c",
            "*/src/add_d.c",
            "*/src/sub_d.c",
            "*/src/d_sub.c",
            "*/src/mul_d.c",
            "*/src/div_d.c",
            "*/src/d_div.c",
            "*/src/li2.c",
            "*/src/rec_sqrt.c",
            "*/src/min_prec.c",
            "*/src/buildopt.c",
            "*/src/digamma.c",
            "*/src/bernoulli.c",
            "*/src/isregular.c",
            "*/src/set_flt.c",
            "*/src/get_flt.c",
            "*/src/scale2.c",
            "*/src/set_z_2exp.c",
            "*/src/ai.c",
            "*/src/gammaonethird.c",
            "*/src/grandom.c",
            "*/src/fpif.c",
            "*/src/set_float128.c",
            "*/src/get_float128.c",
            "*/src/rndna.c",
            "*/src/nrandom.c",
            "*/src/random_deviate.c",
            "*/src/erandom.c",
            "*/src/mpfr-mini-gmp.c",
            "*/src/fmma.c",
            "*/src/log_ui.c",
            "*/src/gamma_inc.c",
            "*/src/ubf.c",
            "*/src/beta.c",
            "*/src/odd_p.c",
            "*/src/get_q.c",
            "*/src/pool.c",
            "*/src/total_order.c",
            "*/src/set_d128.c",
            "*/src/get_d128.c",
            "*/src/nbits_ulong.c",
            "*/src/cmpabs_ui.c",
            "*/src/sinu.c",
            "*/src/cosu.c",
            "*/src/tanu.c",
            "*/src/fmod_ui.c",
            "*/src/acosu.c",
            "*/src/asinu.c",
            "*/src/atanu.c",
            "*/src/compound.c",
            "*/src/exp2m1.c",
            "*/src/exp10m1.c",
            "*/src/powr.c",
            "mcpp_generated/get_patches.c",
        },
        windows              = { cflags = { "-D_CRT_SECURE_NO_WARNINGS" } },
        linux                = { cflags = { "-fPIC" } },
        macosx               = { cflags = { "-fPIC" } },
        target_cfg           = { ['cfg(compiler = "msvc")'] = { cflags = { "/std:c17" } } },
        targets              = { mpfr = { kind = "lib" } },
        deps                 = { ["compat.gmp"] = "^6.3.0" },
    },
}
