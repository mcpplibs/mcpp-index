-- huxerui.markdown — HuxerUI Markdown parser and declarative view component as a native mcpp module package.
--
-- Form A: upstream carries its own `mcpp.toml` (`Lib-Markdown-0.3.1/mcpp.toml`)
-- with vendored `md4c` (C99) and exports `import huxerui.markdown;`
-- (`modules/markdown.cppm` and `modules/macros.cppm`), depending on
-- `huxerui.huxerui = "0.5.5"` for transitive SDK and platform dependencies.
--
-- 0.3.1 uses plain upstream GitHub URLs (no CN mcpp-res mirror yet).
-- 0.3.2 uses HuxerUI 0.9.7. Earlier releases retain their original dependencies.
package = {
    spec        = "1",
    namespace   = "huxerui",
    name        = "markdown",
    description = "Native CommonMark and GFM Markdown parser and declarative view component for HuxerUI",
    licenses    = {"MIT"},
    repo        = "https://github.com/HuxerUI/Lib-Markdown",
    type        = "package",

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/HuxerUI/Lib-Markdown/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["0.3.2"] = {
                url    = "https://github.com/HuxerUI/Lib-Markdown/archive/refs/tags/v0.3.2.tar.gz",
                sha256 = "11d48bfede0a1443a23f35c352b157352767acad8cd8f356cf04b0d88818dee6",
            },
            ["0.3.1"] = {
                url = {
                    GLOBAL = "https://github.com/HuxerUI/Lib-Markdown/archive/refs/tags/v0.3.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/huxerui-markdown/releases/download/0.3.1/huxerui-markdown-0.3.1.tar.gz",
                },
                sha256 = "0e8be37f40b0377bec57e5354dc3dd1114544db92724eadbb027adf53e1a6f2a",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },
}
