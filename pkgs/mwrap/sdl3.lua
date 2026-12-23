-- Immutable upstream-aligned mwrap source release (sdl3-m mwrap-3.4.18).
-- The CN mirror is added by a maintainer with mcpp-res access; until then CN
-- users fall back to the GitHub release (docs/cn-mirror.md).
--
-- 3.4.18.1 is a wrapper revision: its templates write the dependency selector
-- unquoted (`mcpplibs.mwrap.sdl3 = ...`); the quoted form is deprecated
-- since mcpp 2026.11.8.1 and removed in 2027.2.
--
-- 3.4.18.2 adds SDL's build switches as the package's features (no-render,
-- no-hidapi, no-render-accelerated), each forwarding to compat.sdl3's.
package = {
    spec = "1",
    namespace = "mcpplibs.mwrap",
    name = "sdl3",
    description = "sdl3-m: SDL 3 (window, input, audio, GPU and platform layer) as C++23 modules",
    licenses = { "Apache-2.0" },
    repo = "https://github.com/mcpplibs/sdl3-m",
    type = "package",
    extensions = {
        autoupdate = {
            tag = "mwrap-${version}",
            url = "https://github.com/mcpplibs/sdl3-m/releases/download/${tag}/sdl3-m-${version}.tar.gz",
        },
    },
    xpm = {
        linux = {
            ["3.4.18.2"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/sdl3-m/releases/download/mwrap-3.4.18.2/sdl3-m-3.4.18.2.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mwrap-sdl3/releases/download/3.4.18.2/sdl3-m-3.4.18.2.tar.gz",
                },
                sha256 = "6c0704208f4b58af832225827b75008c42687ba1b251754d90f1c6004e666430",
            },
            ["3.4.18.1"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/sdl3-m/releases/download/mwrap-3.4.18.1/sdl3-m-3.4.18.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mwrap-sdl3/releases/download/3.4.18.1/sdl3-m-3.4.18.1.tar.gz",
                },
                sha256 = "2a9a3e0182dad0a5718ddbff087a012ddf969e50c04cda1f1f7092d381ac44d5",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
            ["3.4.18"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/sdl3-m/releases/download/mwrap-3.4.18/sdl3-m-3.4.18.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mwrap-sdl3/releases/download/3.4.18/mwrap-sdl3-3.4.18.tar.gz",
                },
                sha256 = "e056750efe3bdb9e03457cb202d7a17f9c942630637656f382ac0604d8a66d08",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },
}
