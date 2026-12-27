-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "xau",
    description = "X authorization file management library",
    licenses    = {"MIT-Open-Group"},
    repo        = "https://gitlab.freedesktop.org/xorg/lib/libxau",
    type        = "package",

    xpm = {
        linux = {
            ["1.0.12"] = {
                -- 1: GLOBAL is a copy of the upstream archive on xlings-res (downloads from xorg.freedesktop.org stall on
                -- CI runners); sha256 unchanged. Upstream:
                -- https://xorg.freedesktop.org/releases/individual/lib/libXau-1.0.12.tar.gz
                revision = 1,
                url    = {
                    GLOBAL = "https://github.com/xlings-res/libXau/releases/download/1.0.12-src/libXau-1.0.12.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/xau/releases/download/1.0.12/xau-1.0.12.tar.gz",
                },
                sha256 = "2402dd938da4d0a332349ab3d3586606175e19cb32cb9fe013c19f1dc922dcee",
            },
        },
    },

    mcpp = {
        language     = "c++23",
        import_std   = false,
        c_standard   = "c11",
        cflags       = {"-D_GNU_SOURCE", "-D_DEFAULT_SOURCE"},
        include_dirs = {"*/include"},
        sources = {
            "*/AuDispose.c",
            "*/AuFileName.c",
            "*/AuGetAddr.c",
            "*/AuGetBest.c",
            "*/AuLock.c",
            "*/AuRead.c",
            "*/AuUnlock.c",
            "*/AuWrite.c",
        },
        targets = { ["Xau"] = { kind = "shared", soname = "libXau.so.6" } },
        deps = {
            ["compat.xorgproto"] = "2025.1",
        },
    },
}
