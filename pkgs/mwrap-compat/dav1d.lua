-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- compat.dav1d -- dav1d 1.5.5, the AV1 decoder of VideoLAN (BSD-2-Clause), both bit depths (8 and 16 bits per
-- component), built as a static library from the source list of src/meson.build.
--
-- No assembly (HAVE_ASM 0): the x86 routines are written for NASM, which a build here must not need, and the Arm
-- ones are not enabled. The C code is upstream's own; it decodes several times slower than a build with assembly.
--
-- Upstream compiles each *_tmpl.c once for each bit depth with -DBITDEPTH; here a generated unit for each pair
-- defines it and includes the source. config.h and vcs_version.h, which meson writes, are generated_files.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "dav1d",
    description = "dav1d: AV1 video decoder, C code only (static)",
    licenses    = { "BSD-2-Clause" },
    repo        = "https://code.videolan.org/videolan/dav1d",
    type        = "package",

    xpm = {
        linux = {
            ["1.5.5"] = {
                url    = {
                    GLOBAL = "https://downloads.videolan.org/pub/videolan/dav1d/1.5.5/dav1d-1.5.5.tar.xz",
                    CN     = "https://gitcode.com/mcpp-res/dav1d/releases/download/1.5.5/dav1d-1.5.5.tar.xz",
                },
                sha256 = "ca96b1d0ba3f01f55de7231d775892b64994ba061aaeeaaa4f662a390b3abf9e",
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
        c_standard      = "c11",
        license_files   = { "*/COPYING" },
        generated_files = {
            ["mcpp_generated/private/config.h"] = [==[
/* compat.dav1d: what upstream's meson.build would write, decided by the preprocessor. No assembly: HAVE_ASM 0. */
#ifndef MCPP_DAV1D_CONFIG_H
#define MCPP_DAV1D_CONFIG_H

#define CONFIG_8BPC 1
#define CONFIG_16BPC 1
#define CONFIG_LOG 1
#define CONFIG_ASM_DEBUG 0
#define HAVE_ASM 0
#define TRIM_DSP_FUNCTIONS 0
#define ENDIANNESS_BIG 0
#define HAVE_C11_GENERIC 1

#if defined(__aarch64__) || defined(_M_ARM64)
#define ARCH_AARCH64 1
#else
#define ARCH_AARCH64 0
#endif
#if defined(__x86_64__) || defined(_M_X64)
#define ARCH_X86_64 1
#else
#define ARCH_X86_64 0
#endif
#define ARCH_X86 ARCH_X86_64
#define ARCH_X86_32 0
#define ARCH_ARM 0
#define ARCH_PPC64LE 0
#define ARCH_RISCV 0
#define ARCH_RV32 0
#define ARCH_RV64 0
#define ARCH_LOONGARCH 0

#define HAVE_GETAUXVAL 0
#define HAVE_ELF_AUX_INFO 0
#define HAVE_PTHREAD_NP_H 0
#define HAVE_PTHREAD_SET_NAME_NP 0
#define HAVE_SYS_TYPES_H 1

#ifdef _WIN32
#ifndef _WIN32_WINNT
#define _WIN32_WINNT 0x0601
#endif
#ifndef UNICODE
#define UNICODE 1
#endif
#ifndef _UNICODE
#define _UNICODE 1
#endif
#define __USE_MINGW_ANSI_STDIO 1
#define _CRT_DECLARE_NONSTDC_NAMES 1
#define fseeko _fseeki64
#define ftello _ftelli64
#define HAVE_CLOCK_GETTIME 0
#define HAVE_SIGACTION 0
#define HAVE_POSIX_MEMALIGN 0
#define HAVE_MEMALIGN 0
#define HAVE_ALIGNED_ALLOC 0
#define HAVE_DLSYM 0
#define HAVE_UNISTD_H 0
#define HAVE_IO_H 1
#define HAVE_PTHREAD_GETAFFINITY_NP 0
#define HAVE_PTHREAD_SETAFFINITY_NP 0
#define HAVE_PTHREAD_SETNAME_NP 0
#else
#define HAVE_CLOCK_GETTIME 1
#define HAVE_SIGACTION 1
#define HAVE_POSIX_MEMALIGN 1
#define HAVE_UNISTD_H 1
#define HAVE_IO_H 0
#define HAVE_PTHREAD_SETNAME_NP 1
#ifdef __linux__
#define HAVE_MEMALIGN 1
#define HAVE_ALIGNED_ALLOC 1
#define HAVE_DLSYM 1
#define HAVE_PTHREAD_GETAFFINITY_NP 1
#define HAVE_PTHREAD_SETAFFINITY_NP 1
#else
#define HAVE_MEMALIGN 0
#define HAVE_ALIGNED_ALLOC 0
#define HAVE_DLSYM 0
#define HAVE_PTHREAD_GETAFFINITY_NP 0
#define HAVE_PTHREAD_SETAFFINITY_NP 0
#endif
#endif

#endif
]==],
            ["mcpp_generated/private/vcs_version.h"] = [==[
/* compat.dav1d */
#define DAV1D_VERSION "1.5.5"
]==],
            ["mcpp_generated/bd8/cdef_apply_tmpl_8.c"] = [==[
#define BITDEPTH 8
#include "src/cdef_apply_tmpl.c"
]==],
            ["mcpp_generated/bd8/cdef_tmpl_8.c"] = [==[
#define BITDEPTH 8
#include "src/cdef_tmpl.c"
]==],
            ["mcpp_generated/bd8/fg_apply_tmpl_8.c"] = [==[
#define BITDEPTH 8
#include "src/fg_apply_tmpl.c"
]==],
            ["mcpp_generated/bd8/filmgrain_tmpl_8.c"] = [==[
#define BITDEPTH 8
#include "src/filmgrain_tmpl.c"
]==],
            ["mcpp_generated/bd8/ipred_prepare_tmpl_8.c"] = [==[
#define BITDEPTH 8
#include "src/ipred_prepare_tmpl.c"
]==],
            ["mcpp_generated/bd8/ipred_tmpl_8.c"] = [==[
#define BITDEPTH 8
#include "src/ipred_tmpl.c"
]==],
            ["mcpp_generated/bd8/itx_tmpl_8.c"] = [==[
#define BITDEPTH 8
#include "src/itx_tmpl.c"
]==],
            ["mcpp_generated/bd8/lf_apply_tmpl_8.c"] = [==[
#define BITDEPTH 8
#include "src/lf_apply_tmpl.c"
]==],
            ["mcpp_generated/bd8/loopfilter_tmpl_8.c"] = [==[
#define BITDEPTH 8
#include "src/loopfilter_tmpl.c"
]==],
            ["mcpp_generated/bd8/looprestoration_tmpl_8.c"] = [==[
#define BITDEPTH 8
#include "src/looprestoration_tmpl.c"
]==],
            ["mcpp_generated/bd8/lr_apply_tmpl_8.c"] = [==[
#define BITDEPTH 8
#include "src/lr_apply_tmpl.c"
]==],
            ["mcpp_generated/bd8/mc_tmpl_8.c"] = [==[
#define BITDEPTH 8
#include "src/mc_tmpl.c"
]==],
            ["mcpp_generated/bd8/recon_tmpl_8.c"] = [==[
#define BITDEPTH 8
#include "src/recon_tmpl.c"
]==],
            ["mcpp_generated/bd16/cdef_apply_tmpl_16.c"] = [==[
#define BITDEPTH 16
#include "src/cdef_apply_tmpl.c"
]==],
            ["mcpp_generated/bd16/cdef_tmpl_16.c"] = [==[
#define BITDEPTH 16
#include "src/cdef_tmpl.c"
]==],
            ["mcpp_generated/bd16/fg_apply_tmpl_16.c"] = [==[
#define BITDEPTH 16
#include "src/fg_apply_tmpl.c"
]==],
            ["mcpp_generated/bd16/filmgrain_tmpl_16.c"] = [==[
#define BITDEPTH 16
#include "src/filmgrain_tmpl.c"
]==],
            ["mcpp_generated/bd16/ipred_prepare_tmpl_16.c"] = [==[
#define BITDEPTH 16
#include "src/ipred_prepare_tmpl.c"
]==],
            ["mcpp_generated/bd16/ipred_tmpl_16.c"] = [==[
#define BITDEPTH 16
#include "src/ipred_tmpl.c"
]==],
            ["mcpp_generated/bd16/itx_tmpl_16.c"] = [==[
#define BITDEPTH 16
#include "src/itx_tmpl.c"
]==],
            ["mcpp_generated/bd16/lf_apply_tmpl_16.c"] = [==[
#define BITDEPTH 16
#include "src/lf_apply_tmpl.c"
]==],
            ["mcpp_generated/bd16/loopfilter_tmpl_16.c"] = [==[
#define BITDEPTH 16
#include "src/loopfilter_tmpl.c"
]==],
            ["mcpp_generated/bd16/looprestoration_tmpl_16.c"] = [==[
#define BITDEPTH 16
#include "src/looprestoration_tmpl.c"
]==],
            ["mcpp_generated/bd16/lr_apply_tmpl_16.c"] = [==[
#define BITDEPTH 16
#include "src/lr_apply_tmpl.c"
]==],
            ["mcpp_generated/bd16/mc_tmpl_16.c"] = [==[
#define BITDEPTH 16
#include "src/mc_tmpl.c"
]==],
            ["mcpp_generated/bd16/recon_tmpl_16.c"] = [==[
#define BITDEPTH 16
#include "src/recon_tmpl.c"
]==],
        },
        -- The public headers are include/dav1d/*.h; the sources also take headers from the root of the tree.
        include_dirs         = { "*/include", "*", "mcpp_generated/private" },
        private_include_dirs = { "*", "mcpp_generated/private" },
        sources         = {
            "*/src/cdf.c",
            "*/src/cpu.c",
            "*/src/ctx.c",
            "*/src/data.c",
            "*/src/decode.c",
            "*/src/dequant_tables.c",
            "*/src/getbits.c",
            "*/src/intra_edge.c",
            "*/src/itx_1d.c",
            "*/src/lf_mask.c",
            "*/src/lib.c",
            "*/src/log.c",
            "*/src/mem.c",
            "*/src/msac.c",
            "*/src/obu.c",
            "*/src/pal.c",
            "*/src/picture.c",
            "*/src/qm.c",
            "*/src/ref.c",
            "*/src/refmvs.c",
            "*/src/scan.c",
            "*/src/tables.c",
            "*/src/thread_task.c",
            "*/src/warpmv.c",
            "*/src/wedge.c",
            "mcpp_generated/bd8/cdef_apply_tmpl_8.c",
            "mcpp_generated/bd8/cdef_tmpl_8.c",
            "mcpp_generated/bd8/fg_apply_tmpl_8.c",
            "mcpp_generated/bd8/filmgrain_tmpl_8.c",
            "mcpp_generated/bd8/ipred_prepare_tmpl_8.c",
            "mcpp_generated/bd8/ipred_tmpl_8.c",
            "mcpp_generated/bd8/itx_tmpl_8.c",
            "mcpp_generated/bd8/lf_apply_tmpl_8.c",
            "mcpp_generated/bd8/loopfilter_tmpl_8.c",
            "mcpp_generated/bd8/looprestoration_tmpl_8.c",
            "mcpp_generated/bd8/lr_apply_tmpl_8.c",
            "mcpp_generated/bd8/mc_tmpl_8.c",
            "mcpp_generated/bd8/recon_tmpl_8.c",
            "mcpp_generated/bd16/cdef_apply_tmpl_16.c",
            "mcpp_generated/bd16/cdef_tmpl_16.c",
            "mcpp_generated/bd16/fg_apply_tmpl_16.c",
            "mcpp_generated/bd16/filmgrain_tmpl_16.c",
            "mcpp_generated/bd16/ipred_prepare_tmpl_16.c",
            "mcpp_generated/bd16/ipred_tmpl_16.c",
            "mcpp_generated/bd16/itx_tmpl_16.c",
            "mcpp_generated/bd16/lf_apply_tmpl_16.c",
            "mcpp_generated/bd16/loopfilter_tmpl_16.c",
            "mcpp_generated/bd16/looprestoration_tmpl_16.c",
            "mcpp_generated/bd16/lr_apply_tmpl_16.c",
            "mcpp_generated/bd16/mc_tmpl_16.c",
            "mcpp_generated/bd16/recon_tmpl_16.c",
        },
        targets         = { dav1d = { kind = "lib" } },
        deps            = {},
        linux           = {
            cflags  = { "-D_GNU_SOURCE", "-pthread" },
            ldflags = { "-pthread", "-ldl", "-lm" },
        },
        windows         = {
            sources = { "*/src/win32/thread.c" },
            cflags  = { "-D_CRT_SECURE_NO_WARNINGS" },
        },
        target_cfg      = { ['cfg(compiler = "msvc")'] = { cflags = { "/std:c17", "/experimental:c11atomics" } } },
    },
}
