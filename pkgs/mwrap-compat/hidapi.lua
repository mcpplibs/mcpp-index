-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.hidapi — Cross-platform C library for USB/Bluetooth HID device access (BSD-3-Clause option).
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "hidapi",
    description = "Cross-platform C library for communicating with USB and Bluetooth HID devices",
    licenses    = { "BSD-3-Clause" },
    repo        = "https://github.com/libusb/hidapi",
    type        = "package",

    xpm = {
        linux = {
            ["0.16.0"] = {
                url = {
                    GLOBAL = "https://github.com/libusb/hidapi/archive/refs/tags/hidapi-0.16.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/hidapi/releases/download/0.16.0/hidapi-0.16.0.tar.gz",
                },
                sha256 = "bc599d295792fe515778f19ce86a49760b0ea5fc114e5258245d470609632bbf",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language      = "c++23",
        import_std    = false,
        c_standard    = "c11",
        license_files = { "*/LICENSE.txt", "*/LICENSE-bsd.txt" },
        include_dirs  = { "*/hidapi" },

        -- Android has no libpthread: its bionic libc carries them.
        target_cfg = { ["cfg(all(linux, not(env = \"android\")))"] = { ldflags = { "-lpthread" } } },
        linux = {
            sources = { "*/linux/hid.c" },
            cflags  = { "-D_GNU_SOURCE", "-fPIC" },
            deps    = { ["compat.libudev"] = "1.0.5" },
        },
        macosx = {
            sources = { "*/mac/hid.c" },
            cflags  = { "-D_DARWIN_C_SOURCE" },
            ldflags = { "-lpthread", "-framework", "IOKit", "-framework", "CoreFoundation" },
        },
        windows = {
            sources = {
                "*/windows/hid.c",
                "*/windows/hidapi_descriptor_reconstruct.c",
            },
            -- No WIN32_LEAN_AND_MEAN: hidapi's headers need NTSTATUS, which the whole windows.h declares.
            cflags = {
                "-DHIDAPI_CMAKE_V0_BUILD",
                "-DHID_API_NO_EXPORT_DEFINE",
                "-D_CRT_SECURE_NO_WARNINGS",
            },
        },

        targets = { hidapi = { kind = "lib" } },
        deps    = {},
    },
}
