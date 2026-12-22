-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- pocketfft's C++ version (the `cpp` branch of mreineck/pocketfft): FFTs of any length in any number of
-- dimensions, one header (pocketfft_hdronly.h, namespace pocketfft). Upstream cuts no tags on that branch,
-- so the archive of a commit is pinned under a date version: 2026.12.01 is 2b80f5e8's commit date (the
-- convention of compat.nanosvg and compat.khrplatform).
package = {
    spec = "1",
    namespace = "compat",
    name = "pocketfft",
    description = "pocketfft (C++): FFTs, DCTs and DSTs of any length in any number of dimensions, header only",
    licenses = {"BSD-3-Clause"},
    repo = "https://github.com/mreineck/pocketfft",
    type = "package",

    xpm = {
        linux = {
            ["2026.12.01"] = {
                url    = {
                    GLOBAL = "https://github.com/mreineck/pocketfft/archive/2b80f5e8f323e5c5f5aa8f4f579265d9c364728d.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/pocketfft/releases/download/2026.12.01/pocketfft-2026.12.01.tar.gz",
                },
                sha256 = "32c7add122bd69bfa6d748e324a6fd4c011742c2b79cc07cb7ac27c3d8ae2e16",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language = "c++23",
        import_std = false,
        license_files = { "*/LICENSE.md" },
        -- Upstream's own spelling: `<pocketfft_hdronly.h>`.
        include_dirs = {"*"},
        sources = {"mcpp_generated/compat_pocketfft_anchor.cpp"},
        generated_files = {
            ["mcpp_generated/compat_pocketfft_anchor.cpp"] =
                "int mcpp_compat_pocketfft_anchor() { return 0; }\n",
        },
        targets = {pocketfft = {kind = "lib"}},
        deps = {},
        -- Its thread pool (std::thread).
        linux = { ldflags = { "-lpthread" } },
    },
}
