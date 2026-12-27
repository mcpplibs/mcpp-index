-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- libcap, the POSIX.1e capabilities library of Linux: the sources libcap/Makefile lists as CAPFILES, with the
-- definitions of Make.Rules. Not built: libpsx (psx/, which applies a change to every thread of a process and needs
-- the link option -Wl,-wrap,pthread_create), the tools of progs/ and the PAM module. Without libpsx a change such as
-- cap_set_proc is the calling thread's alone, as with upstream's libcap.so in a program not linked with libpsx.
--
-- cap_names.h is the one generated file: libcap's Makefile takes the CAP_* numbers of
-- libcap/include/uapi/linux/capability.h (egrep and sed) and _makenames.c prints the table. It was made once from
-- the 2.78 header by a script that does both steps, and is written here as it came out. The library is built without
-- gperf (USE_GPERF=no), as upstream is where gperf is missing: names are looked up in the table.
--
-- The build reads the capability and securebits headers of libcap's own uapi directory, as upstream does; a program
-- that uses the library sees <sys/capability.h> and the kernel's <linux/capability.h>.
--
-- License: upstream offers BSD-3-Clause or GPL-2.0 (License); the collection takes BSD-3-Clause. Linux only.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "libcap",
    description = "libcap: read, set and print Linux capabilities (POSIX.1e)",
    licenses    = { "BSD-3-Clause" },
    repo        = "https://git.kernel.org/pub/scm/libs/libcap/libcap.git",
    type        = "package",

    xpm = {
        linux = {
            ["2.78"] = {
                url = {
                    GLOBAL = "https://www.kernel.org/pub/linux/libs/security/linux-privs/libcap2/libcap-2.78.tar.xz",
                    CN     = "https://gitcode.com/mcpp-res/libcap/releases/download/2.78/libcap-2.78.tar.xz",
                },
                sha256 = "0d621e562fd932ccf67b9660fb018e468a683d7b827541df27813228c996bb11",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
    },

    mcpp = {
        language      = "c++23",
        import_std    = false,
        c_standard    = "gnu11",
        license_files = { "*/License" },
        generated_files = {
            ["mcpp_generated/private/cap_names.h"] =
[[
/*
 * DO NOT EDIT: this file is generated automatically from
 *
 *     <uapi/linux/capability.h>
 */

#define __CAP_BITS       41
#define __CAP_NAME_SIZE  23

#ifdef LIBCAP_PLEASE_INCLUDE_ARRAY
#define LIBCAP_CAP_NAMES { \
      /* 0 */	"cap_chown", \
      /* 1 */	"cap_dac_override", \
      /* 2 */	"cap_dac_read_search", \
      /* 3 */	"cap_fowner", \
      /* 4 */	"cap_fsetid", \
      /* 5 */	"cap_kill", \
      /* 6 */	"cap_setgid", \
      /* 7 */	"cap_setuid", \
      /* 8 */	"cap_setpcap", \
      /* 9 */	"cap_linux_immutable", \
      /* 10 */	"cap_net_bind_service", \
      /* 11 */	"cap_net_broadcast", \
      /* 12 */	"cap_net_admin", \
      /* 13 */	"cap_net_raw", \
      /* 14 */	"cap_ipc_lock", \
      /* 15 */	"cap_ipc_owner", \
      /* 16 */	"cap_sys_module", \
      /* 17 */	"cap_sys_rawio", \
      /* 18 */	"cap_sys_chroot", \
      /* 19 */	"cap_sys_ptrace", \
      /* 20 */	"cap_sys_pacct", \
      /* 21 */	"cap_sys_admin", \
      /* 22 */	"cap_sys_boot", \
      /* 23 */	"cap_sys_nice", \
      /* 24 */	"cap_sys_resource", \
      /* 25 */	"cap_sys_time", \
      /* 26 */	"cap_sys_tty_config", \
      /* 27 */	"cap_mknod", \
      /* 28 */	"cap_lease", \
      /* 29 */	"cap_audit_write", \
      /* 30 */	"cap_audit_control", \
      /* 31 */	"cap_setfcap", \
      /* 32 */	"cap_mac_override", \
      /* 33 */	"cap_mac_admin", \
      /* 34 */	"cap_syslog", \
      /* 35 */	"cap_wake_alarm", \
      /* 36 */	"cap_block_suspend", \
      /* 37 */	"cap_audit_read", \
      /* 38 */	"cap_perfmon", \
      /* 39 */	"cap_bpf", \
      /* 40 */	"cap_checkpoint_restore", \
  }
#endif /* LIBCAP_PLEASE_INCLUDE_ARRAY */

/* END OF FILE */
]],
        },
        include_dirs         = { "*/libcap/include", "*/libcap/include/uapi", "mcpp_generated/private" },
        private_include_dirs = { "*/libcap/include/uapi", "mcpp_generated/private" },
        sources       = {
            "*/libcap/cap_alloc.c",
            "*/libcap/cap_extint.c",
            "*/libcap/cap_file.c",
            "*/libcap/cap_flag.c",
            "*/libcap/cap_proc.c",
            "*/libcap/cap_syscalls.c",
            "*/libcap/cap_text.c",
        },
        cflags        = { "-Dlinux", "-D_LARGEFILE64_SOURCE", "-D_FILE_OFFSET_BITS=64" },
        targets       = { cap = { kind = "lib" } },
        deps          = {},
    },
}
