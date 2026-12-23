-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.uriparser — uriparser 1.0.3, RFC 3986 URI parsing in C (BSD-3-Clause; the upstream test suite
-- and fuzzers have other licences and are not built). Both character types, char (the A functions) and
-- wchar_t (the W functions), as upstream builds by default.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "uriparser",
    description = "uriparser, strict RFC 3986 URI parsing and handling in C (static)",
    licenses    = { "BSD-3-Clause" },
    repo        = "https://github.com/uriparser/uriparser",
    type        = "package",

    xpm = {
        linux = {
            ["1.0.3"] = {
                url    = {
                    GLOBAL = "https://github.com/uriparser/uriparser/releases/download/uriparser-1.0.3/uriparser-1.0.3.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/uriparser/releases/download/1.0.3/uriparser-1.0.3.tar.gz",
                },
                sha256 = "b5014a630e61e085787f760c83675a35ef8e719972b05e8f61ff2f48692b15dc",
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
        c_standard           = "c99",
        license_files        = { "*/COPYING.BSD-3-Clause" },
        -- private_include_dirs names the entries of include_dirs that stop at this package.
        include_dirs         = { "*/include", "mcpp_generated/config" },
        private_include_dirs = { "mcpp_generated/config" },
        generated_files      = {
            -- The library has its own reallocarray for the systems without one, so HAVE_REALLOCARRAY is left out.
            ["mcpp_generated/config/UriConfig.h"] = [==[
#ifndef URI_CONFIG_H
#define URI_CONFIG_H 1
#define PACKAGE_VERSION "1.0.3"
#endif
]==],
        },
        sources              = {
            "*/src/UriCommon.c",
            "*/src/UriCompare.c",
            "*/src/UriCopy.c",
            "*/src/UriEscape.c",
            "*/src/UriFile.c",
            "*/src/UriIp4.c",
            "*/src/UriIp4Base.c",
            "*/src/UriMemory.c",
            "*/src/UriNormalize.c",
            "*/src/UriNormalizeBase.c",
            "*/src/UriParse.c",
            "*/src/UriParseBase.c",
            "*/src/UriQuery.c",
            "*/src/UriRecompose.c",
            "*/src/UriResolve.c",
            "*/src/UriSetFragment.c",
            "*/src/UriSetHostAuto.c",
            "*/src/UriSetHostCommon.c",
            "*/src/UriSetHostIp4.c",
            "*/src/UriSetHostIp6.c",
            "*/src/UriSetHostIpFuture.c",
            "*/src/UriSetHostRegName.c",
            "*/src/UriSetPath.c",
            "*/src/UriSetPort.c",
            "*/src/UriSetQuery.c",
            "*/src/UriSetScheme.c",
            "*/src/UriSetUserInfo.c",
            "*/src/UriShorten.c",
            "*/src/UriVersion.c",
        },
        -- URI_STATIC_BUILD: without it the headers declare every function __declspec(dllimport) for MSVC.
        features             = {
            ["default"]   = { implies = { "staticlib" } },
            ["staticlib"] = { defines = { "URI_STATIC_BUILD" } },
        },
        targets              = { ["uriparser"] = { kind = "lib" } },
        deps                 = {},
        -- mcpp does not pass c_standard to cl.exe.
        target_cfg           = { ["cfg(compiler = \"msvc\")"] = { cflags = { "/std:c17" } } },
    },
}
