-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- plog, the header-only C++ logging library. compat.libdatachannel logs through it.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "plog",
    description = "plog: portable header-only C++ logging library",
    licenses    = { "MIT" },
    repo        = "https://github.com/SergiusTheBest/plog",
    type        = "package",

    xpm = {
        linux = {
            ["1.1.11"] = {
                url = {
                    GLOBAL = "https://github.com/SergiusTheBest/plog/archive/refs/tags/1.1.11.tar.gz",
                    CN = "https://gitcode.com/mcpp-res-1/plog/releases/download/1.1.11/plog-1.1.11.tar.gz",
                },
                sha256 = "d60b8b35f56c7c852b7f00f58cbe9c1c2e9e59566c5b200512d0cdbb6309a7c2",
                -- 1: added CN mirror (gitcode mcpp-res-1); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language        = "c++23",
        import_std      = false,
        license_files   = { "*/LICENSE" },
        include_dirs    = { "*/include" },
        generated_files = {
            ["mcpp_generated/plog_anchor.c"] =
                "int mcpp_compat_plog_anchor(void) { return 0; }\n",
        },
        sources         = { "mcpp_generated/plog_anchor.c" },
        targets         = { plog = { kind = "lib" } },
        deps            = {},
    },
}
