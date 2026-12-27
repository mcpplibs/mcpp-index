-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- libseccomp, the seccomp filter library of Linux: every source src/Makefile.am lists in SOURCES_ALL (the generators
-- of the BPF and PFC programs and the syscall tables of every architecture). Not built: the tools and the Python
-- binding. The release archive carries what upstream's build would generate: include/seccomp.h with the version and
-- src/syscalls.perf.c (gperf), so nothing is generated here but configure.h, of which the sources read one line.
-- -Umips is upstream's (AM_CFLAGS): a MIPS compiler predefines `mips`.
--
-- License: LGPL-2.1-only, the library (LICENSE; the files say version 2.1). Linux only.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "libseccomp",
    description = "libseccomp: build and load Linux seccomp system call filters",
    licenses    = { "LGPL-2.1-only" },
    repo        = "https://github.com/seccomp/libseccomp",
    type        = "package",

    xpm = {
        linux = {
            ["2.6.2"] = {
                url = {
                    GLOBAL = "https://github.com/seccomp/libseccomp/releases/download/v2.6.2/libseccomp-2.6.2.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/libseccomp/releases/download/2.6.2/libseccomp-2.6.2.tar.gz",
                },
                sha256 = "6b845d352c6d7887d8d134c43d86850d40f5dcee11ad1675c18197ae4d869d42",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
    },

    mcpp = {
        language      = "c++23",
        import_std    = false,
        c_standard    = "gnu11",
        license_files = { "*/LICENSE" },
        generated_files = {
            ["mcpp_generated/private/configure.h"] =
[[
/* configure.h for libseccomp: what the sources read of configure's answers. */
#ifndef MWRAP_LIBSECCOMP_CONFIGURE_H
#define MWRAP_LIBSECCOMP_CONFIGURE_H

#define HAVE_LINUX_SECCOMP_H 1

#endif
]],
        },
        include_dirs         = { "*/include", "mcpp_generated/private" },
        private_include_dirs = { "mcpp_generated/private" },
        sources       = {
            "*/src/api.c",
            "*/src/arch.c",
            "*/src/arch-aarch64.c",
            "*/src/arch-arm.c",
            "*/src/arch-loongarch64.c",
            "*/src/arch-m68k.c",
            "*/src/arch-mips.c",
            "*/src/arch-mips64.c",
            "*/src/arch-mips64n32.c",
            "*/src/arch-parisc.c",
            "*/src/arch-parisc64.c",
            "*/src/arch-ppc.c",
            "*/src/arch-ppc64.c",
            "*/src/arch-riscv64.c",
            "*/src/arch-s390.c",
            "*/src/arch-s390x.c",
            "*/src/arch-sh.c",
            "*/src/arch-x32.c",
            "*/src/arch-x86.c",
            "*/src/arch-x86_64.c",
            "*/src/db.c",
            "*/src/gen_bpf.c",
            "*/src/gen_pfc.c",
            "*/src/hash.c",
            "*/src/helper.c",
            "*/src/syscalls.c",
            "*/src/syscalls.perf.c",
            "*/src/system.c",
        },
        cflags        = { "-Umips" },
        targets       = { seccomp = { kind = "lib" } },
        deps          = {},
    },
}
