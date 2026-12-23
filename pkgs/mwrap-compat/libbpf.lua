-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- compat.libbpf -- libbpf 1.8.0, the library that loads and manages eBPF programs: the object list of src/Makefile,
-- built as a static library on compat.libelf and compat.zlib. Linux only, as upstream.
--
-- Public headers are what `make install_headers install_uapi_headers` installs: <bpf/*.h> and the UAPI headers
-- <linux/bpf.h>, <linux/bpf_common.h>, <linux/btf.h> of this release (newer than a toolchain's). They are written
-- here as shims; src/ and include/ are private, so that libbpf's stand-ins for kernel headers (<linux/types.h> and
-- others) are not seen by a program.
--
-- License: LGPL-2.1 or BSD-2-Clause (LICENSE).
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "libbpf",
    description = "libbpf: loading and managing eBPF programs (static)",
    licenses    = { "LGPL-2.1-only OR BSD-2-Clause" },
    repo        = "https://github.com/libbpf/libbpf",
    type        = "package",

    xpm = {
        linux = {
            ["1.8.0"] = {
                url = {
                    GLOBAL = "https://github.com/libbpf/libbpf/archive/refs/tags/v1.8.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/libbpf/releases/download/1.8.0/libbpf-1.8.0.tar.gz",
                },
                sha256 = "b7a1e685f90f6a63ead0dd85d053694b222975da8d09c1a966041cff6f0055ff",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
    },

    mcpp = {
        language      = "c++23",
        import_std    = false,
        c_standard    = "gnu11",
        license_files = { "*/LICENSE", "*/LICENSE.BSD-2-Clause", "*/LICENSE.LGPL-2.1-only" },
        generated_files = {
            ["mcpp_generated/public/bpf/bpf.h"] = '#include "../../../libbpf-1.8.0/src/bpf.h"\n',
            ["mcpp_generated/public/bpf/bpf_core_read.h"] = '#include "../../../libbpf-1.8.0/src/bpf_core_read.h"\n',
            ["mcpp_generated/public/bpf/bpf_endian.h"] = '#include "../../../libbpf-1.8.0/src/bpf_endian.h"\n',
            ["mcpp_generated/public/bpf/bpf_helper_defs.h"] = '#include "../../../libbpf-1.8.0/src/bpf_helper_defs.h"\n',
            ["mcpp_generated/public/bpf/bpf_helpers.h"] = '#include "../../../libbpf-1.8.0/src/bpf_helpers.h"\n',
            ["mcpp_generated/public/bpf/bpf_tracing.h"] = '#include "../../../libbpf-1.8.0/src/bpf_tracing.h"\n',
            ["mcpp_generated/public/bpf/btf.h"] = '#include "../../../libbpf-1.8.0/src/btf.h"\n',
            ["mcpp_generated/public/bpf/libbpf.h"] = '#include "../../../libbpf-1.8.0/src/libbpf.h"\n',
            ["mcpp_generated/public/bpf/libbpf_common.h"] = '#include "../../../libbpf-1.8.0/src/libbpf_common.h"\n',
            ["mcpp_generated/public/bpf/libbpf_legacy.h"] = '#include "../../../libbpf-1.8.0/src/libbpf_legacy.h"\n',
            ["mcpp_generated/public/bpf/libbpf_version.h"] = '#include "../../../libbpf-1.8.0/src/libbpf_version.h"\n',
            ["mcpp_generated/public/bpf/skel_internal.h"] = '#include "../../../libbpf-1.8.0/src/skel_internal.h"\n',
            ["mcpp_generated/public/bpf/usdt.bpf.h"] = '#include "../../../libbpf-1.8.0/src/usdt.bpf.h"\n',
            ["mcpp_generated/public/linux/bpf.h"] = '#include "../../../libbpf-1.8.0/include/uapi/linux/bpf.h"\n',
            ["mcpp_generated/public/linux/bpf_common.h"] = '#include "../../../libbpf-1.8.0/include/uapi/linux/bpf_common.h"\n',
            ["mcpp_generated/public/linux/btf.h"] = '#include "../../../libbpf-1.8.0/include/uapi/linux/btf.h"\n',
        },
        -- private_include_dirs names the entries of include_dirs that stop at this package's boundary.
        include_dirs         = { "mcpp_generated/public", "*/include", "*/include/uapi", "*/src" },
        private_include_dirs = { "*/include", "*/include/uapi", "*/src" },
        sources       = {
            "*/src/bpf.c",
            "*/src/btf.c",
            "*/src/libbpf.c",
            "*/src/libbpf_utils.c",
            "*/src/netlink.c",
            "*/src/nlattr.c",
            "*/src/libbpf_probes.c",
            "*/src/bpf_prog_linfo.c",
            "*/src/btf_dump.c",
            "*/src/hashmap.c",
            "*/src/ringbuf.c",
            "*/src/strset.c",
            "*/src/linker.c",
            "*/src/gen_loader.c",
            "*/src/relo_core.c",
            "*/src/usdt.c",
            "*/src/zip.c",
            "*/src/elf.c",
            "*/src/features.c",
            "*/src/btf_iter.c",
            "*/src/btf_relocate.c",
        },
        cflags        = { "-D_LARGEFILE64_SOURCE", "-D_FILE_OFFSET_BITS=64" },
        targets       = { bpf = { kind = "lib" } },
        deps          = {
            ["compat.libelf"] = "^0.197",
            ["compat.zlib"]   = "^1.3.2",
        },
    },
}
