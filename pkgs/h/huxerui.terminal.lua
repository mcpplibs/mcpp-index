-- huxerui.terminal — HuxerUI VT100/xterm terminal emulator, PTY shell, and declarative view component.
--
-- Form A: upstream carries its own `mcpp.toml` (`Lib-Terminal-0.1.0/mcpp.toml`),
-- `build.mcpp` (`huxerui.rules`), and hand-maintained `modules/terminal.cppm`
-- (`export module huxerui.terminal;`) with vendored scrollback-patched `libvterm 0.3.3`,
-- depending on `huxerui.huxerui = "0.5.5"` and `compat.utf8proc = "2.10.0"`.
-- 0.1.1 uses HuxerUI 0.9.7. Earlier releases retain their original dependencies.
package = {
    spec        = "1",
    namespace   = "huxerui",
    name        = "terminal",
    description = "Cross-platform terminal emulator, PTY shell, and view component for HuxerUI",
    licenses    = {"MIT"},
    repo        = "https://github.com/HuxerUI/Lib-Terminal",
    type        = "package",

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/HuxerUI/Lib-Terminal/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["0.1.1"] = {
                url    = "https://github.com/HuxerUI/Lib-Terminal/archive/refs/tags/v0.1.1.tar.gz",
                sha256 = "eacf108fc1ae094fc0956ea09c33fa949eac35b735dff7349320d7488023325d",
            },
            ["0.1.0"] = {
                url    = {
                    GLOBAL = "https://github.com/HuxerUI/Lib-Terminal/archive/refs/tags/v0.1.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/huxerui-terminal/releases/download/0.1.0/huxerui-terminal-0.1.0.tar.gz",
                },
                sha256 = "f9723074d6908ed33a510a0a060f5b98c40e390ad5388488aa4f8c830349a1e7",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },
}
