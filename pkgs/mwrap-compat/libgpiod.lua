-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- libgpiod, the C library of the Linux GPIO character device: the eleven sources of lib/meson.build. Not built: the
-- tools of tools/ (GPL-2.0-or-later), the C++, GLib, Python and Rust bindings, the D-Bus daemon, the tests and
-- examples.
--
-- Upstream's meson.build passes two strings as definitions; GPIOD_API_VERSION_STR is the one the library reads
-- (gpiod_api_version): the core API version meson.build states, 2.2.1 in the release 2.3.2. There is no generated
-- file: the library has no configuration header, and it carries its own copy of the kernel's GPIO header
-- (lib/uapi/gpio.h). -fvisibility=hidden, which upstream sets for its shared library, is not needed here.
--
-- License: LGPL-2.1-or-later for the library (the SPDX lines of lib/ and include/gpiod.h); lib/uapi/gpio.h is the
-- kernel's, GPL-2.0-only WITH Linux-syscall-note. Linux only.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "libgpiod",
    description = "libgpiod: request, read, drive and watch GPIO lines through the Linux character device",
    licenses    = { "LGPL-2.1-or-later" },
    repo        = "https://git.kernel.org/pub/scm/libs/libgpiod/libgpiod.git",
    type        = "package",

    xpm = {
        linux = {
            ["2.3.2"] = {
                url = {
                    GLOBAL = "https://www.kernel.org/pub/software/libs/libgpiod/libgpiod-2.3.2.tar.xz",
                    CN     = "https://gitcode.com/mcpp-res/libgpiod/releases/download/2.3.2/libgpiod-2.3.2.tar.xz",
                },
                sha256 = "dc48fb87cd72019745acb201599caf559556b5d913844df0ed011067d19e9a6b",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
    },

    mcpp = {
        language      = "c++23",
        import_std    = false,
        c_standard    = "gnu11",
        license_files = { "*/LICENSES/LGPL-2.1-or-later.txt" },
        include_dirs  = { "*/include" },
        sources       = {
            "*/lib/chip.c",
            "*/lib/chip-info.c",
            "*/lib/edge-event.c",
            "*/lib/info-event.c",
            "*/lib/internal.c",
            "*/lib/line-config.c",
            "*/lib/line-info.c",
            "*/lib/line-request.c",
            "*/lib/line-settings.c",
            "*/lib/misc.c",
            "*/lib/request-config.c",
        },
        cflags        = { "-D_GNU_SOURCE", "-DGPIOD_API_VERSION_STR=\\\"2.2.1\\\"" },
        targets       = { gpiod = { kind = "lib" } },
        deps          = {},
    },
}
