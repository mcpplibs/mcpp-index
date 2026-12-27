-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.capstone — Capstone 5.0.9, the disassembly framework (BSD-3-Clause; parts derived from LLVM, NCSA).
-- The sources and definitions are those of CMakeLists.txt with its defaults: every architecture, the system
-- allocator, not the diet build. The instruction tables are .inc files of the release.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "capstone",
    description = "Capstone disassembly framework with every architecture, C (static)",
    licenses    = { "BSD-3-Clause", "NCSA" },
    repo        = "https://github.com/capstone-engine/capstone",
    type        = "package",

    xpm = {
        linux = {
            ["5.0.9"] = {
                url = {
                    GLOBAL = "https://github.com/capstone-engine/capstone/releases/download/5.0.9/capstone-5.0.9.tar.xz",
                    CN     = "https://gitcode.com/mcpp-res/capstone/releases/download/5.0.9/capstone-5.0.9.tar.xz",
                },
                sha256 = "1b70351879f6998998ebcbe09bd5f3c5e27127e985af14722cbe52c11c35178e",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language      = "c++23",
        import_std    = false,
        c_standard    = "c99",
        license_files = { "*/LICENSE.TXT", "*/LICENSE_LLVM.TXT" },
        include_dirs  = { "*/include" },
        cflags        = {
            "-DCAPSTONE_USE_SYS_DYN_MEM",
            "-DCAPSTONE_HAS_ARM", "-DCAPSTONE_HAS_ARM64", "-DCAPSTONE_HAS_BPF", "-DCAPSTONE_HAS_EVM",
            "-DCAPSTONE_HAS_M680X", "-DCAPSTONE_HAS_M68K", "-DCAPSTONE_HAS_MIPS", "-DCAPSTONE_HAS_MOS65XX",
            "-DCAPSTONE_HAS_POWERPC", "-DCAPSTONE_HAS_RISCV", "-DCAPSTONE_HAS_SH", "-DCAPSTONE_HAS_SPARC",
            "-DCAPSTONE_HAS_SYSZ", "-DCAPSTONE_HAS_TMS320C64X", "-DCAPSTONE_HAS_TRICORE",
            "-DCAPSTONE_HAS_WASM", "-DCAPSTONE_HAS_X86", "-DCAPSTONE_HAS_XCORE",
        },
        sources       = {
            "*/cs.c",
            "*/Mapping.c",
            "*/MCInst.c",
            "*/MCInstrDesc.c",
            "*/MCRegisterInfo.c",
            "*/SStream.c",
            "*/utils.c",
            "*/arch/*/*.c",
        },
        windows       = {
            cflags = { "-D_CRT_SECURE_NO_WARNINGS" },
        },
        targets       = { capstone = { kind = "lib" } },
        deps          = {},
    },
}
