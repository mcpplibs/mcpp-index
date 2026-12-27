-- Immutable upstream-aligned mwrap source releases (libmysqlclient-m
-- mwrap-<version>); GLOBAL and CN bytes are identical.
--
-- The wrapper is Apache-2.0; each version links wellwei.libmysqlclient of the
-- same number, exactly (the MySQL C client library, GPL-2.0-only with the
-- Universal FOSS Exception, built from source and linked statically; glibc on
-- Linux), and deploys upstream's README and LICENSE beside programs through
-- runtime.deploy. It is the client compat.mysql-connector-cpp's JDBC links, so
-- a program that uses both holds one copy.
-- The module surface is generated from the public headers by the repository's
-- tools/surface.py, and its CI checks that src/ matches them.
package = {
    spec = "1",
    namespace = "mcpplibs.mwrap",
    name = "libmysqlclient",
    description = "libmysqlclient-m: the MySQL C API as C++23 modules: every declaration of the client library's headers and their macro constants",
    licenses = { "Apache-2.0" },
    repo = "https://github.com/mcpplibs/libmysqlclient-m",
    type = "package",
    extensions = {
        autoupdate = {
            tag = "mwrap-${version}",
            url = "https://github.com/mcpplibs/libmysqlclient-m/releases/download/${tag}/libmysqlclient-m-${version}.tar.gz",
        },
    },
    xpm = {
        linux = {
            ["8.4.6"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/libmysqlclient-m/releases/download/mwrap-8.4.6/libmysqlclient-m-8.4.6.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mwrap-libmysqlclient/releases/download/8.4.6/libmysqlclient-m-8.4.6.tar.gz",
                },
                sha256 = "1614600d95282d19f95d87d2a18d78dfde73806331ac3037f21d967b84cd77fe",
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },
}
