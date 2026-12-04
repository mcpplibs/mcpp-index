-- Form B pure-C in-graph source build for libssh2 (SSH2 client library).
--
-- Uses `compat.mbedtls@3.6.8` (`LIBSSH2_MBEDTLS`) and `compat.zlib@1.3.2`
-- (`LIBSSH2_HAVE_ZLIB`, gated behind the `zlib` default feature) so the entire
-- dependency closure builds natively inside mcpp's build graph with zero
-- `install()` hooks or host-coupled `platform-sdk` — supporting Linux glibc,
-- Linux musl static (`mcpp pack --mode static`), macOS, Windows, Android, and
-- iOS uniformly.
--
-- Source list matches upstream `src/Makefile.inc`'s `CSOURCES` (26 files):
-- `crypto.c` includes `mbedtls.c`, `agent.c` includes `agent_win.c`, and
-- `bcrypt_pbkdf.c` includes `blowfish.c`.
--
-- GLOBAL only: the CN mirror under mcpp-res is a maintainer step; the plain
-- string form is what the lint allows until then (docs/cn-mirror.md).
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "libssh2",
    description = "Client-side C library implementing the SSH2 protocol (in-graph static build with mbedTLS)",
    licenses    = { "BSD-3-Clause" },
    repo        = "https://github.com/libssh2/libssh2",
    type        = "package",

    extensions = {
        autoupdate = {
            tag = "libssh2-${version}",
            url = "https://github.com/libssh2/libssh2/releases/download/${tag}/libssh2-${version}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["1.11.1"] = {
                url    = "https://github.com/libssh2/libssh2/releases/download/libssh2-1.11.1/libssh2-1.11.1.tar.gz",
                sha256 = "d9ec76cbe34db98eec3539fe2c899d26b0c837cb3eb466a56b0f109cabf658f7",
            },
        },
        macosx = {
            ["1.11.1"] = {
                url    = "https://github.com/libssh2/libssh2/releases/download/libssh2-1.11.1/libssh2-1.11.1.tar.gz",
                sha256 = "d9ec76cbe34db98eec3539fe2c899d26b0c837cb3eb466a56b0f109cabf658f7",
            },
        },
        windows = {
            ["1.11.1"] = {
                url    = "https://github.com/libssh2/libssh2/releases/download/libssh2-1.11.1/libssh2-1.11.1.tar.gz",
                sha256 = "d9ec76cbe34db98eec3539fe2c899d26b0c837cb3eb466a56b0f109cabf658f7",
            },
        },
    },

    mcpp = {
        language      = "c++23",
        import_std    = false,
        c_standard    = "c11",
        include_dirs  = {
            "*/include",
            "*/src",
            "mcpp_generated",
        },
        license_files = { "*/COPYING" },
        cflags        = {
            "-DHAVE_CONFIG_H",
            "-DLIBSSH2_MBEDTLS",
        },
        generated_files = {
            ["mcpp_generated/libssh2_config.h"] = [==[
#ifndef MCPP_LIBSSH2_CONFIG_H
#define MCPP_LIBSSH2_CONFIG_H
#if defined(_WIN32)
#  define HAVE_SELECT 1
#  define HAVE_SNPRINTF 1
#  define HAVE_INTTYPES_H 1
#  define HAVE_STRTOLL 1
#else
#  define HAVE_UNISTD_H 1
#  define HAVE_INTTYPES_H 1
#  define HAVE_SYS_SELECT_H 1
#  define HAVE_SYS_UIO_H 1
#  define HAVE_SYS_SOCKET_H 1
#  define HAVE_SYS_IOCTL_H 1
#  define HAVE_SYS_TIME_H 1
#  define HAVE_SYS_UN_H 1
#  define HAVE_ARPA_INET_H 1
#  define HAVE_NETINET_IN_H 1
#  define HAVE_GETTIMEOFDAY 1
#  define HAVE_STRTOLL 1
#  define HAVE_SNPRINTF 1
#  define HAVE_POLL 1
#  define HAVE_SELECT 1
#  define HAVE_O_NONBLOCK 1
#endif
#endif /* MCPP_LIBSSH2_CONFIG_H */
]==],
        },
        sources       = {
            "*/src/agent.c",
            "*/src/bcrypt_pbkdf.c",
            "*/src/channel.c",
            "*/src/comp.c",
            "*/src/chacha.c",
            "*/src/cipher-chachapoly.c",
            "*/src/crypt.c",
            "*/src/crypto.c",
            "*/src/global.c",
            "*/src/hostkey.c",
            "*/src/keepalive.c",
            "*/src/kex.c",
            "*/src/knownhost.c",
            "*/src/mac.c",
            "*/src/misc.c",
            "*/src/packet.c",
            "*/src/pem.c",
            "*/src/poly1305.c",
            "*/src/publickey.c",
            "*/src/scp.c",
            "*/src/session.c",
            "*/src/sftp.c",
            "*/src/transport.c",
            "*/src/userauth.c",
            "*/src/userauth_kbd_packet.c",
            "*/src/version.c",
        },
        features      = {
            ["default"] = { implies = { "zlib" } },
            ["zlib"]    = {
                defines = { "LIBSSH2_HAVE_ZLIB" },
                deps    = { ["compat.zlib"] = "1.3.2" },
            },
        },
        targets       = { ["libssh2"] = { kind = "lib" } },
        deps          = {
            ["compat.mbedtls"] = "3.6.8",
        },

        linux = {
            cflags = { "-D_DEFAULT_SOURCE" },
        },
        macosx = {
            cflags = { "-D_DARWIN_C_SOURCE" },
        },
        windows = {
            cflags  = { "-DWIN32_LEAN_AND_MEAN", "-D_CRT_SECURE_NO_WARNINGS" },
            ldflags = { "-lws2_32", "-lbcrypt", "-luser32" },
        },
    },
}
