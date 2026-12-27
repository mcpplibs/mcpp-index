-- Immutable upstream-aligned mwrap source releases (openssl-m mwrap-<version>);
-- GLOBAL and CN bytes are identical.
--
-- The wrapper is Apache-2.0; each version links compat.openssl of the same
-- number, exactly (OpenSSL, Apache-2.0, linked statically; the package deploys
-- OpenSSL's README and LICENSE beside programs through runtime.deploy):
--   3.5.9   built at install time by OpenSSL's own Configure for the host; the
--           OpenSSL mcpplibs.mwrap.grpc 1.83.0.1 links, so a program using
--           both takes this one
--   3.5.10  the 3.5 LTS as a source package (no-asm)
--   4.1.1   OpenSSL 4.1 as a source package (no-asm); not an LTS line
-- The module surface is recorded in the archive's src/surface.tsv and rendered
-- by its build.mcpp as the package is built. The wrapper's CI covers Linux
-- x86_64 (GCC, LLVM), Linux aarch64 (LLVM: mcpp's GCC there is a musl
-- toolchain), macOS and Windows; there is no cross target.
package = {
    spec = "1",
    namespace = "mcpplibs.mwrap",
    name = "openssl",
    description = "openssl-m: OpenSSL (libcrypto and libssl) as C++23 modules: every declaration of the headers, the inline functions declared again, the constants and call macros under their names",
    licenses = { "Apache-2.0" },
    repo = "https://github.com/mcpplibs/openssl-m",
    type = "package",
    extensions = {
        autoupdate = {
            tag = "mwrap-${version}",
            url = "https://github.com/mcpplibs/openssl-m/releases/download/${tag}/openssl-m-${version}.tar.gz",
        },
    },
    xpm = {
        linux = {
            ["4.1.1"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/openssl-m/releases/download/mwrap-4.1.1/openssl-m-4.1.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mwrap-openssl/releases/download/4.1.1/openssl-m-4.1.1.tar.gz",
                },
                sha256 = "2082b97ff12b7504d2e91f320940f4d8b83710639f3f70e2aaa382e9e3bdc0ed",
            },
            ["3.5.10"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/openssl-m/releases/download/mwrap-3.5.10/openssl-m-3.5.10.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mwrap-openssl/releases/download/3.5.10/openssl-m-3.5.10.tar.gz",
                },
                sha256 = "888e1240dd294c9b347099d75092f3834db500863dedede02f1afc452d01f2ba",
            },
            ["3.5.9"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/openssl-m/releases/download/mwrap-3.5.9/openssl-m-3.5.9.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mwrap-openssl/releases/download/3.5.9/openssl-m-3.5.9.tar.gz",
                },
                sha256 = "df3d0458c18538b9dc680221e2e78e9b5eacc632d37c33efbc744ac64def5e8f",
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },
}
