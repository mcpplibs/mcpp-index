-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- compat.libunwind -- libunwind 1.8.3 (the libunwind project, not LLVM's library of the same name), built from the
-- source lists of src/Makefile.am for Linux on x86_64 and aarch64: the local-only interface (_UL*), the generic one
-- (_U*), ptrace (_UPT_*) and core files (_UCD_*). Written by hand here are <config.h>, which configure writes, and
-- <libunwind-common.h>, upstream's .in file with the version filled in.
--
-- Not built, because a program gets each symbol once:
--   src/unwind/          the _Unwind_* interface, which the compiler's runtime (libgcc_s, or LLVM's libunwind) has;
--   src/setjmp/          replacements of longjmp and siglongjmp;
--   the weak `backtrace` CONFIG_WEAK_BACKTRACE would define over the C library's (unw_backtrace is there).
-- Upstream installs four static libraries and lets the linker take what it needs of each; here they are one, so a
-- second definition of the same code is not compiled: mi/Laddress_validator.c and mi/Lget_accessors.c (the G files
-- define the same names), and the two _UPT_elf.c of ptrace/ and coredump/ (they include elfxx.c, as elf64.c does).
-- Without liblzma and zlib (configure's --disable-minidebuginfo and --disable-zlibdebuginfo): compressed debug
-- sections are not read for names.
--
-- Upstream's include/ also has <unwind.h> (and <dwarf.h>, <compiler.h> ...), which a consumer must not meet in place
-- of the compiler's: the public headers are three one-line files of mcpp_generated/public that include the release's.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "libunwind",
    description = "libunwind: walk the call stack of this process, another process or a core file (static)",
    licenses    = { "MIT" },
    repo        = "https://github.com/libunwind/libunwind",
    type        = "package",

    xpm = {
        linux = {
            ["1.8.3"] = {
                url = {
                    GLOBAL = "https://github.com/libunwind/libunwind/releases/download/v1.8.3/libunwind-1.8.3.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/libunwind/releases/download/1.8.3/libunwind-1.8.3.tar.gz",
                },
                sha256 = "be30d910e67f58d82e753231f1357f326a1a088acf126b21ff77e60aab19b90b",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
    },

    mcpp = {
        language      = "c++23",
        import_std    = false,
        c_standard    = "gnu11",
        license_files = { "*/COPYING" },
        generated_files = {
            ["mcpp_generated/private/config.h"] =
[==[
#ifndef MCPP_LIBUNWIND_CONFIG_H
#define MCPP_LIBUNWIND_CONFIG_H
#define CONFIG_BLOCK_SIGNALS
#define CONSERVATIVE_CHECKS 1
#define HAVE_ASM_PTRACE_H 1
#define HAVE_BYTESWAP_H 1
#define HAVE_DECL_PTRACE_CONT 1
#define HAVE_DECL_PTRACE_POKEDATA 1
#define HAVE_DECL_PTRACE_POKEUSER 1
#define HAVE_DECL_PTRACE_SETREGSET 1
#define HAVE_DECL_PTRACE_SINGLESTEP 1
#define HAVE_DECL_PTRACE_SYSCALL 1
#define HAVE_DECL_PTRACE_TRACEME 1
#define HAVE_DECL_PT_CONTINUE 1
#define HAVE_DECL_PT_IO 0
#define HAVE_DECL_PT_STEP 1
#define HAVE_DECL_PT_SYSCALL 1
#define HAVE_DECL_PT_TRACE_ME 1
#define HAVE_DLFCN_H 1
#define HAVE_DL_ITERATE_PHDR 1
#define HAVE_ELF_FPREGSET_T 1
#define HAVE_ELF_H 1
#define HAVE_ENDIAN_H 1
#define HAVE_EXECINFO_H 1
#define HAVE_EXECVPE 1
#define HAVE_INTTYPES_H 1
#define HAVE_LINK_H 1
#define HAVE_MINCORE 1
#define HAVE_PIPE2 1
#define HAVE_SIGALTSTACK 1
#define HAVE_SIGNAL_H 1
#define HAVE_STDINT_H 1
#define HAVE_STDIO_H 1
#define HAVE_STDLIB_H 1
#define HAVE_STRINGS_H 1
#define HAVE_STRING_H 1
#define HAVE_STRUCT_DL_PHDR_INFO_DLPI_SUBS 1
#define HAVE_STRUCT_ELF_PRSTATUS 1
#define HAVE_SYS_PARAM_H 1
#define HAVE_SYS_PROCFS_H 1
#define HAVE_SYS_PTRACE_H 1
#define HAVE_SYS_STAT_H 1
#define HAVE_SYS_SYSCALL_H 1
#define HAVE_SYS_TYPES_H 1
#define HAVE_UNISTD_H 1
#define HAVE__BUILTIN_UNREACHABLE 1
#define HAVE__BUILTIN___CLEAR_CACHE 1
#define PACKAGE "libunwind"
#define PACKAGE_BUGREPORT "https://github.com/libunwind/libunwind"
#define PACKAGE_NAME "libunwind"
#define PACKAGE_STRING "libunwind 1.8.3"
#define PACKAGE_TARNAME "libunwind"
#define PACKAGE_URL ""
#define PACKAGE_VERSION "1.8.3"
#define SIZEOF_OFF_T 8
#define STDC_HEADERS 1
#define VERSION "1.8.3"
#if defined(__x86_64__)
#define HAVE_ASM_VSYSCALL_H 1
#define HAVE_DECL_PT_GETREGS 1
#define HAVE_DECL_PT_GETFPREGS 1
#else
#define HAVE_DECL_PT_GETREGS 0
#define HAVE_DECL_PT_GETFPREGS 0
#endif
#endif
]==],
            ["mcpp_generated/public/libunwind.h"] =
[==[
#include "../../libunwind-1.8.3/include/libunwind.h"
]==],
            ["mcpp_generated/public/libunwind-ptrace.h"] =
[==[
#include "../../libunwind-1.8.3/include/libunwind-ptrace.h"
]==],
            ["mcpp_generated/public/libunwind-coredump.h"] =
[==[
#include "../../libunwind-1.8.3/include/libunwind-coredump.h"
]==],
            ["mcpp_generated/public/libunwind-common.h"] =
[==[
/* libunwind - a platform-independent unwind library
   Copyright (C) 2001-2004 Hewlett-Packard Co
	Contributed by David Mosberger-Tang <davidm@hpl.hp.com>

This file is part of libunwind.

Permission is hereby granted, free of charge, to any person obtaining
a copy of this software and associated documentation files (the
"Software"), to deal in the Software without restriction, including
without limitation the rights to use, copy, modify, merge, publish,
distribute, sublicense, and/or sell copies of the Software, and to
permit persons to whom the Software is furnished to do so, subject to
the following conditions:

The above copyright notice and this permission notice shall be
included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND,
EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF
MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND
NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE
LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION
OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION
WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.  */

#define UNW_VERSION_MAJOR	1
#define UNW_VERSION_MINOR	8
#define UNW_VERSION_EXTRA	3

#define UNW_VERSION_CODE(maj,min)	(((maj) << 16) | (min))
#define UNW_VERSION	UNW_VERSION_CODE(UNW_VERSION_MAJOR, UNW_VERSION_MINOR)

#ifdef __sun
// On SmartOS, gcc fails with the following error:
//
// ../include/libunwind-common.h:43:41: error: expected identifier or '(' before numeric constant
// # define UNW_PREFIX UNW_PASTE(UNW_PASTE(_U,UNW_TARGET),_)
//                                         ^
//
// workaround is to undefine _U explicitly.
// see https://github.com/libunwind/libunwind/issues/118 for more details.
//
#undef _U
#endif

#define UNW_PASTE2(x,y)	x##y
#define UNW_PASTE(x,y)	UNW_PASTE2(x,y)
#define UNW_OBJ(fn)	UNW_PASTE(UNW_PREFIX, fn)
#define UNW_ARCH_OBJ(fn) UNW_PASTE(UNW_PASTE(UNW_PASTE(_U,UNW_TARGET),_), fn)

#ifdef UNW_LOCAL_ONLY
# define UNW_PREFIX	UNW_PASTE(UNW_PASTE(_UL,UNW_TARGET),_)
#else /* !UNW_LOCAL_ONLY */
# define UNW_PREFIX	UNW_PASTE(UNW_PASTE(_U,UNW_TARGET),_)
#endif /* !UNW_LOCAL_ONLY */

/* Error codes.  The unwind routines return the *negated* values of
   these error codes on error and a non-negative value on success.  */
typedef enum
  {
    UNW_ESUCCESS = 0,		/* no error */
    UNW_EUNSPEC,		/* unspecified (general) error */
    UNW_ENOMEM,			/* out of memory */
    UNW_EBADREG,		/* bad register number */
    UNW_EREADONLYREG,		/* attempt to write read-only register */
    UNW_ESTOPUNWIND,		/* stop unwinding */
    UNW_EINVALIDIP,		/* invalid IP */
    UNW_EBADFRAME,		/* bad frame */
    UNW_EINVAL,			/* unsupported operation or bad value */
    UNW_EBADVERSION,		/* unwind info has unsupported version */
    UNW_ENOINFO			/* no unwind info found */
  }
unw_error_t;

/* The following enum defines the indices for a couple of
   (pseudo-)registers which have the same meaning across all
   platforms.  (RO) means read-only.  (RW) means read-write.  General
   registers (aka "integer registers") are expected to start with
   index 0.  The number of such registers is architecture-dependent.
   The remaining indices can be used as an architecture sees fit.  The
   last valid register index is given by UNW_REG_LAST.  */
typedef enum
  {
    UNW_REG_IP = UNW_TDEP_IP,		/* (rw) instruction pointer (pc) */
    UNW_REG_SP = UNW_TDEP_SP,		/* (ro) stack pointer */
    UNW_REG_EH = UNW_TDEP_EH,		/* (rw) exception-handling reg base */
    UNW_REG_LAST = UNW_TDEP_LAST_REG
  }
unw_frame_regnum_t;

/* Number of exception-handler argument registers: */
#define UNW_NUM_EH_REGS		UNW_TDEP_NUM_EH_REGS

typedef enum
  {
    UNW_CACHE_NONE,			/* no caching */
    UNW_CACHE_GLOBAL,			/* shared global cache */
    UNW_CACHE_PER_THREAD		/* per-thread caching */
  }
unw_caching_policy_t;

typedef enum
  {
    UNW_INIT_SIGNAL_FRAME = 1           /* We know this is a signal frame */
  }
unw_init_local2_flags_t;

typedef int unw_regnum_t;

/* The unwind cursor starts at the youngest (most deeply nested) frame
   and is used to track the frame state as the unwinder steps from
   frame to frame.  It is safe to make (shallow) copies of variables
   of this type.  */
typedef struct unw_cursor
  {
    unw_word_t opaque[UNW_TDEP_CURSOR_LEN];
  }
unw_cursor_t;

/* This type encapsulates the entire (preserved) machine-state.  */
typedef unw_tdep_context_t unw_context_t;

/* unw_getcontext() fills the unw_context_t pointed to by UC with the
   machine state as it exists at the call-site.  For implementation
   reasons, this needs to be a target-dependent macro.  It's easiest
   to think of unw_getcontext() as being identical to getcontext(). */
#define unw_getcontext(uc)		unw_tdep_getcontext(uc)

/* Return 1 if register number R is a floating-point register, zero
   otherwise.
   This routine is signal-safe.  */
#define unw_is_fpreg(r)			unw_tdep_is_fpreg(r)

typedef unw_tdep_fpreg_t unw_fpreg_t;

typedef struct unw_addr_space *unw_addr_space_t;

/* Each target may define it's own set of flags, but bits 0-15 are
   reserved for general libunwind-use.  */
#define UNW_PI_FLAG_FIRST_TDEP_BIT	16
/* The information comes from a .debug_frame section.  */
#define UNW_PI_FLAG_DEBUG_FRAME	32

typedef struct unw_proc_info
  {
    unw_word_t start_ip;	/* first IP covered by this procedure */
    unw_word_t end_ip;		/* first IP NOT covered by this procedure */
#if defined(NEED_LAST_IP)
    unw_word_t last_ip;		/* first IP that could begin another procedure */
#endif
    unw_word_t lsda;		/* address of lang.-spec. data area (if any) */
    unw_word_t handler;		/* optional personality routine */
    unw_word_t gp;		/* global-pointer value for this procedure */
    unw_word_t flags;		/* misc. flags */

    int format;			/* unwind-info format (arch-specific) */
    int unwind_info_size;	/* size of the information (if applicable) */
    void *unwind_info;		/* unwind-info (arch-specific) */
    unw_tdep_proc_info_t extra;	/* target-dependent auxiliary proc-info */
  }
unw_proc_info_t;

typedef int (*unw_reg_states_callback)(void *token,
				       void *reg_states_data,
				       size_t reg_states_data_size,
				       unw_word_t start_ip, unw_word_t end_ip);

/* These are backend callback routines that provide access to the
   state of a "remote" process.  This can be used, for example, to
   unwind another process through the ptrace() interface.  */
typedef struct unw_accessors
  {
    /* Look up the unwind info associated with instruction-pointer IP.
       On success, the routine fills in the PROC_INFO structure.  */
    int (*find_proc_info) (unw_addr_space_t, unw_word_t, unw_proc_info_t *,
			   int, void *);

    /* Release any resources (e.g., memory) that were allocated for
       the unwind info returned in by a previous call to
       find_proc_info() with NEED_UNWIND_INFO set to 1.  */
    void (*put_unwind_info) (unw_addr_space_t, unw_proc_info_t *, void *);

    /* Return the list-head of the dynamically registered unwind
       info.  */
    int (*get_dyn_info_list_addr) (unw_addr_space_t, unw_word_t *, void *);

    /* Access aligned word at address ADDR.  The value is returned
       according to the endianness of the host (e.g., if the host is
       little-endian and the target is big-endian, access_mem() needs
       to byte-swap the value before returning it).  */
    int (*access_mem) (unw_addr_space_t, unw_word_t, unw_word_t *, int,
		       void *);

    /* Access register number REG at address ADDR.  */
    int (*access_reg) (unw_addr_space_t, unw_regnum_t, unw_word_t *, int,
		       void *);

    /* Access register number REG at address ADDR.  */
    int (*access_fpreg) (unw_addr_space_t, unw_regnum_t,
			 unw_fpreg_t *, int, void *);

    int (*resume) (unw_addr_space_t, unw_cursor_t *, void *);

    /* Optional call back to obtain the name of a (static) procedure.
       Dynamically generated procedures are handled automatically by
       libunwind.  This callback is optional and may be set to
       NULL.  */
    int (*get_proc_name) (unw_addr_space_t, unw_word_t, char *, size_t,
			  unw_word_t *, void *);

    /* Optional call back to obtain the name of a elf file where the ip belongs to.
       This callback is optional and may be set to NULL.  */
    int (*get_elf_filename) (unw_addr_space_t, unw_word_t, char *, size_t,
			  unw_word_t *, void *);

    /* Optional call back to obtain the start and end ip of a procedure.
     * procedure ip range is [start, end), the range is without end.
     * This callback is optional and may be set to NULL.
     */
    int (*get_proc_ip_range) (unw_addr_space_t, unw_word_t, unw_word_t *,
			  unw_word_t *, void *);

    /* Optional call back to return a mask to be used with pointer
     * authentication on arm64.
     *
     * The on bits in the returned mask indicate which bits in a return address
     * are part of a pointer authentication code.  These are the bits in the
     * return address to turn off so that the calling frame can be found
     * for the unwinding to continue.
     *
     * The return value must be host-endian.  e.g. if the target is big-endian
     * and the host is little endian, the implementation of this function
     * must byte swap.
     *
     * This callback is optional and may be set to NULL.  In this case all
     * the bits in the return address are used, as if no masking were done.
     */
    unw_word_t (*ptrauth_insn_mask) (unw_addr_space_t, void *);

  }
unw_accessors_t;

typedef enum unw_save_loc_type
  {
    UNW_SLT_NONE,	/* register is not saved ("not an l-value") */
    UNW_SLT_MEMORY,	/* register has been saved in memory */
    UNW_SLT_REG		/* register has been saved in (another) register */
  }
unw_save_loc_type_t;

typedef struct unw_save_loc
  {
    unw_save_loc_type_t type;
    union
      {
	unw_word_t addr;	/* valid if type==UNW_SLT_MEMORY */
	unw_regnum_t regnum;	/* valid if type==UNW_SLT_REG */
      }
    u;
    unw_tdep_save_loc_t extra;	/* target-dependent additional information */
  }
unw_save_loc_t;

struct dl_phdr_info;
typedef int (*unw_iterate_phdr_callback_t) (struct dl_phdr_info *, size_t, void *);
typedef int (*unw_iterate_phdr_func_t) (unw_iterate_phdr_callback_t, void *);

/* These routines work both for local and remote unwinding.  */

#define unw_local_addr_space		UNW_OBJ(local_addr_space)
#define unw_create_addr_space		UNW_OBJ(create_addr_space)
#define unw_destroy_addr_space		UNW_OBJ(destroy_addr_space)
#define unw_get_accessors		UNW_ARCH_OBJ(get_accessors)
#define unw_get_accessors_int		UNW_ARCH_OBJ(get_accessors_int)
#define unw_init_local			UNW_OBJ(init_local)
#define unw_init_local2			UNW_OBJ(init_local2)
#define unw_init_remote			UNW_OBJ(init_remote)
#define unw_step			UNW_OBJ(step)
#define unw_resume			UNW_OBJ(resume)
#define unw_get_proc_info		UNW_OBJ(get_proc_info)
#define unw_get_proc_info_by_ip		UNW_OBJ(get_proc_info_by_ip)
#define unw_get_proc_info_in_range	UNW_OBJ(get_proc_info_in_range)
#define unw_reg_states_iterate		UNW_OBJ(reg_states_iterate)
#define unw_apply_reg_state		UNW_OBJ(apply_reg_state)
#define unw_get_reg			UNW_OBJ(get_reg)
#define unw_set_reg			UNW_OBJ(set_reg)
#define unw_get_fpreg			UNW_OBJ(get_fpreg)
#define unw_set_fpreg			UNW_OBJ(set_fpreg)
#define unw_get_save_loc		UNW_OBJ(get_save_loc)
#define unw_is_signal_frame		UNW_OBJ(is_signal_frame)
#define unw_is_plt_entry        UNW_OBJ(is_plt_entry)
#define unw_get_proc_name		UNW_OBJ(get_proc_name)
#define unw_get_proc_name_by_ip		UNW_OBJ(get_proc_name_by_ip)
#define unw_get_elf_filename		UNW_OBJ(get_elf_filename)
#define unw_get_elf_filename_by_ip		UNW_OBJ(get_elf_filename_by_ip)
#define unw_set_caching_policy		UNW_OBJ(set_caching_policy)
#define unw_set_cache_size		UNW_OBJ(set_cache_size)
#define unw_set_iterate_phdr_function	UNW_OBJ(set_iterate_phdr_function)
#define unw_regname			UNW_ARCH_OBJ(regname)
#define unw_flush_cache			UNW_ARCH_OBJ(flush_cache)
#define unw_strerror			UNW_ARCH_OBJ(strerror)

extern unw_addr_space_t unw_create_addr_space (unw_accessors_t *, int);
extern void unw_destroy_addr_space (unw_addr_space_t);
extern unw_accessors_t *unw_get_accessors (unw_addr_space_t);
extern unw_accessors_t *unw_get_accessors_int (unw_addr_space_t);
extern void unw_flush_cache (unw_addr_space_t, unw_word_t, unw_word_t);
extern int unw_set_caching_policy (unw_addr_space_t, unw_caching_policy_t);
extern int unw_set_cache_size (unw_addr_space_t, size_t, int);
extern void unw_set_iterate_phdr_function (unw_addr_space_t, unw_iterate_phdr_func_t);
extern const char *unw_regname (unw_regnum_t);

extern int unw_init_local (unw_cursor_t *, unw_context_t *);
extern int unw_init_local2 (unw_cursor_t *, unw_context_t *, int);
extern int unw_init_remote (unw_cursor_t *, unw_addr_space_t, void *);
extern int unw_step (unw_cursor_t *);
extern int unw_resume (unw_cursor_t *);
extern int unw_get_proc_info (unw_cursor_t *, unw_proc_info_t *);
extern int unw_get_proc_info_by_ip (unw_addr_space_t, unw_word_t,
				    unw_proc_info_t *, void *);
extern int unw_get_proc_info_in_range (unw_word_t, unw_word_t,
                                       unw_word_t, unw_word_t,
                                       unw_word_t, unw_word_t,
                                       unw_addr_space_t, unw_word_t,
                                       unw_proc_info_t *, int,
                                       void *);
extern int unw_reg_states_iterate (unw_cursor_t *, unw_reg_states_callback, void *);
extern int unw_apply_reg_state (unw_cursor_t *, void *);
extern int unw_get_reg (unw_cursor_t *, int, unw_word_t *);
extern int unw_set_reg (unw_cursor_t *, int, unw_word_t);
extern int unw_get_fpreg (unw_cursor_t *, int, unw_fpreg_t *);
extern int unw_set_fpreg (unw_cursor_t *, int, unw_fpreg_t);
extern int unw_get_save_loc (unw_cursor_t *, int, unw_save_loc_t *);
extern int unw_is_signal_frame (unw_cursor_t *);
extern int unw_is_plt_entry (unw_cursor_t *);
extern int unw_get_proc_name (unw_cursor_t *, char *, size_t, unw_word_t *);
extern int unw_get_proc_name_by_ip (unw_addr_space_t, unw_word_t, char *,
				    size_t, unw_word_t *, void *);
extern int unw_get_elf_filename (unw_cursor_t *, char *, size_t, unw_word_t *);
extern int unw_get_elf_filename_by_ip (unw_addr_space_t, unw_word_t, char *,
                                       size_t, unw_word_t *, void *);
extern const char *unw_strerror (int);
extern int unw_backtrace (void **, int);
extern int unw_backtrace2 (void **, int, unw_context_t*, int);

extern unw_addr_space_t unw_local_addr_space;
]==],
        },
        -- private_include_dirs names the entries of include_dirs that stop at this package's boundary: a consumer
        -- sees mcpp_generated/public alone.
        include_dirs         = { "mcpp_generated/public", "mcpp_generated/private", "*/include", "*/src" },
        private_include_dirs = { "mcpp_generated/private", "*/include", "*/src" },
        sources       = {
            "*/src/os-linux.c",
            "*/src/dl-iterate-phdr.c",
            "*/src/elf64.c",
            "*/src/mi/init.c",
            "*/src/mi/flush_cache.c",
            "*/src/mi/mempool.c",
            "*/src/mi/strerror.c",
            "*/src/mi/backtrace.c",
            "*/src/mi/dyn-cancel.c",
            "*/src/mi/dyn-info-list.c",
            "*/src/mi/dyn-register.c",
            "*/src/mi/Ldestroy_addr_space.c",
            "*/src/mi/Ldyn-extract.c",
            "*/src/mi/Lfind_dynamic_proc_info.c",
            "*/src/mi/Lget_fpreg.c",
            "*/src/mi/Lset_fpreg.c",
            "*/src/mi/Lget_proc_info_by_ip.c",
            "*/src/mi/Lget_proc_name.c",
            "*/src/mi/Lget_reg.c",
            "*/src/mi/Lis_plt_entry.c",
            "*/src/mi/Lput_dynamic_unwind_info.c",
            "*/src/mi/Lset_cache_size.c",
            "*/src/mi/Lset_caching_policy.c",
            "*/src/mi/Lset_iterate_phdr_function.c",
            "*/src/mi/Lset_reg.c",
            "*/src/mi/Lget_elf_filename.c",
            "*/src/mi/Gaddress_validator.c",
            "*/src/mi/Gdestroy_addr_space.c",
            "*/src/mi/Gdyn-extract.c",
            "*/src/mi/Gdyn-remote.c",
            "*/src/mi/Gfind_dynamic_proc_info.c",
            "*/src/mi/Gget_accessors.c",
            "*/src/mi/Gget_fpreg.c",
            "*/src/mi/Gget_proc_info_by_ip.c",
            "*/src/mi/Gget_proc_name.c",
            "*/src/mi/Gget_reg.c",
            "*/src/mi/Gis_plt_entry.c",
            "*/src/mi/Gput_dynamic_unwind_info.c",
            "*/src/mi/Gset_cache_size.c",
            "*/src/mi/Gset_caching_policy.c",
            "*/src/mi/Gset_fpreg.c",
            "*/src/mi/Gset_iterate_phdr_function.c",
            "*/src/mi/Gset_reg.c",
            "*/src/mi/Gget_elf_filename.c",
            "*/src/dwarf/Lexpr.c",
            "*/src/dwarf/Lfde.c",
            "*/src/dwarf/Lfind_proc_info-lsb.c",
            "*/src/dwarf/Lfind_unwind_table.c",
            "*/src/dwarf/Lget_proc_info_in_range.c",
            "*/src/dwarf/Lparser.c",
            "*/src/dwarf/Lpe.c",
            "*/src/dwarf/Gexpr.c",
            "*/src/dwarf/Gfde.c",
            "*/src/dwarf/Gfind_proc_info-lsb.c",
            "*/src/dwarf/Gfind_unwind_table.c",
            "*/src/dwarf/Gget_proc_info_in_range.c",
            "*/src/dwarf/Gparser.c",
            "*/src/dwarf/Gpe.c",
            "*/src/dwarf/global.c",
            "*/src/ptrace/_UPT_access_fpreg.c",
            "*/src/ptrace/_UPT_access_mem.c",
            "*/src/ptrace/_UPT_access_reg.c",
            "*/src/ptrace/_UPT_accessors.c",
            "*/src/ptrace/_UPT_create.c",
            "*/src/ptrace/_UPT_destroy.c",
            "*/src/ptrace/_UPT_find_proc_info.c",
            "*/src/ptrace/_UPT_get_dyn_info_list_addr.c",
            "*/src/ptrace/_UPT_get_elf_filename.c",
            "*/src/ptrace/_UPT_get_proc_name.c",
            "*/src/ptrace/_UPT_put_unwind_info.c",
            "*/src/ptrace/_UPT_reg_offset.c",
            "*/src/ptrace/_UPT_resume.c",
            "*/src/ptrace/_UPT_ptrauth_insn_mask.c",
            "*/src/coredump/_UCD_access_mem.c",
            "*/src/coredump/_UCD_accessors.c",
            "*/src/coredump/_UCD_corefile_elf.c",
            "*/src/coredump/_UCD_create.c",
            "*/src/coredump/_UCD_destroy.c",
            "*/src/coredump/_UCD_elf_map_image.c",
            "*/src/coredump/ucd_file_table.c",
            "*/src/coredump/_UCD_find_proc_info.c",
            "*/src/coredump/_UCD_get_proc_name.c",
            "*/src/coredump/_UCD_get_elf_filename.c",
            "*/src/coredump/_UPT_access_fpreg.c",
            "*/src/coredump/_UPT_get_dyn_info_list_addr.c",
            "*/src/coredump/_UPT_put_unwind_info.c",
            "*/src/coredump/_UPT_resume.c",
            "*/src/coredump/_UCD_access_reg_linux.c",
            "*/src/coredump/_UCD_get_threadinfo_prstatus.c",
            "*/src/coredump/_UCD_get_mapinfo_linux.c",
        },
        target_cfg = {
            ["cfg(arch = \"x86_64\")"] = {
                include_dirs         = { "*/include/tdep-x86_64" },
                private_include_dirs = { "*/include/tdep-x86_64" },
                sources = {
                    "*/src/x86_64/is_fpreg.c",
                    "*/src/x86_64/regname.c",
                    "*/src/x86_64/getcontext.S",
                    "*/src/x86_64/setcontext.S",
                    "*/src/x86_64/Lapply_reg_state.c",
                    "*/src/x86_64/Lcreate_addr_space.c",
                    "*/src/x86_64/Lget_proc_info.c",
                    "*/src/x86_64/Lget_save_loc.c",
                    "*/src/x86_64/Lglobal.c",
                    "*/src/x86_64/Linit.c",
                    "*/src/x86_64/Linit_local.c",
                    "*/src/x86_64/Linit_remote.c",
                    "*/src/x86_64/Lregs.c",
                    "*/src/x86_64/Lreg_states_iterate.c",
                    "*/src/x86_64/Lresume.c",
                    "*/src/x86_64/Lstash_frame.c",
                    "*/src/x86_64/Lstep.c",
                    "*/src/x86_64/Ltrace.c",
                    "*/src/x86_64/Los-linux.c",
                    "*/src/x86_64/Gapply_reg_state.c",
                    "*/src/x86_64/Gcreate_addr_space.c",
                    "*/src/x86_64/Gget_proc_info.c",
                    "*/src/x86_64/Gget_save_loc.c",
                    "*/src/x86_64/Gglobal.c",
                    "*/src/x86_64/Ginit.c",
                    "*/src/x86_64/Ginit_local.c",
                    "*/src/x86_64/Ginit_remote.c",
                    "*/src/x86_64/Gregs.c",
                    "*/src/x86_64/Greg_states_iterate.c",
                    "*/src/x86_64/Gresume.c",
                    "*/src/x86_64/Gstash_frame.c",
                    "*/src/x86_64/Gstep.c",
                    "*/src/x86_64/Gtrace.c",
                    "*/src/x86_64/Gos-linux.c",
                },
            },
            ["cfg(arch = \"aarch64\")"] = {
                include_dirs         = { "*/include/tdep-aarch64" },
                private_include_dirs = { "*/include/tdep-aarch64" },
                sources = {
                    "*/src/aarch64/is_fpreg.c",
                    "*/src/aarch64/regname.c",
                    "*/src/aarch64/getcontext.S",
                    "*/src/aarch64/Lapply_reg_state.c",
                    "*/src/aarch64/Lcreate_addr_space.c",
                    "*/src/aarch64/Lget_proc_info.c",
                    "*/src/aarch64/Lget_save_loc.c",
                    "*/src/aarch64/Lglobal.c",
                    "*/src/aarch64/Linit.c",
                    "*/src/aarch64/Linit_local.c",
                    "*/src/aarch64/Linit_remote.c",
                    "*/src/aarch64/Lregs.c",
                    "*/src/aarch64/Lreg_states_iterate.c",
                    "*/src/aarch64/Lresume.c",
                    "*/src/aarch64/Lstash_frame.c",
                    "*/src/aarch64/Lstep.c",
                    "*/src/aarch64/Ltrace.c",
                    "*/src/aarch64/Los-linux.c",
                    "*/src/aarch64/Lis_signal_frame.c",
                    "*/src/aarch64/Lstrip_ptrauth_insn_mask.c",
                    "*/src/aarch64/Gapply_reg_state.c",
                    "*/src/aarch64/Gcreate_addr_space.c",
                    "*/src/aarch64/Gget_proc_info.c",
                    "*/src/aarch64/Gget_save_loc.c",
                    "*/src/aarch64/Gglobal.c",
                    "*/src/aarch64/Ginit.c",
                    "*/src/aarch64/Ginit_local.c",
                    "*/src/aarch64/Ginit_remote.c",
                    "*/src/aarch64/Gregs.c",
                    "*/src/aarch64/Greg_states_iterate.c",
                    "*/src/aarch64/Gresume.c",
                    "*/src/aarch64/Gstash_frame.c",
                    "*/src/aarch64/Gstep.c",
                    "*/src/aarch64/Gtrace.c",
                    "*/src/aarch64/Gos-linux.c",
                    "*/src/aarch64/Gis_signal_frame.c",
                    "*/src/aarch64/Gstrip_ptrauth_insn_mask.c",
                },
            },
        },
        cflags        = { "-DHAVE_CONFIG_H", "-D_GNU_SOURCE", "-DNDEBUG", "-fexceptions" },
        -- Not "unwind": LLVM's toolchain links a libunwind of its own by that name.
        targets       = { nongnu_unwind = { kind = "lib" } },
        deps          = {},
    },
}
