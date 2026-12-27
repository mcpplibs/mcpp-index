-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.libxml2 — libxml2 2.15.4, the GNOME XML and HTML parser and toolkit (MIT). The two headers that
-- upstream's build generates are fixed here with the defaults of its CMake build: SAX, tree, push parser,
-- reader, writer, serializer, XPath, XPointer, XInclude, C14N, catalogs, DTD, XML Schema and RELAX NG
-- validation, regular expressions, HTML, dynamic modules, threads; schematron, HTTP, ICU, zlib and
-- thread-local storage off. iconv is the C library's (Linux) or the system's (macOS); Windows has none and uses
-- libxml2's own UTF-8, UTF-16, Latin-1, ASCII and ISO-8859-* converters.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "libxml2",
    description = "libxml2, XML and HTML parsing, XPath and schema validation (static)",
    licenses    = { "MIT" },
    repo        = "https://gitlab.gnome.org/GNOME/libxml2",
    type        = "package",

    xpm = {
        linux = {
            ["2.15.4"] = {
                url    = {
                    GLOBAL = "https://download.gnome.org/sources/libxml2/2.15/libxml2-2.15.4.tar.xz",
                    CN     = "https://gitcode.com/mcpp-res/libxml2/releases/download/2.15.4/libxml2-2.15.4.tar.xz",
                },
                sha256 = "98087fd181d9070724f3fbc65c7377db03038eb92bd882374daff44940138821",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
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
        -- config.h is for the sources alone.
        include_dirs         = { "*/include", "mcpp_generated/include", "mcpp_generated/config" },
        private_include_dirs = { "mcpp_generated/config" },
        generated_files      = {
            ["mcpp_generated/include/libxml/xmlversion.h"] = [==[
#ifndef __XML_VERSION_H__
#define __XML_VERSION_H__

#define LIBXML_DOTTED_VERSION "2.15.4"
#define LIBXML_VERSION 21504
#define LIBXML_VERSION_STRING "21504"
#define LIBXML_VERSION_EXTRA ""
#define LIBXML_TEST_VERSION xmlCheckVersion(21504);

#define LIBXML_THREAD_ENABLED
#define LIBXML_TREE_ENABLED
#define LIBXML_OUTPUT_ENABLED
#define LIBXML_PUSH_ENABLED
#define LIBXML_READER_ENABLED
#define LIBXML_PATTERN_ENABLED
#define LIBXML_WRITER_ENABLED
#define LIBXML_SAX1_ENABLED
#define LIBXML_VALID_ENABLED
#define LIBXML_HTML_ENABLED
#undef LIBXML_LEGACY_ENABLED
#define LIBXML_C14N_ENABLED
#define LIBXML_CATALOG_ENABLED
#define LIBXML_SGML_CATALOG_ENABLED
#define LIBXML_XPATH_ENABLED
#define LIBXML_XPTR_ENABLED
#define LIBXML_XINCLUDE_ENABLED
#if !defined(_WIN32)
#define LIBXML_ICONV_ENABLED
#endif
#define LIBXML_ISO8859X_ENABLED
#define LIBXML_DEBUG_ENABLED
#undef LIBXML_UNICODE_ENABLED
#define LIBXML_REGEXP_ENABLED
#define LIBXML_AUTOMATA_ENABLED
#define LIBXML_RELAXNG_ENABLED
#define LIBXML_SCHEMAS_ENABLED
#define LIBXML_MODULES_ENABLED
#if defined(_WIN32)
#define LIBXML_MODULE_EXTENSION ".dll"
#elif defined(__APPLE__)
#define LIBXML_MODULE_EXTENSION ".dylib"
#else
#define LIBXML_MODULE_EXTENSION ".so"
#endif

#include <libxml/xmlexports.h>

#endif
]==],
            ["mcpp_generated/config/config.h"] = [==[
#ifndef MCPP_LIBXML2_CONFIG_H
#define MCPP_LIBXML2_CONFIG_H
#define HAVE_STDINT_H 1
#define XML_SYSCONFDIR "/etc"
#if !defined(_WIN32)
#define HAVE_DLOPEN 1
#define HAVE_DECL_GLOB 1
#define HAVE_DECL_MMAP 1
#if defined(__linux__) || defined(__APPLE__)
#define HAVE_DECL_GETENTROPY 1
#endif
#endif
#if defined(__GNUC__)
#define HAVE_FUNC_ATTRIBUTE_DESTRUCTOR 1
#endif
#endif
]==],
        },
        cflags               = { "-DLIBXML_STATIC" },
        sources              = {
            "*/buf.c",
            "*/c14n.c",
            "*/catalog.c",
            "*/chvalid.c",
            "*/debugXML.c",
            "*/dict.c",
            "*/encoding.c",
            "*/entities.c",
            "*/error.c",
            "*/globals.c",
            "*/hash.c",
            "*/HTMLparser.c",
            "*/HTMLtree.c",
            "*/list.c",
            "*/parser.c",
            "*/parserInternals.c",
            "*/pattern.c",
            "*/relaxng.c",
            "*/SAX2.c",
            "*/threads.c",
            "*/tree.c",
            "*/uri.c",
            "*/valid.c",
            "*/xinclude.c",
            "*/xlink.c",
            "*/xmlIO.c",
            "*/xmlmemory.c",
            "*/xmlmodule.c",
            "*/xmlreader.c",
            "*/xmlregexp.c",
            "*/xmlsave.c",
            "*/xmlschemas.c",
            "*/xmlschemastypes.c",
            "*/xmlstring.c",
            "*/xmlwriter.c",
            "*/xpath.c",
            "*/xpointer.c",
        },
        linux                = {
            cflags  = { "-D_GNU_SOURCE" },
            ldflags = { "-lm", "-ldl", "-lpthread" },
        },
        macosx               = {
            ldflags = { "-liconv" },
        },
        windows              = {
            cflags  = { "-D_CRT_SECURE_NO_WARNINGS", "-D_CRT_NONSTDC_NO_DEPRECATE" },
            -- dict.c seeds its hashes with BCryptGenRandom.
            runtime = { libraries = { "bcrypt" } },
        },
        -- LIBXML_STATIC is the consumer's too: without it <libxml/...> declares every name __declspec(dllimport).
        features             = {
            ["default"]   = { implies = { "staticlib" } },
            ["staticlib"] = { defines = { "LIBXML_STATIC" } },
        },
        targets              = { xml2 = { kind = "lib" } },
        deps                 = {},
        -- mcpp does not pass c_standard to cl.exe.
        target_cfg           = { ["cfg(compiler = \"msvc\")"] = { cflags = { "/std:c17" } } },
    },
}
