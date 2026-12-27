-- huxerui.git — HuxerUI asynchronous Git repository inspection and operations package.
--
-- Form A: upstream carries its own `mcpp.toml` (`Lib-Git-0.1.1/mcpp.toml`),
-- `build.mcpp` (`huxerui.rules`), and `modules/git.cppm` (`export module huxerui.git;`),
-- depending on `huxerui.huxerui = "0.5.5"` and `compat.libgit2 = "1.9.7"`.
-- 0.1.2 uses HuxerUI 0.9.7. Earlier releases retain their original dependencies.
package = {
    spec        = "1",
    namespace   = "huxerui",
    name        = "git",
    description = "Repository inspection and Git operations for HuxerUI",
    licenses    = {"MIT"},
    repo        = "https://github.com/HuxerUI/Lib-Git",
    type        = "package",

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/HuxerUI/Lib-Git/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["0.1.2"] = {
                url    = "https://github.com/HuxerUI/Lib-Git/archive/refs/tags/v0.1.2.tar.gz",
                sha256 = "e88f23f37f8fb9373e9db56ea6f526d0698d839b714245b7fabe27f3049d8606",
            },
            ["0.1.1"] = {
                url    = {
                    GLOBAL = "https://github.com/HuxerUI/Lib-Git/archive/refs/tags/v0.1.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/huxerui-git/releases/download/0.1.1/huxerui-git-0.1.1.tar.gz",
                },
                sha256 = "43eb826f58d61f6b6788b50615ef3278a4155e1fa4be7917cab55721d2c23778",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },
}
