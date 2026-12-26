-- huxerui.a2ui — A2UI 1.0 renderer, catalog registration, and hosted HuxerUI surfaces.
--
-- Form A: upstream carries its own `mcpp.toml` (`Lib-A2UI-0.1.0/mcpp.toml`),
-- `build.mcpp` (`huxerui.rules`), and `modules/a2ui.cppm` (`export module huxerui.a2ui;`),
-- depending on `huxerui.huxerui = "0.9.5"`.
--
-- 0.1.0 uses plain upstream GitHub URLs (no CN mcpp-res mirror yet).
package = {
    spec        = "1",
    namespace   = "huxerui",
    name        = "a2ui",
    description = "A2UI 1.0 renderer for HuxerUI",
    licenses    = {"MIT"},
    repo        = "https://github.com/HuxerUI/Lib-A2UI",
    type        = "package",

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/HuxerUI/Lib-A2UI/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["0.1.0"] = {
                url    = "https://github.com/HuxerUI/Lib-A2UI/archive/refs/tags/v0.1.0.tar.gz",
                sha256 = "328f32a57b5b1e7f3890e52f03611025a33059b16db4885d2928e78828e8aa9c",
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },
}
