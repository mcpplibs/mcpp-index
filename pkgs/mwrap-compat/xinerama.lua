-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "xinerama",
    description = "Xinerama extension runtime library and public headers",
    licenses    = {"MIT-Open-Group"},
    repo        = "https://gitlab.freedesktop.org/xorg/lib/libxinerama",
    type        = "package",

    xpm = {
        linux = {
            ["1.1.6"] = {
                -- 1: GLOBAL is a copy of the upstream archive on xlings-res (downloads from xorg.freedesktop.org stall on
                -- CI runners); sha256 unchanged. Upstream:
                -- https://xorg.freedesktop.org/releases/individual/lib/libXinerama-1.1.6.tar.gz
                revision = 1,
                url    = {
                    GLOBAL = "https://github.com/xlings-res/libXinerama/releases/download/1.1.6-src/libXinerama-1.1.6.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/xinerama/releases/download/1.1.6/xinerama-1.1.6.tar.gz",
                },
                sha256 = "c74ee3d05e473671bf86285e2dece345485200bb042bea1540b1e30ff3f74bae",
            },
        },
    },

    mcpp = {
        language     = "c++23",
        import_std   = false,
        c_standard   = "c11",
        cflags       = {"-D_GNU_SOURCE", "-D_DEFAULT_SOURCE"},
        include_dirs = {"*/include", "*/include/X11/extensions", "*/src"},
        sources      = {"*/src/*.c"},
        targets      = { ["Xinerama"] = { kind = "shared", soname = "libXinerama.so.1" } },
        deps = {
            ["compat.x11"]        = "1.8.13",
            ["compat.xext"]       = "1.3.7",
            ["compat.xorgproto"] = "2025.1",
        },
    },
}
