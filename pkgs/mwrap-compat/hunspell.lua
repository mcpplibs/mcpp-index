-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- Hunspell, the spell checker and morphological analyser: the static library of the release archive's
-- src/hunspell, as upstream's CMakeLists builds it. Dictionaries (.aff and .dic files) are run-time data and
-- are not part of the package. The release archive carries its generated hunvisapi.h and hunversion.h.
package = {
    spec = "1",
    namespace = "compat",
    name = "hunspell",
    description = "Hunspell spell checker and morphological analyser (static)",
    licenses = { "MPL-1.1", "GPL-2.0-or-later", "LGPL-2.1-or-later" },
    repo = "https://github.com/hunspell/hunspell",
    type = "package",

    xpm = {
        linux = {
            ["1.7.6"] = {
                url = "https://github.com/hunspell/hunspell/releases/download/v1.7.6/hunspell-1.7.6.tar.gz",
                sha256 = "9c650ace31d4d8cc1da925a9507c3de1d50f1a54857af2f72429f517d5d53467",
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language = "c++23",
        import_std = false,
        license_files = { "*/COPYING", "*/COPYING.LESSER", "*/COPYING.MPL", "*/license.hunspell", "*/license.myspell" },
        -- Consumers get the headers upstream installs, and no internal one: a forwarding header each, as
        -- <hunspell.hxx> (upstream's pkg-config path) and as <hunspell/hunspell.hxx>.
        include_dirs = { "mcpp_generated/public", "*/src/hunspell" },
        private_include_dirs = { "*/src/hunspell" },
        sources = { "*/src/hunspell/*.cxx" },
        cxxflags = { "-DHUNSPELL_STATIC", "-DBUILDING_LIBHUNSPELL" },
        -- HUNSPELL_STATIC is the consumer's too: without it hunvisapi.h declares every entry point
        -- __declspec(dllimport) on Windows. A feature's `defines` reach the consumer; `default` implies it.
        features = {
            ["default"] = { implies = { "static" } },
            ["static"]  = { defines = { "HUNSPELL_STATIC" } },
        },
        generated_files = {
            ["mcpp_generated/public/atypes.hxx"] = '#include "../../hunspell-1.7.6/src/hunspell/atypes.hxx"\n',
            ["mcpp_generated/public/hunspell.h"] = '#include "../../hunspell-1.7.6/src/hunspell/hunspell.h"\n',
            ["mcpp_generated/public/hunspell.hxx"] = '#include "../../hunspell-1.7.6/src/hunspell/hunspell.hxx"\n',
            ["mcpp_generated/public/hunversion.h"] = '#include "../../hunspell-1.7.6/src/hunspell/hunversion.h"\n',
            ["mcpp_generated/public/hunvisapi.h"] = '#include "../../hunspell-1.7.6/src/hunspell/hunvisapi.h"\n',
            ["mcpp_generated/public/w_char.hxx"] = '#include "../../hunspell-1.7.6/src/hunspell/w_char.hxx"\n',
            ["mcpp_generated/public/hunspell/atypes.hxx"] = '#include "../../../hunspell-1.7.6/src/hunspell/atypes.hxx"\n',
            ["mcpp_generated/public/hunspell/hunspell.h"] = '#include "../../../hunspell-1.7.6/src/hunspell/hunspell.h"\n',
            ["mcpp_generated/public/hunspell/hunspell.hxx"] = '#include "../../../hunspell-1.7.6/src/hunspell/hunspell.hxx"\n',
            ["mcpp_generated/public/hunspell/hunversion.h"] = '#include "../../../hunspell-1.7.6/src/hunspell/hunversion.h"\n',
            ["mcpp_generated/public/hunspell/hunvisapi.h"] = '#include "../../../hunspell-1.7.6/src/hunspell/hunvisapi.h"\n',
            ["mcpp_generated/public/hunspell/w_char.hxx"] = '#include "../../../hunspell-1.7.6/src/hunspell/w_char.hxx"\n',
        },
        targets = { ["hunspell"] = { kind = "lib" } },
        deps = {},
        windows = {
            cxxflags = { "-D_CRT_SECURE_NO_WARNINGS", "-DNOMINMAX" },
        },
    },
}
