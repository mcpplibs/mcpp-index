-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- compat.libacl -- libacl 2.4.0 (of the acl package): POSIX.1e access control lists on Linux. The sources of
-- libacl/Makemodule.am, and of libmisc those they call (the upstream link drops the rest). The helpers of libmisc,
-- which the shared library hides, are renamed with the __acl_ prefix (config.h): a static library shows them.
-- The public headers are <sys/acl.h> and <acl/libacl.h>; <attr/error_context.h>, for perm_copy_file, is compat.libattr's.
-- Messages are not translated (no ENABLE_NLS). Linux only. Not the same thing as compat.acl (animation compression).
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "libacl",
    description = "libacl: POSIX access control lists for Linux files",
    licenses    = { "LGPL-2.1-or-later" },
    repo        = "https://savannah.nongnu.org/projects/acl",
    type        = "package",

    xpm = {
        linux = {
            ["2.4.0"] = {
                url    = {
                    GLOBAL = "https://download.savannah.gnu.org/releases/acl/acl-2.4.0.tar.xz",
                    CN = "https://gitcode.com/mcpp-res-1/libacl/releases/download/2.4.0/libacl-2.4.0.tar.xz",
                },
                sha256 = "e661131456d2708a01c614a0f400e11d7d1bfaeb6f3e74b75bb980b72f0161a3",
                -- 1: added CN mirror (gitcode mcpp-res-1); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
    },

    mcpp = {
        language      = "c++23",
        import_std    = false,
        c_standard    = "gnu11",
        license_files = { "*/doc/COPYING.LGPL" },
        generated_files = {
            ["mcpp_generated/private/config.h"] = [==[
/* compat.libacl: what configure answers on Linux. */
#ifndef MCPP_LIBACL_CONFIG_H
#define MCPP_LIBACL_CONFIG_H
#define _GNU_SOURCE 1
#define _FILE_OFFSET_BITS 64
#define EXPORT extern
#define HAVE_VISIBILITY_ATTRIBUTE 1
#define PACKAGE "acl"
#define PACKAGE_VERSION "2.4.0"
#define VERSION "2.4.0"
#if defined(__BYTE_ORDER__) && __BYTE_ORDER__ == __ORDER_BIG_ENDIAN__
#define WORDS_BIGENDIAN 1
#endif

/* The helpers of libmisc are hidden in the shared library; in this static one they get its prefix. */
#define fchmodat_compat __acl_fchmodat_compat
#define getxattrat __acl_getxattrat
#define getxattrat_compat __acl_getxattrat_compat
#define listxattrat __acl_listxattrat
#define need_slow_empty_paths __acl_need_slow_empty_paths
#define openat_with_flags __acl_openat_with_flags
#define proc_self_fd_free __acl_proc_self_fd_free
#define proc_self_fd_path __acl_proc_self_fd_path
#define proc_self_fd_realpath __acl_proc_self_fd_realpath
#define removexattrat __acl_removexattrat
#define removexattrat_compat __acl_removexattrat_compat
#define setxattrat __acl_setxattrat
#define setxattrat_compat __acl_setxattrat_compat
#define slow_empty_paths __acl_slow_empty_paths
#endif
]==],
            ["mcpp_generated/public/sys/acl.h"] = [==[
/* <sys/acl.h>: upstream's include/acl.h. Upstream installs it with EXPORT replaced by extern; here the macro says so
   for the time of the include, and a consumer's own EXPORT is kept. */
#pragma push_macro("EXPORT")
#undef EXPORT
#define EXPORT extern
#include "../../../acl-2.4.0/include/acl.h"
#undef EXPORT
#pragma pop_macro("EXPORT")
]==],
            ["mcpp_generated/public/acl/libacl.h"] = [==[
/* <acl/libacl.h>: upstream's include/libacl.h. Upstream installs it with EXPORT replaced by extern; here the macro says so
   for the time of the include, and a consumer's own EXPORT is kept. */
#pragma push_macro("EXPORT")
#undef EXPORT
#define EXPORT extern
#include "../../../acl-2.4.0/include/libacl.h"
#undef EXPORT
#pragma pop_macro("EXPORT")
]==],
        },
        include_dirs         = { "mcpp_generated/public", "mcpp_generated/private", "*/include", "acl-2.4.0" },
        private_include_dirs = { "mcpp_generated/private", "*/include", "acl-2.4.0" },
        cflags = { "-include", "config.h" },
        sources = {
            "*/libacl/__acl_apply_mask_to_mode.c",
            "*/libacl/__acl_from_xattr.c",
            "*/libacl/__acl_reorder_obj_p.c",
            "*/libacl/__acl_to_any_text.c",
            "*/libacl/__acl_to_xattr.c",
            "*/libacl/__libobj.c",
            "*/libacl/acl_add_perm.c",
            "*/libacl/acl_calc_mask.c",
            "*/libacl/acl_check.c",
            "*/libacl/acl_clear_perms.c",
            "*/libacl/acl_cmp.c",
            "*/libacl/acl_copy_entry.c",
            "*/libacl/acl_copy_ext.c",
            "*/libacl/acl_copy_int.c",
            "*/libacl/acl_create_entry.c",
            "*/libacl/acl_delete_def_file.c",
            "*/libacl/acl_delete_def_file_at.c",
            "*/libacl/acl_delete_entry.c",
            "*/libacl/acl_delete_perm.c",
            "*/libacl/acl_dup.c",
            "*/libacl/acl_entries.c",
            "*/libacl/acl_equiv_mode.c",
            "*/libacl/acl_error.c",
            "*/libacl/acl_extended_fd.c",
            "*/libacl/acl_extended_file.c",
            "*/libacl/acl_extended_file_at.c",
            "*/libacl/acl_extended_file_nofollow.c",
            "*/libacl/acl_free.c",
            "*/libacl/acl_from_mode.c",
            "*/libacl/acl_from_text.c",
            "*/libacl/acl_get_entry.c",
            "*/libacl/acl_get_fd.c",
            "*/libacl/acl_get_file.c",
            "*/libacl/acl_get_file_at.c",
            "*/libacl/acl_get_perm.c",
            "*/libacl/acl_get_permset.c",
            "*/libacl/acl_get_qualifier.c",
            "*/libacl/acl_get_tag_type.c",
            "*/libacl/acl_init.c",
            "*/libacl/acl_set_fd.c",
            "*/libacl/acl_set_file.c",
            "*/libacl/acl_set_file_at.c",
            "*/libacl/acl_set_permset.c",
            "*/libacl/acl_set_qualifier.c",
            "*/libacl/acl_set_tag_type.c",
            "*/libacl/acl_size.c",
            "*/libacl/acl_to_any_text.c",
            "*/libacl/acl_to_text.c",
            "*/libacl/acl_valid.c",
            "*/libacl/perm_copy_fd.c",
            "*/libacl/perm_copy_file.c",
            "*/libmisc/fchmodat_compat.c",
            "*/libmisc/getxattrat_compat.c",
            "*/libmisc/high_water_alloc.c",
            "*/libmisc/proc-self-fd.c",
            "*/libmisc/quote.c",
            "*/libmisc/removexattrat_compat.c",
            "*/libmisc/setxattrat_compat.c",
            "*/libmisc/uid_gid_lookup.c",
            "*/libmisc/unquote.c",
            "*/libmisc/xattrat.c",
        },
        targets = { acl = { kind = "lib" } },
        deps    = {
            ["compat.libattr"] = "^2.6.0",
        },
    },
}
