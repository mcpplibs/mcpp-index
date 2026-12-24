-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- Ada, the WHATWG URL parser, built as upstream's src/CMakeLists.txt builds its library: the unity unit
-- src/ada.cpp (which includes the C interface, ada_c.cpp) with the SIMD percent-encoder and the URLPattern
-- list compiler in units of their own. URLPattern is built in (ADA_INCLUDE_URL_PATTERN, the headers' default
-- 1); its regex provider is the program's, or std::regex's where a program defines
-- ADA_USE_UNSAFE_STD_REGEX_PROVIDER. IDNA is ada's own (no simdutf).
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "ada",
    description = "Ada 4.1.1, a WHATWG-compliant URL parser (static)",
    licenses    = { "Apache-2.0", "MIT" },
    repo        = "https://github.com/ada-url/ada",
    type        = "package",

    xpm = {
        linux = {
            ["4.1.1"] = {
                url = {
                    GLOBAL = "https://github.com/ada-url/ada/archive/refs/tags/v4.1.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/ada/releases/download/4.1.1/ada-4.1.1.tar.gz",
                },
                sha256 = "ed818cfe260ec063e1f1d93fdafca4d158162ba515369bef085adc366a03a41c",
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
        license_files = { "*/LICENSE-APACHE", "*/LICENSE-MIT" },
        generated_files = {
            ["mcpp_generated/unicode_percent_encode.cpp"] = [==[
// src/unicode_percent_encode.cpp as upstream has it, except under cl.exe on ARM64, which cannot brace-initialize a
// NEON vector (error C2078 in neon_percent_mask): the file's scalar encoder is built there.
#include "ada/common_defs.h"
#if defined(_MSC_VER) && !defined(__clang__) && defined(_M_ARM64)
#undef ADA_NEON
#endif
#include "../ada-4.1.1/src/unicode_percent_encode.cpp"
]==],
        },
        include_dirs  = { "*/include" },
        sources       = {
            "*/src/ada.cpp",
            "mcpp_generated/unicode_percent_encode.cpp",
            "*/src/url_pattern_list.cpp",
        },
        cxxflags      = { "-DADA_PERCENT_ENCODE_SIMD_SEPARATE_TU=1", "-DADA_URL_PATTERN_LIST_SEPARATE_TU=1" },
        targets       = { ada = { kind = "lib" } },
        deps          = {},
    },
}
