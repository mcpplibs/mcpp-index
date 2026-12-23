package = {
    spec = "1",
    namespace = "compat",
    name = "hev-lwip",
    description = "Hev lwIP fork with transparent TCP and UDP support",
    licenses = { "BSD-3-Clause" },
    repo = "https://github.com/heiher/lwip",
    type = "package",

    extensions = {
        autoupdate = {
            tag = "${version}",
            url = "https://github.com/heiher/lwip/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["2.2.1.12"] = {
                url = {
                    GLOBAL = "https://github.com/heiher/lwip/archive/refs/tags/2.2.1.12.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/hev-lwip/releases/download/2.2.1.12/hev-lwip-2.2.1.12.tar.gz",
                },
                sha256 = "6b6f44cc2a0d01832352bfcd66b007a220d7e5440eb2f18ba86db532a74d3a01",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language = "c++23",
        import_std = false,
        c_standard = "c11",
        include_dirs = { "*/src/include", "*/src/ports/include" },
        sources = {
            "*/src/core/*.c", "*/src/core/ipv4/*.c", "*/src/core/ipv6/*.c",
            "*/src/netif/ethernet.c", "*/src/ports/lib/mem.c",
        },
        linux = {
            cflags = { "-D_DEFAULT_SOURCE" },
            sources = { "*/src/ports/unix/lib/sys_arch.c" },
        },
        macosx = { sources = { "*/src/ports/unix/lib/sys_arch.c" } },
        ios = { sources = { "*/src/ports/unix/lib/sys_arch.c" } },
        windows = {
            sources = { "*/src/ports/win32/lib/sys_arch.c" },
            ldflags = { "-ladvapi32", "-lws2_32" },
        },
        -- Modern Android NDK Bionic `<sys/select.h>` already defines `fd_set`,
        -- so `unix/include/cc.h` (included from public `<lwip/...>` headers)
        -- needs `FD_SET_DEFINED` in both library and consumer TUs. `default`
        -- itself has inert `defines` in mcpp, so `default` implies a named
        -- feature (same pattern as `compat.ngtcp2` / `compat.curl`); outside
        -- Android `cc.h` ignores `FD_SET_DEFINED` (`#if defined(LWIP_UNIX_ANDROID)`).
        features = {
            ["default"]        = { implies = { "android-fd-set" } },
            ["android-fd-set"] = { defines = { "FD_SET_DEFINED" } },
        },
        targets = { ["hev-lwip"] = { kind = "lib" } },
    },
}
