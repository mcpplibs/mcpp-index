-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- tinyfiledialogs publishes no versioned archive (SourceForge keeps only tinyfiledialogs-current.zip), so the
-- url is its two files of version 3.22.2, at commit 406ec28ea03ab6afb0cbbf0aefa132277a212633 of
-- https://sourceforge.net/p/tinyfiledialogs/code, packed. vcpkg takes the same two files.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "tinyfiledialogs",
    description = "tinyfiledialogs: native message, input, file and colour dialogs",
    licenses    = {"Zlib"},
    repo        = "https://sourceforge.net/projects/tinyfiledialogs/",
    type        = "package",

    xpm = {
        linux = {
            ["3.22.2"] = {
                url    = {
                    GLOBAL = "https://github.com/xlings-res/tinyfiledialogs/releases/download/3.22.2/tinyfiledialogs-3.22.2.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/tinyfiledialogs/releases/download/3.22.2/tinyfiledialogs-3.22.2.tar.gz",
                },
                sha256 = "f7050049157e38c9f0a82fa903a65cbb6cf0c3497bf54c09cac8ea78bbca82bf",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language     = "c++23",
        import_std   = false,
        c_standard   = "gnu11",
        -- The archive's one directory holds tinyfiledialogs.h and tinyfiledialogs.c only.
        include_dirs = { "*" },
        sources      = { "*/tinyfiledialogs.c" },
        targets      = { ["tinyfiledialogs"] = { kind = "lib" } },
        -- On Linux and macOS the dialogs are other programs the library starts (zenity, kdialog, osascript and
        -- so on); only Windows links system libraries (link.exe ignores -l flags, so they are named as libraries).
        windows = { runtime = { libraries = { "comdlg32", "gdi32", "ole32", "shell32", "user32" } } },
    },
}
