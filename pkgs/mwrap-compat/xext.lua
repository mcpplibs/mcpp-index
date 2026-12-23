-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "xext",
    description = "X11 miscellaneous extensions runtime library and public headers",
    licenses    = {"HPND-sell-variant", "ISC", "MIT", "MIT-Open-Group"},
    repo        = "https://gitlab.freedesktop.org/xorg/lib/libxext",
    type        = "package",

    xpm = {
        linux = {
            ["1.3.7"] = {
                -- 1: GLOBAL is a copy of the upstream archive on xlings-res (downloads from xorg.freedesktop.org stall on
                -- CI runners); sha256 unchanged. Upstream:
                -- https://xorg.freedesktop.org/releases/individual/lib/libXext-1.3.7.tar.gz
                revision = 1,
                url    = {
                    GLOBAL = "https://github.com/xlings-res/libXext/releases/download/1.3.7-src/libXext-1.3.7.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/xext/releases/download/1.3.7/xext-1.3.7.tar.gz",
                },
                sha256 = "6564608dc3b816b0cfddf0c7ddc62bc579055dd70b2f28113a618df2acb64189",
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
        targets      = { ["Xext"] = { kind = "shared", soname = "libXext.so.6" } },
        deps = {
            ["compat.x11"]        = "1.8.13",
            ["compat.xorgproto"] = "2025.1",
        },
    },
}
