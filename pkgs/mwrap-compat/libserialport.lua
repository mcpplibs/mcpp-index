-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.libserialport — libserialport 0.1.2, serial port access for C (LGPL-3.0-or-later).
--
-- The sources are the ones upstream's Makefile.am lists for each system. config.h carries what configure finds
-- on Linux and macOS; Windows needs none: LIBSERIALPORT_MSBUILD, upstream's switch for a build without configure,
-- defines what internal code reads. The same macro has to reach a consumer's units, so it is the feature
-- `staticlib`: without it <libserialport.h> declares every function __declspec(dllimport) for an MSVC target,
-- which a static library does not provide. No header other than the Windows one reads it.
-- libserialport.h of this release states package version 0.1.1; the header is upstream's and is not changed.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "libserialport",
    description = "Cross-platform C library for serial ports: enumeration, configuration and I/O (static)",
    licenses    = { "LGPL-3.0-or-later" },
    repo        = "https://github.com/sigrokproject/libserialport",
    type        = "package",

    xpm = {
        linux = {
            ["0.1.2"] = {
                url    = {
                    GLOBAL = "https://github.com/sigrokproject/libserialport/releases/download/libserialport-0.1.2/libserialport-0.1.2.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/libserialport/releases/download/0.1.2/libserialport-0.1.2.tar.gz",
                },
                sha256 = "5deb92b5ca72c0347b07b786848350deca2dcfd975ce613b8e0e1d947a4b4ca9",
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
        -- Consumers see the public headers alone (mcpp_generated/public); the other directories are the build's own.
        include_dirs         = { "mcpp_generated/public", "*" },
        private_include_dirs = { "*" },
        generated_files = {
            ["mcpp_generated/public/libserialport.h"] = '#include "../../libserialport-0.1.2/libserialport.h"\n',
            ["mcpp_generated/config/config.h"] = [==[
#ifndef MCPP_LIBSERIALPORT_CONFIG_H
#define MCPP_LIBSERIALPORT_CONFIG_H
/* Static library: no symbol visibility attributes. */
#define SP_API
#define SP_PRIV

#define HAVE_REALPATH 1
#define HAVE_SYS_FILE_H 1
#define HAVE_FLOCK 1
#define HAVE_CLOCK_GETTIME 1

#if defined(__linux__)
#define HAVE_STRUCT_SERIAL_STRUCT 1
#define HAVE_DECL_BOTHER 1
/* PowerPC has no struct termios2; its struct termios carries the speeds. */
#if defined(__powerpc__) || defined(__powerpc64__)
#define HAVE_STRUCT_TERMIOS_C_ISPEED 1
#define HAVE_STRUCT_TERMIOS_C_OSPEED 1
#define HAVE_TERMIOS_SPEED 1
#else
#define HAVE_STRUCT_TERMIOS2 1
#define HAVE_STRUCT_TERMIOS2_C_ISPEED 1
#define HAVE_STRUCT_TERMIOS2_C_OSPEED 1
#define HAVE_TERMIOS2_SPEED 1
#endif
#endif
#endif
]==],
        },
        sources         = { "*/serialport.c", "*/timing.c" },
        linux           = {
            sources              = { "*/linux.c", "*/linux_termios.c" },
            include_dirs         = { "mcpp_generated/config" },
            private_include_dirs = { "mcpp_generated/config" },
            cflags               = { "-DLIBSERIALPORT_ATBUILD" },
        },
        macosx          = {
            sources              = { "*/macosx.c" },
            include_dirs         = { "mcpp_generated/config" },
            private_include_dirs = { "mcpp_generated/config" },
            cflags               = { "-DLIBSERIALPORT_ATBUILD" },
            ldflags              = { "-framework", "IOKit", "-framework", "CoreFoundation" },
        },
        windows         = {
            sources = { "*/windows.c" },
            runtime = { libraries = { "setupapi", "cfgmgr32", "advapi32" } },
        },
        features        = {
            ["default"]   = { implies = { "staticlib" } },
            ["staticlib"] = { defines = { "LIBSERIALPORT_MSBUILD" } },
        },
        targets         = { serialport = { kind = "lib" } },
        deps            = {},
    },
}
