-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.libexif — libexif 0.6.26, reading and writing the EXIF data of images (LGPL-2.0-or-later).
--
-- The sources are the ones libexif/Makefile.am lists, with the Canon, Fuji, Olympus and Pentax maker notes. Built
-- without gettext: the tag names and descriptions are the English ones. libexif/_stdint.h is in the release.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "libexif",
    description = "libexif: parsing, editing and saving the EXIF data of images (static)",
    licenses    = { "LGPL-2.0-or-later" },
    repo        = "https://github.com/libexif/libexif",
    type        = "package",

    xpm = {
        linux = {
            ["0.6.26"] = {
                url    = {
                    GLOBAL = "https://github.com/libexif/libexif/releases/download/v0.6.26/libexif-0.6.26.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/libexif/releases/download/0.6.26/libexif-0.6.26.tar.gz",
                },
                sha256 = "985d04b8d361fe85acc9a95b949e0bfc4b8b979adace559a6fbdc528be7ec9e5",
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
        c_standard      = "c99",
        license_files   = { "*/COPYING" },
        include_dirs    = { "*", "mcpp_generated/config" },
        private_include_dirs = { "mcpp_generated/config" },
        generated_files = {
            ["mcpp_generated/config/config.h"] = [==[
#ifndef MCPP_LIBEXIF_CONFIG_H
#define MCPP_LIBEXIF_CONFIG_H
#define GETTEXT_PACKAGE "libexif-12"
#define PACKAGE "libexif"
#define PACKAGE_NAME "EXIF library"
#define PACKAGE_STRING "EXIF library 0.6.26"
#define PACKAGE_TARNAME "libexif"
#define PACKAGE_VERSION "0.6.26"
#define VERSION "0.6.26"
#if defined(_WIN32)
#define HAVE_LOCALTIME_S 1
#else
#define HAVE_LOCALTIME_R 1
#endif
#if defined(_MSC_VER) && !defined(_SSIZE_T_DEFINED)
/* exif-loader.c counts with ssize_t, which the Microsoft headers do not define. */
#define _SSIZE_T_DEFINED
#include <stddef.h>
typedef ptrdiff_t ssize_t;
#endif
#endif
]==],
        },
        sources         = {
            "*/libexif/canon/exif-mnote-data-canon.c",
            "*/libexif/canon/mnote-canon-entry.c",
            "*/libexif/canon/mnote-canon-tag.c",
            "*/libexif/exif-byte-order.c",
            "*/libexif/exif-content.c",
            "*/libexif/exif-data.c",
            "*/libexif/exif-entry.c",
            "*/libexif/exif-format.c",
            "*/libexif/exif-gps-ifd.c",
            "*/libexif/exif-ifd.c",
            "*/libexif/exif-loader.c",
            "*/libexif/exif-log.c",
            "*/libexif/exif-mem.c",
            "*/libexif/exif-mnote-data.c",
            "*/libexif/exif-tag.c",
            "*/libexif/exif-utils.c",
            "*/libexif/fuji/exif-mnote-data-fuji.c",
            "*/libexif/fuji/mnote-fuji-entry.c",
            "*/libexif/fuji/mnote-fuji-tag.c",
            "*/libexif/olympus/exif-mnote-data-olympus.c",
            "*/libexif/olympus/mnote-olympus-entry.c",
            "*/libexif/olympus/mnote-olympus-tag.c",
            "*/libexif/pentax/exif-mnote-data-pentax.c",
            "*/libexif/pentax/mnote-pentax-entry.c",
            "*/libexif/pentax/mnote-pentax-tag.c",
        },
        linux           = {
            cflags  = { "-D_DEFAULT_SOURCE" },
            ldflags = { "-lm" },
        },
        windows         = { cflags = { "-D_CRT_SECURE_NO_WARNINGS" } },
        targets         = { exif = { kind = "lib" } },
        deps            = {},
    },
}
