-- Immutable upstream-aligned mwrap source releases (mysql-connector-cpp-m
-- mwrap-<version>); GLOBAL and CN bytes are identical.
--
-- The wrapper is Apache-2.0; each version links compat.mysql-connector-cpp of
-- the same upstream number, exactly (MySQL Connector/C++, GPL-2.0-only with the Universal
-- FOSS Exception, linked statically), and deploys upstream's README and LICENSE
-- beside programs through runtime.deploy. The `jdbc` feature adds the JDBC
-- module and wellwei.libmysqlclient, which on Linux needs glibc.
-- The module surface is generated from the public headers by the repository's
-- tools/surface.py, and its CI checks that src/ matches them.
package = {
    spec = "1",
    namespace = "mcpplibs.mwrap",
    name = "mysql-connector-cpp",
    description = "mysql-connector-cpp-m: MySQL Connector/C++ as C++23 modules: the X DevAPI, its C API and macro constants, and JDBC behind the jdbc feature",
    licenses = { "Apache-2.0" },
    repo = "https://github.com/mcpplibs/mysql-connector-cpp-m",
    type = "package",
    extensions = {
        autoupdate = {
            tag = "mwrap-${version}",
            url = "https://github.com/mcpplibs/mysql-connector-cpp-m/releases/download/${tag}/mysql-connector-cpp-m-${version}.tar.gz",
        },
    },
    xpm = {
        linux = {
            ["26.7.0.1"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/mysql-connector-cpp-m/releases/download/mwrap-26.7.0.1/mysql-connector-cpp-m-26.7.0.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mwrap-mysql-connector-cpp/releases/download/26.7.0.1/mysql-connector-cpp-m-26.7.0.1.tar.gz",
                },
                sha256 = "ec12557785296e93fc866607fb2e91dbd8604a522829de718be97742dceb6be2",
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },
}
