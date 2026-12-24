-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.libxslt — libxslt 1.1.45 with libexslt 0.8.25 (MIT): XSLT 1.0 and the EXSLT functions over
-- compat.libxml2. The headers that upstream's build writes (xsltconfig.h, exsltconfig.h, config.h) are fixed here
-- with the defaults of its CMake build: profiler and threads on; debugger, debug tracing, plugin modules and the
-- EXSLT crypto functions (libgcrypt) off. On Windows the sources read upstream's libxslt/win32config.h.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "libxslt",
    description = "libxslt and libexslt, XSLT 1.0 transformations over libxml2 (static)",
    licenses    = { "MIT" },
    repo        = "https://gitlab.gnome.org/GNOME/libxslt",
    type        = "package",

    xpm = {
        linux = {
            ["1.1.45"] = {
                url    = "https://download.gnome.org/sources/libxslt/1.1/libxslt-1.1.45.tar.xz",
                sha256 = "9acfe68419c4d06a45c550321b3212762d92f41465062ca4ea19e632ee5d216e",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language             = "c++23",
        import_std           = false,
        c_standard           = "c11",
        license_files        = { "*/Copyright" },
        -- config.h, and libxslt's own directory (win32config.h), are for the sources alone.
        -- Consumers see the public headers alone (mcpp_generated/public); the other directories are the build's own.
        include_dirs         = { "mcpp_generated/public", "mcpp_generated/config", "*/libxslt", "mcpp_generated/include", "*" },
        private_include_dirs = { "mcpp_generated/config", "*/libxslt", "*" },
        generated_files      = {
            ["mcpp_generated/public/libexslt/exslt.h"] = '#include "../../../libxslt-1.1.45/libexslt/exslt.h"\n',
            ["mcpp_generated/public/libexslt/exsltexports.h"] = '#include "../../../libxslt-1.1.45/libexslt/exsltexports.h"\n',
            ["mcpp_generated/public/libxslt/attributes.h"] = '#include "../../../libxslt-1.1.45/libxslt/attributes.h"\n',
            ["mcpp_generated/public/libxslt/documents.h"] = '#include "../../../libxslt-1.1.45/libxslt/documents.h"\n',
            ["mcpp_generated/public/libxslt/extensions.h"] = '#include "../../../libxslt-1.1.45/libxslt/extensions.h"\n',
            ["mcpp_generated/public/libxslt/extra.h"] = '#include "../../../libxslt-1.1.45/libxslt/extra.h"\n',
            ["mcpp_generated/public/libxslt/functions.h"] = '#include "../../../libxslt-1.1.45/libxslt/functions.h"\n',
            ["mcpp_generated/public/libxslt/imports.h"] = '#include "../../../libxslt-1.1.45/libxslt/imports.h"\n',
            ["mcpp_generated/public/libxslt/keys.h"] = '#include "../../../libxslt-1.1.45/libxslt/keys.h"\n',
            ["mcpp_generated/public/libxslt/namespaces.h"] = '#include "../../../libxslt-1.1.45/libxslt/namespaces.h"\n',
            ["mcpp_generated/public/libxslt/numbersInternals.h"] = '#include "../../../libxslt-1.1.45/libxslt/numbersInternals.h"\n',
            ["mcpp_generated/public/libxslt/pattern.h"] = '#include "../../../libxslt-1.1.45/libxslt/pattern.h"\n',
            ["mcpp_generated/public/libxslt/preproc.h"] = '#include "../../../libxslt-1.1.45/libxslt/preproc.h"\n',
            ["mcpp_generated/public/libxslt/security.h"] = '#include "../../../libxslt-1.1.45/libxslt/security.h"\n',
            ["mcpp_generated/public/libxslt/templates.h"] = '#include "../../../libxslt-1.1.45/libxslt/templates.h"\n',
            ["mcpp_generated/public/libxslt/transform.h"] = '#include "../../../libxslt-1.1.45/libxslt/transform.h"\n',
            ["mcpp_generated/public/libxslt/transformInternals.h"] = '#include "../../../libxslt-1.1.45/libxslt/transformInternals.h"\n',
            ["mcpp_generated/public/libxslt/trio.h"] = '#include "../../../libxslt-1.1.45/libxslt/trio.h"\n',
            ["mcpp_generated/public/libxslt/triodef.h"] = '#include "../../../libxslt-1.1.45/libxslt/triodef.h"\n',
            ["mcpp_generated/public/libxslt/variables.h"] = '#include "../../../libxslt-1.1.45/libxslt/variables.h"\n',
            ["mcpp_generated/public/libxslt/win32config.h"] = '#include "../../../libxslt-1.1.45/libxslt/win32config.h"\n',
            ["mcpp_generated/public/libxslt/xslt.h"] = '#include "../../../libxslt-1.1.45/libxslt/xslt.h"\n',
            ["mcpp_generated/public/libxslt/xsltInternals.h"] = '#include "../../../libxslt-1.1.45/libxslt/xsltInternals.h"\n',
            ["mcpp_generated/public/libxslt/xsltexports.h"] = '#include "../../../libxslt-1.1.45/libxslt/xsltexports.h"\n',
            ["mcpp_generated/public/libxslt/xsltlocale.h"] = '#include "../../../libxslt-1.1.45/libxslt/xsltlocale.h"\n',
            ["mcpp_generated/public/libxslt/xsltutils.h"] = '#include "../../../libxslt-1.1.45/libxslt/xsltutils.h"\n',
            ["mcpp_generated/include/libxslt/xsltconfig.h"] = [==[
/*
 * Summary: compile-time version information for the XSLT engine
 * Description: compile-time version information for the XSLT engine
 *              this module is autogenerated.
 *
 * Copy: See Copyright for the status of this software.
 *
 * Author: Daniel Veillard
 */

#ifndef __XML_XSLTCONFIG_H__
#define __XML_XSLTCONFIG_H__

#ifdef __cplusplus
extern "C" {
#endif

/**
 * LIBXSLT_DOTTED_VERSION:
 *
 * the version string like "1.2.3"
 */
#define LIBXSLT_DOTTED_VERSION "1.1.45"

/**
 * LIBXSLT_VERSION:
 *
 * the version number: 1.2.3 value is 10203
 */
#define LIBXSLT_VERSION 10145

/**
 * LIBXSLT_VERSION_STRING:
 *
 * the version number string, 1.2.3 value is "10203"
 */
#define LIBXSLT_VERSION_STRING "10145"

/**
 * LIBXSLT_VERSION_EXTRA:
 *
 * extra version information, used to show a Git commit description
 */
#define	LIBXSLT_VERSION_EXTRA ""

/**
 * WITH_XSLT_DEBUG:
 *
 * Activate the compilation of the debug reporting. Speed penalty
 * is insignifiant and being able to run xsltpoc -v is useful. On
 * by default unless --without-debug is passed to configure
 */
#if 0
#define WITH_XSLT_DEBUG
#endif

/**
 * XSLT_NEED_TRIO:
 *
 * should be activated if the existing libc library lacks some of the
 * string formatting function, in that case reuse the Trio ones already
 * compiled in the libxml2 library.
 */

#if 0
#define XSLT_NEED_TRIO
#endif
#ifdef __VMS
#define HAVE_SYS_STAT_H 1
#ifndef XSLT_NEED_TRIO
#define XSLT_NEED_TRIO
#endif
#endif

#ifdef	XSLT_NEED_TRIO
#define	TRIO_REPLACE_STDIO
#endif

/**
 * WITH_XSLT_DEBUGGER:
 *
 * Activate the compilation of the debugger support. Speed penalty
 * is insignifiant.
 * On by default unless --without-debugger is passed to configure
 */
#if 0
#ifndef WITH_DEBUGGER
#define WITH_DEBUGGER
#endif
#endif

/**
 * WITH_PROFILER:
 *
 * Activate the compilation of the profiler. Speed penalty
 * is insignifiant.
 * On by default unless --without-profiler is passed to configure
 */
#if 1
#ifndef WITH_PROFILER
#define WITH_PROFILER
#endif
#endif

/**
 * WITH_MODULES:
 *
 * Whether module support is configured into libxslt
 * Note: no default module path for win32 platforms
 */
#if 0
#ifndef WITH_MODULES
#define WITH_MODULES
#endif
#define LIBXSLT_DEFAULT_PLUGINS_PATH() ""
#endif

/**
 * LIBXSLT_ATTR_FORMAT:
 *
 * This macro is used to indicate to GCC the parameters are printf-like
 */
#ifdef __GNUC__
#define LIBXSLT_ATTR_FORMAT(fmt,args) __attribute__((__format__(__printf__,fmt,args)))
#else
#define LIBXSLT_ATTR_FORMAT(fmt,args)
#endif

/**
 * LIBXSLT_PUBLIC:
 *
 * This macro is used to declare PUBLIC variables for Cygwin and for MSC on Windows
 */
#if !defined LIBXSLT_PUBLIC
#if (defined(__CYGWIN__) || defined _MSC_VER) && !defined IN_LIBXSLT && !defined LIBXSLT_STATIC
#define LIBXSLT_PUBLIC __declspec(dllimport)
#else
#define LIBXSLT_PUBLIC
#endif
#endif

#ifdef __cplusplus
}
#endif

#endif /* __XML_XSLTCONFIG_H__ */
]==],
            ["mcpp_generated/include/libexslt/exsltconfig.h"] = [==[
/*
 * exsltconfig.h: compile-time version information for the EXSLT library
 *
 * See Copyright for the status of this software.
 *
 * daniel@veillard.com
 */

#ifndef __XML_EXSLTCONFIG_H__
#define __XML_EXSLTCONFIG_H__

#ifdef __cplusplus
extern "C" {
#endif

/**
 * LIBEXSLT_DOTTED_VERSION:
 *
 * the version string like "1.2.3"
 */
#define LIBEXSLT_DOTTED_VERSION "0.8.25"

/**
 * LIBEXSLT_VERSION:
 *
 * the version number: 1.2.3 value is 10203
 */
#define LIBEXSLT_VERSION 825

/**
 * LIBEXSLT_VERSION_STRING:
 *
 * the version number string, 1.2.3 value is "10203"
 */
#define LIBEXSLT_VERSION_STRING "825"

/**
 * LIBEXSLT_VERSION_EXTRA:
 *
 * extra version information, used to show a Git commit description
 */
#define	LIBEXSLT_VERSION_EXTRA ""

/**
 * WITH_CRYPTO:
 *
 * Whether crypto support is configured into exslt
 */
#if 0
#define EXSLT_CRYPTO_ENABLED
#endif

/**
 * ATTRIBUTE_UNUSED:
 *
 * This macro is used to flag unused function parameters to GCC
 */
#ifdef __GNUC__
#ifndef ATTRIBUTE_UNUSED
#define ATTRIBUTE_UNUSED __attribute__((unused))
#endif
#else
#define ATTRIBUTE_UNUSED
#endif

#ifdef __cplusplus
}
#endif

#endif /* __XML_EXSLTCONFIG_H__ */
]==],
            ["mcpp_generated/config/config.h"] = [==[
#ifndef MCPP_LIBXSLT_CONFIG_H
#define MCPP_LIBXSLT_CONFIG_H
/* config.h for Linux and macOS; on Windows the sources read libxslt/win32config.h instead. */
#define HAVE_CLOCK_GETTIME 1
#define HAVE_GETTIMEOFDAY 1
#define HAVE_GMTIME_R 1
#define HAVE_INTTYPES_H 1
#define HAVE_LOCALE_H 1
#define HAVE_LOCALTIME_R 1
#define HAVE_SNPRINTF 1
#define HAVE_STAT 1
#define HAVE_STRXFRM_L 1
#define HAVE_SYS_SELECT_H 1
#define HAVE_SYS_STAT_H 1
#define HAVE_SYS_TIME_H 1
#define HAVE_SYS_TYPES_H 1
#define HAVE_UNISTD_H 1
#define HAVE_VSNPRINTF 1
#if defined(__APPLE__)
#define HAVE_XLOCALE_H 1
#define MODULE_EXTENSION ".dylib"
#else
#define MODULE_EXTENSION ".so"
#endif
#define PACKAGE "libxslt"
#define VERSION "1.1.45"
#endif
]==],
        },
        sources              = {
            "*/libxslt/attributes.c",
            "*/libxslt/attrvt.c",
            "*/libxslt/documents.c",
            "*/libxslt/extensions.c",
            "*/libxslt/extra.c",
            "*/libxslt/functions.c",
            "*/libxslt/imports.c",
            "*/libxslt/keys.c",
            "*/libxslt/namespaces.c",
            "*/libxslt/numbers.c",
            "*/libxslt/pattern.c",
            "*/libxslt/preproc.c",
            "*/libxslt/security.c",
            "*/libxslt/templates.c",
            "*/libxslt/transform.c",
            "*/libxslt/variables.c",
            "*/libxslt/xslt.c",
            "*/libxslt/xsltlocale.c",
            "*/libxslt/xsltutils.c",
            "*/libexslt/common.c",
            "*/libexslt/crypto.c",
            "*/libexslt/date.c",
            "*/libexslt/dynamic.c",
            "*/libexslt/exslt.c",
            "*/libexslt/functions.c",
            "*/libexslt/math.c",
            "*/libexslt/saxon.c",
            "*/libexslt/sets.c",
            "*/libexslt/strings.c",
        },
        -- LIBXSLT_STATIC and LIBEXSLT_STATIC are the consumer's too: without them the headers declare every name
        -- __declspec(dllimport) on Windows.
        features             = {
            ["default"]   = { implies = { "staticlib" } },
            ["staticlib"] = { defines = { "LIBXSLT_STATIC", "LIBEXSLT_STATIC" } },
        },
        targets = { xslt = { kind = "lib" } },
        deps    = { ["compat.libxml2"] = "^2.15.4" },
        linux = {
            cflags  = { "-D_GNU_SOURCE" },
            ldflags = { "-lm" },
        },
        windows = {
            cflags = { "-D_CRT_SECURE_NO_WARNINGS", "-D_CRT_NONSTDC_NO_DEPRECATE" },
        },
        -- mcpp does not pass c_standard to cl.exe.
        target_cfg = { ["cfg(compiler = \"msvc\")"] = { cflags = { "/std:c17" } } },
    },
}
