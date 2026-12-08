-- Immutable upstream-aligned mwrap source release (mpaland_printf-m mwrap-4.2.2).
-- GLOBAL only: the CN mirror under mcpp-res is a maintainer step; the plain
-- string form is what the lint allows until then (docs/cn-mirror.md).
--
-- The wrapper is Apache-2.0; the vendored mpaland/printf 4.2.2 upstream tree
-- is MIT, and the package deploys LICENSE, NOTICE, and upstream/printf's
-- README.md and LICENSE beside programs (runtime.deploy).
local versions = {
    ["4.2.2"] = {
        url    = "https://github.com/ZheFeng7110/mpaland_printf-m/releases/download/mwrap-4.2.2/mpaland_printf-m-4.2.2.tar.gz",
        sha256 = "75aaa1925c676239eb42dd4f37b9d7bd2f333b5785a96a25eb2aedda4511612f",
    },
}

package = {
    spec        = "1",
    namespace   = "zhefeng7110.mwrap",
    name        = "mpaland_printf",
    description = "mpaland_printf-m: mpaland/printf 4.2.2 C/C++ header and C++23 module wrapper for mcpp (import zhefeng7110.mwrap.mpaland_printf;)",
    licenses    = { "Apache-2.0" },
    repo        = "https://github.com/ZheFeng7110/mpaland_printf-m",
    type        = "package",
    extensions  = {
        autoupdate = {
            tag = "mwrap-${version}",
            url = "https://github.com/ZheFeng7110/mpaland_printf-m/releases/download/${tag}/mpaland_printf-m-${version}.tar.gz",
        },
    },
    xpm = {
        linux   = { ["4.2.2"] = versions["4.2.2"] },
        macosx  = { ["4.2.2"] = versions["4.2.2"] },
        windows = { ["4.2.2"] = versions["4.2.2"] },
    },
}
