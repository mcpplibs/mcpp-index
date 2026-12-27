-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.uchardet — universal charset detection library (MPL-1.1 / GPL-2.0-or-later / LGPL-2.1-or-later).
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "uchardet",
    description = "Encoding detector library ported from Mozilla universal charset detector",
    licenses    = { "MPL-1.1 OR GPL-2.0-or-later OR LGPL-2.1-or-later" },
    repo        = "https://gitlab.freedesktop.org/uchardet/uchardet",
    type        = "package",

    xpm = {
        linux = {
            ["0.0.8"] = {
                url = {
                    GLOBAL = "https://gitlab.freedesktop.org/uchardet/uchardet/-/archive/v0.0.8/uchardet-v0.0.8.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/uchardet/releases/download/0.0.8/uchardet-0.0.8.tar.gz",
                },
                sha256 = "5aa402a1b5b1dbb8d81096f141ff1224e079f4d3a1db0f79ecca782756d3a416",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language      = "c++23",
        import_std    = false,
        license_files = { "*/COPYING" },
        include_dirs  = { "*/src" },

        sources = {
            "*/src/*.cpp",
            "*/src/LangModels/*.cpp",
        },
        cxxflags = { [[-DVERSION=\"0.0.8\"]] },
        linux    = { cxxflags = { "-fPIC" } },
        windows  = { cxxflags = { "-D_CRT_SECURE_NO_WARNINGS" } },

        targets = { uchardet = { kind = "lib" } },
        deps    = {},
    },
}
