-- skl.mics — the MICS umbrella package from the `mcpp` branch.
--
-- One entry, not two. The release asset is the whole mcpp workspace snapshot,
-- and the umbrella member already reaches the header-only `macros` member
-- through its own path dependency (`mics.macros`, whose `include_dirs = {"."}`
-- reaches consumers), so `#include <MICS.h>` works with only this package in
-- the consumer's manifest. A second descriptor over the same archive would add
-- no reachable API and repeat the same sha256.
--
-- 0.1.1 is the first mcpp-branch release whose umbrella manifest states the
-- same identity. It is a new tag, not a re-upload: the v0.1.0-mcpp tag and its
-- digest stay untouched.
--
-- 0.1.2 adds shared-library package targets and Windows exported anchors for
-- the MICS utility and runtime DLLs. The 0.1.1 entry and its digest stay
-- untouched.
--
-- 0.1.3 corrects the umbrella manifest version in the archive: the 0.1.2
-- archive still declared 0.1.1. Package contents are otherwise unchanged. The
-- 0.1.1 and 0.1.2 entries and their digests stay untouched.
--
-- Identity: `namespace = "skl"` is the author prefix the library's modules are
-- exported under (`export module skl.mics;`), and `name = "mics"` is the
-- project name. The upstream manifest `packages/mics/mcpp.toml` states the
-- same pair, so the descriptor and the payload agree — mcpp compares the
-- manifest's package name against the dependency key at prepare time.
package = {
    spec = "1",
    namespace = "skl",
    name = "mics",
    description = "MICS umbrella package: the skl.mics module and the MICS.h registration macros (mcpp branch)",
    licenses = {"Apache-2.0"},
    repo = "https://github.com/Sukanle/MICS",
    type = "package",

    extensions = {
        -- The tag carries the branch suffix and the asset repeats the project
        -- name, so a plain ${tag}.tar.gz template does not describe it.
        autoupdate = {
            tag = "v${version}-mcpp",
            url = "https://github.com/Sukanle/MICS/releases/download/${tag}/mics-mcpp-v${version}.tar.gz",
        },
    },

    xpm = {
        linux   = {
            ['0.1.1'] = {
                url = {
                    GLOBAL = "https://github.com/Sukanle/MICS/releases/download/v0.1.1-mcpp/mics-mcpp-v0.1.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mics/releases/download/0.1.1/mics-0.1.1.tar.gz",
                },
                sha256 = "96ee08777d0f441301cdad6c17d059fe290aa88f328cdaac5ee9afa32643a157",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
            ['0.1.2'] = {
                url = {
                    GLOBAL = "https://github.com/Sukanle/MICS/releases/download/v0.1.2-mcpp/mics-mcpp-v0.1.2.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mics/releases/download/0.1.2/mics-0.1.2.tar.gz",
                },
                sha256 = "c77d3169d422f069afbc0ddb6f103233932a5d2101962326e15ec3d11770f4fb",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
            ['0.1.3'] = {
                url = {
                    GLOBAL = "https://github.com/Sukanle/MICS/releases/download/v0.1.3-mcpp/mics-mcpp-v0.1.3.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mics/releases/download/0.1.3/mics-0.1.3.tar.gz",
                },
                sha256 = "d701990ee790ecde6c8062b768be8275d0eb617547f72ceadb84eb3439117c77",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/packages/mics/mcpp.toml",
}
