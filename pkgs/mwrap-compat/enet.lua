-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- ENet, reliable and unreliable packets over UDP, built as upstream's CMakeLists builds the static library.
-- unix.c and win32.c are each empty on the other system. The HAS_* definitions are what upstream's configure
-- step finds in glibc and musl, and in macOS's libSystem, which has no gethostbyname_r and gethostbyaddr_r.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "enet",
    description = "ENet 1.3.18, reliable UDP networking (static)",
    licenses    = { "MIT" },
    repo        = "https://github.com/lsalzman/enet",
    type        = "package",

    xpm = {
        linux = {
            ["1.3.18"] = {
                url = {
                    GLOBAL = "https://github.com/lsalzman/enet/archive/refs/tags/v1.3.18.tar.gz",
                    CN = "https://gitcode.com/mcpp-res-1/enet/releases/download/1.3.18/enet-1.3.18.tar.gz",
                },
                sha256 = "28603c895f9ed24a846478180ee72c7376b39b4bb1287b73877e5eae7d96b0dd",
                -- 1: added CN mirror (gitcode mcpp-res-1); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language      = "c++23",
        import_std    = false,
        c_standard    = "c11",
        license_files = { "*/LICENSE" },
        include_dirs  = { "*/include" },
        sources       = {
            "*/callbacks.c",
            "*/compress.c",
            "*/host.c",
            "*/list.c",
            "*/packet.c",
            "*/peer.c",
            "*/protocol.c",
            "*/unix.c",
            "*/win32.c",
        },
        linux         = {
            cflags = {
                "-D_DEFAULT_SOURCE",
                "-DHAS_FCNTL=1", "-DHAS_POLL=1", "-DHAS_GETADDRINFO=1", "-DHAS_GETNAMEINFO=1",
                "-DHAS_GETHOSTBYNAME_R=1", "-DHAS_GETHOSTBYADDR_R=1", "-DHAS_INET_PTON=1", "-DHAS_INET_NTOP=1",
                "-DHAS_MSGHDR_FLAGS=1", "-DHAS_SOCKLEN_T=1",
            },
        },
        macosx        = {
            cflags = {
                "-DHAS_FCNTL=1", "-DHAS_POLL=1", "-DHAS_GETADDRINFO=1", "-DHAS_GETNAMEINFO=1",
                "-DHAS_INET_PTON=1", "-DHAS_INET_NTOP=1", "-DHAS_MSGHDR_FLAGS=1", "-DHAS_SOCKLEN_T=1",
            },
        },
        windows       = {
            runtime = { libraries = { "ws2_32", "winmm" } },
        },
        targets       = { enet = { kind = "lib" } },
        deps          = {},
    },
}
