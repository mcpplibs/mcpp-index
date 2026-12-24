-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- compat.libattr -- libattr 2.6.0 (of the attr package): attr_copy_file and attr_copy_fd, the check callbacks and the
-- IRIX-style attr_get/attr_set family. The sources libattr/Makemodule.am lists, less two things that only the shared
-- library needs:
--   * libattr/syscalls.c, old versioned copies of setxattr, getxattr, ... for programs linked before glibc had them; in a
--     static library they would be second definitions of glibc's own.
--   * libmisc, which no source built here calls (the upstream link drops it).
-- The public headers are <attr/attributes.h>, <attr/error_context.h> and <attr/libattr.h>. Linux only.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "libattr",
    description = "libattr: copying extended attributes between files, and the IRIX-style attribute functions",
    licenses    = { "LGPL-2.1-or-later" },
    repo        = "https://savannah.nongnu.org/projects/attr",
    type        = "package",

    xpm = {
        linux = {
            ["2.6.0"] = {
                url    = {
                    GLOBAL = "https://download.savannah.gnu.org/releases/attr/attr-2.6.0.tar.xz",
                    CN = "https://gitcode.com/mcpp-res-1/libattr/releases/download/2.6.0/libattr-2.6.0.tar.xz",
                },
                sha256 = "6c8a2148a7b85043b68492bce43316b0e2e214fc4e628c7ede078e76e216330b",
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
/* compat.libattr: what configure answers on Linux. */
#ifndef MCPP_LIBATTR_CONFIG_H
#define MCPP_LIBATTR_CONFIG_H
#define _GNU_SOURCE 1
#define _FILE_OFFSET_BITS 64
#define EXPORT extern
#define HAVE_VISIBILITY_ATTRIBUTE 1
#define PACKAGE "attr"
#define PACKAGE_VERSION "2.6.0"
#define VERSION "2.6.0"
/* attr_copy_action() reads which attributes to copy from <SYSCONFDIR>/xattr.conf, the file the system's attr installs. */
#define SYSCONFDIR "/etc"
#endif
]==],
            ["mcpp_generated/public/attr/attributes.h"] = [==[
/* <attr/attributes.h>: upstream's include/attributes.h. Upstream installs it with EXPORT replaced by extern; here the macro says so
   for the time of the include, and a consumer's own EXPORT is kept. */
#pragma push_macro("EXPORT")
#undef EXPORT
#define EXPORT extern
/* ncurses has functions of these two names, and a static program that links both cannot define them twice: here they
   are libattr's own symbols. The source names are unchanged. */
#pragma redefine_extname attr_get libattr_attr_get
#pragma redefine_extname attr_set libattr_attr_set
#include "../../../attr-2.6.0/include/attributes.h"
#undef EXPORT
#pragma pop_macro("EXPORT")
]==],
            ["mcpp_generated/public/attr/error_context.h"] = [==[
/* <attr/error_context.h>: upstream's include/error_context.h. Upstream installs it with EXPORT replaced by extern; here the macro says so
   for the time of the include, and a consumer's own EXPORT is kept. */
#pragma push_macro("EXPORT")
#undef EXPORT
#define EXPORT extern
#include "../../../attr-2.6.0/include/error_context.h"
#undef EXPORT
#pragma pop_macro("EXPORT")
]==],
            ["mcpp_generated/public/attr/libattr.h"] = [==[
/* <attr/libattr.h>: upstream's include/libattr.h. Upstream installs it with EXPORT replaced by extern; here the macro says so
   for the time of the include, and a consumer's own EXPORT is kept. */
#pragma push_macro("EXPORT")
#undef EXPORT
#define EXPORT extern
#include "../../../attr-2.6.0/include/libattr.h"
#undef EXPORT
#pragma pop_macro("EXPORT")
]==],
        },
        include_dirs         = { "mcpp_generated/public", "mcpp_generated/private", "*/include", "attr-2.6.0" },
        private_include_dirs = { "mcpp_generated/private", "*/include", "attr-2.6.0" },
        cflags = { "-include", "config.h" },
        sources = {
            "*/libattr/attr_copy_action.c",
            "*/libattr/attr_copy_check.c",
            "*/libattr/attr_copy_fd.c",
            "*/libattr/attr_copy_file.c",
            "*/libattr/libattr.c",
        },
        targets = { attr = { kind = "lib" } },
        deps    = {},
    },
}
