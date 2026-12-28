-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.wayland-headers — the headers of libwayland-client, -cursor and -egl.
--
-- For a program that opens those libraries where it runs (`compat.sdl3` with `wayland`) and so must not be linked to
-- them: `freedesktop.wayland` gives the library itself. `wayland-client-protocol.h` is not here: it is made from
-- wayland.xml, which whoever uses it has (`compat.sdl3-wayland`).
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "wayland-headers",
    description = "The headers of the Wayland client libraries, with nothing to link: for a program that opens them where it runs",
    licenses    = {"MIT"},
    repo        = "https://gitlab.freedesktop.org/wayland/wayland",
    type        = "package",

    xpm = {
        linux = {
            ["1.24.0"] = {
                url    = "https://gitlab.freedesktop.org/wayland/wayland/-/archive/1.24.0/wayland-1.24.0.tar.gz",
                sha256 = "7800858844751fc7113d7df3678dc6b58b26a056176a65c49a059763045bffd5",
            },
        },
    },

    mcpp = {
        language     = "c++23",
        import_std   = false,
        c_standard   = "c11",
        include_dirs = { "mcpp_generated/public" },
        generated_files = {
            ["mcpp_generated/public/wayland-util.h"] =
                "#include \"../../wayland-1.24.0/src/wayland-util.h\"\n",
            ["mcpp_generated/public/wayland-client-core.h"] =
                "#include \"../../wayland-1.24.0/src/wayland-client-core.h\"\n",
            ["mcpp_generated/public/wayland-client.h"] =
                "#include \"../../wayland-1.24.0/src/wayland-client.h\"\n",
            ["mcpp_generated/public/wayland-cursor.h"] =
                "#include \"../../wayland-1.24.0/cursor/wayland-cursor.h\"\n",
            ["mcpp_generated/public/wayland-egl.h"] =
                "#include \"../../wayland-1.24.0/egl/wayland-egl.h\"\n",
            ["mcpp_generated/public/wayland-egl-core.h"] =
                "#include \"../../wayland-1.24.0/egl/wayland-egl-core.h\"\n",
            -- src/wayland-version.h.in, as meson writes it.
            ["mcpp_generated/public/wayland-version.h"] = [==[
#ifndef WAYLAND_VERSION_H
#define WAYLAND_VERSION_H
#define WAYLAND_VERSION_MAJOR 1
#define WAYLAND_VERSION_MINOR 24
#define WAYLAND_VERSION_MICRO 0
#define WAYLAND_VERSION "1.24.0"
#endif
]==],
            ["mcpp_generated/wayland_headers_anchor.c"] =
                "int mcpp_compat_wayland_headers_anchor(void) { return 0; }\n",
        },
        sources = { "mcpp_generated/wayland_headers_anchor.c" },
        targets = { ["wayland-headers"] = { kind = "lib" } },
        deps    = {},
    },
}
