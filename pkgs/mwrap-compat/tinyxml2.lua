-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- TinyXML-2, a small DOM XML parser and printer: tinyxml2.cpp and tinyxml2.h, upstream's static library with no
-- definition of its own (char strings, no TINYXML2_EXPORT).
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "tinyxml2",
    description = "TinyXML-2 11.0.0, a small DOM XML parser and printer (static)",
    licenses    = { "Zlib" },
    repo        = "https://github.com/leethomason/tinyxml2",
    type        = "package",

    xpm = {
        linux = {
            ["11.0.0"] = {
                url = {
                    GLOBAL = "https://github.com/leethomason/tinyxml2/archive/refs/tags/11.0.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res-1/tinyxml2/releases/download/11.0.0/tinyxml2-11.0.0.tar.gz",
                },
                sha256 = "5556deb5081fb246ee92afae73efd943c889cef0cafea92b0b82422d6a18f289",
                -- 1: added CN mirror (gitcode mcpp-res-1); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language      = "c++23",
        import_std    = false,
        license_files = { "*/LICENSE.txt" },
        -- Consumers get upstream's public headers only: the build's directory is private and each public
        -- header is forwarded.
        generated_files = {
            ["mcpp_generated/public/tinyxml2.h"] =
                '#include "../../tinyxml2-11.0.0/tinyxml2.h"\n',
        },
        include_dirs         = { "mcpp_generated/public", "*" },
        private_include_dirs = { "*" },
        sources       = { "*/tinyxml2.cpp" },
        targets       = { tinyxml2 = { kind = "lib" } },
        deps          = {},
    },
}
