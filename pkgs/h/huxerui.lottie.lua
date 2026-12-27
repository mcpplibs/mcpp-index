-- huxerui.lottie — Lottie vector animation component backed by ThorVG for HuxerUI.
--
-- Form A: upstream carries its own `mcpp.toml` (`Lib-Lottie-0.1.0/mcpp.toml`)
-- and `build.mcpp` (`huxerui.rules`) and exports `import huxerui.lottie;`
-- (`modules/lottie.cppm`), depending on `huxerui.huxerui = "0.5.5"` and
-- `compat.thorvg = "1.1.3"`.
--
-- 0.1.0 uses plain upstream GitHub URLs (no CN mcpp-res mirror yet).
-- 0.1.1 uses HuxerUI 0.9.7. Earlier releases retain their original dependencies.
package = {
    spec        = "1",
    namespace   = "huxerui",
    name        = "lottie",
    description = "Lottie vector animation component backed by ThorVG for HuxerUI",
    licenses    = {"MIT"},
    repo        = "https://github.com/HuxerUI/Lib-Lottie",
    type        = "package",

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/HuxerUI/Lib-Lottie/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["0.1.1"] = {
                url    = "https://github.com/HuxerUI/Lib-Lottie/archive/refs/tags/v0.1.1.tar.gz",
                sha256 = "edbedd33fd536abe5682ab1611f9b4022de70d740469384418eea88f439aaf1b",
            },
            ["0.1.0"] = {
                url = {
                    GLOBAL = "https://github.com/HuxerUI/Lib-Lottie/archive/refs/tags/v0.1.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/huxerui-lottie/releases/download/0.1.0/huxerui-lottie-0.1.0.tar.gz",
                },
                sha256 = "d4c122867e3b002c71012d1d46c84bc1409d571f847d59636bb3808a997457ce",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },
}
