-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- compat.libfuse -- libfuse 3.18.3, the userspace library of FUSE: the source list of lib/meson.build for Linux,
-- built as a static library. Linux only, as upstream.
--
-- Written here are the two files meson writes, <libfuse_config.h> (public) and <fuse_config.h> (the build's), and the
-- shims <fuse3/*.h>, so that both of the spellings upstream installs (-I.../fuse3 and <fuse3/fuse.h>) work.
--
-- Differences from a meson build:
--   without versioned libc symbols (-Ddisable-libc-symbol-version), which are for a shared library;
--   without FUSE over io_uring (-Denable-io-uring=false): it needs libnuma, which the collection does not have;
--   FUSERMOUNT_DIR is /usr/bin, where distributions install fusermount3 (mounting without root runs it; it is
--   looked up in PATH too). fusermount3 and mount.fuse3 themselves (util/, GPL-2.0) are not built.
--
-- License: LGPL-2.1 for include/ and lib/ (LICENSE).
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "libfuse",
    description = "libfuse 3: filesystems in userspace (static)",
    licenses    = { "LGPL-2.1-only" },
    repo        = "https://github.com/libfuse/libfuse",
    type        = "package",

    xpm = {
        linux = {
            ["3.18.3"] = {
                url = {
                    GLOBAL = "https://github.com/libfuse/libfuse/releases/download/fuse-3.18.3/fuse-3.18.3.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/libfuse/releases/download/3.18.3/libfuse-3.18.3.tar.gz",
                },
                sha256 = "bcd19582c5e30f7fe45dd86a5540e998590aa01903afc7ebcbeea6c8ac5421ee",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
    },

    mcpp = {
        language      = "c++23",
        import_std    = false,
        c_standard    = "gnu11",
        license_files = { "*/LGPL2.txt" },
        generated_files = {
            ["mcpp_generated/public/libfuse_config.h"] =
[==[
#ifndef MCPP_LIBFUSE_PUBLIC_CONFIG_H
#define MCPP_LIBFUSE_PUBLIC_CONFIG_H
#define FUSE_MAJOR_VERSION 3
#define FUSE_MINOR_VERSION 18
#define FUSE_HOTFIX_VERSION 3
#define FUSE_RC_VERSION
#endif
]==],
            ["mcpp_generated/private/fuse_config.h"] =
[==[
#ifndef MCPP_LIBFUSE_CONFIG_H
#define MCPP_LIBFUSE_CONFIG_H
#define PACKAGE_VERSION "3.18.3"
#define FUSERMOUNT_DIR "/usr/bin"
#define HAVE_BACKTRACE 1
#define HAVE_COPY_FILE_RANGE 1
#define HAVE_FALLOCATE 1
#define HAVE_FDATASYNC 1
#define HAVE_FORK 1
#define HAVE_FSTATAT 1
#define HAVE_ICONV 1
#define HAVE_LINUX_LIMITS_H 1
#define HAVE_OPENAT 1
#define HAVE_PIPE2 1
#define HAVE_POSIX_FALLOCATE 1
#define HAVE_PTHREAD_SETNAME_NP 1
#define HAVE_READLINKAT 1
#define HAVE_SETXATTR 1
#define HAVE_SPLICE 1
#define HAVE_STATX 1
#define HAVE_STRUCT_STAT_ST_ATIM 1
#define HAVE_SYS_XATTR_H 1
#define HAVE_UTIMENSAT 1
#define HAVE_VMSPLICE 1
#endif
]==],
            ["mcpp_generated/public/fuse3/cuse_lowlevel.h"] = '#include "../../../fuse-3.18.3/include/cuse_lowlevel.h"\n',
            ["mcpp_generated/public/fuse3/fuse.h"] = '#include "../../../fuse-3.18.3/include/fuse.h"\n',
            ["mcpp_generated/public/fuse3/fuse_common.h"] = '#include "../../../fuse-3.18.3/include/fuse_common.h"\n',
            ["mcpp_generated/public/fuse3/fuse_log.h"] = '#include "../../../fuse-3.18.3/include/fuse_log.h"\n',
            ["mcpp_generated/public/fuse3/fuse_lowlevel.h"] = '#include "../../../fuse-3.18.3/include/fuse_lowlevel.h"\n',
            ["mcpp_generated/public/fuse3/fuse_opt.h"] = '#include "../../../fuse-3.18.3/include/fuse_opt.h"\n',
        },
        -- private_include_dirs names the entries of include_dirs that stop at this package's boundary.
        include_dirs         = { "mcpp_generated/public", "*/include", "mcpp_generated/private", "*/lib" },
        private_include_dirs = { "mcpp_generated/private", "*/lib" },
        sources       = {
            "*/lib/buffer.c",
            "*/lib/compat.c",
            "*/lib/cuse_lowlevel.c",
            "*/lib/fuse.c",
            "*/lib/fuse_log.c",
            "*/lib/fuse_loop.c",
            "*/lib/fuse_loop_mt.c",
            "*/lib/fuse_lowlevel.c",
            "*/lib/fuse_opt.c",
            "*/lib/fuse_signals.c",
            "*/lib/helper.c",
            "*/lib/modules/iconv.c",
            "*/lib/modules/subdir.c",
            "*/lib/mount.c",
            "*/lib/mount_util.c",
            "*/lib/util.c",
        },
        cflags        = { "-DHAVE_LIBFUSE_PRIVATE_CONFIG_H", "-D_FILE_OFFSET_BITS=64", "-D_REENTRANT",
                          "-DFUSE_USE_VERSION=317", "-fno-strict-aliasing" },
        ldflags       = { "-ldl", "-lpthread" },
        targets       = { fuse3 = { kind = "lib" } },
        deps          = {},
    },
}
