-- huxerui.pdf — HuxerUI PDF document and declarative view package as a native mcpp module package.
--
-- Form A: upstream carries its own `mcpp.toml` (`Lib-PDF-0.2.1/mcpp.toml`) and
-- `build.mcpp` (`huxerui.rules`) and exports `import huxerui.pdf;`
-- (`modules/pdf.cppm`), depending on `huxerui.huxerui = "0.5.5"` and
-- `compat.pdfium = "8165"`.
--
-- 0.2.1 uses plain upstream GitHub URLs across all platforms (no CN mcpp-res
-- mirror yet).
-- 0.2.2 uses HuxerUI 0.9.7. Earlier releases retain their original dependencies.
package = {
    spec        = "1",
    namespace   = "huxerui",
    name        = "pdf",
    description = "PDF document and declarative view component for HuxerUI, powered by PDFium",
    licenses    = {"MIT"},
    repo        = "https://github.com/HuxerUI/Lib-PDF",
    type        = "package",

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/HuxerUI/Lib-PDF/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["0.2.2"] = {
                url    = "https://github.com/HuxerUI/Lib-PDF/archive/refs/tags/v0.2.2.tar.gz",
                sha256 = "8dc60b39b72cc2c07d7c24b3a7150a2e9f9a2186e4d8fe977a0e6c991efedc61",
            },
            ["0.2.1"] = {
                url = {
                    GLOBAL = "https://github.com/HuxerUI/Lib-PDF/archive/refs/tags/v0.2.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/huxerui-pdf/releases/download/0.2.1/huxerui-pdf-0.2.1.tar.gz",
                },
                sha256 = "075cf0a73e51ce722f9404255a3fdf9b95db64fae9ac1948cdf799f587ebcece",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },
}
