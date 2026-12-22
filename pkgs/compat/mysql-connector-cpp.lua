-- compat.mysql-connector-cpp -- MySQL Connector/C++ X DevAPI and JDBC (the
-- `jdbc` feature), compiled from source by mcpp.
--
-- The archive is the release asset of github.com/mcpplibs/mysql-connector-cpp:
-- upstream's sources, what its CMake and protoc generate on each platform, and an
-- mcpp.toml that lists the sources. There is no install-time build and no
-- cmake / make / ninja; zlib, lz4, zstd and OpenSSL come from the index, and the
-- `jdbc` feature adds wellwei.libmysqlclient.
--
-- 26.7.0's archive was replaced once on 2026-12-22 (url, sha256, revision), an
-- exception to "a published version keeps its bytes" decided by the maintainer to
-- remove the install() hook. From here on a corrected archive is a new version.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "mysql-connector-cpp",
    description = "MySQL Connector/C++ X DevAPI and optional JDBC (C++23 module)",
    licenses    = {"GPL-2.0-only", "Universal-FOSS-exception-1.0"},
    repo        = "https://github.com/mysql/mysql-connector-cpp",
    type        = "package",

    xpm = {
        linux = {
            ["26.7.0"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/mysql-connector-cpp/releases/download/v26.7.0-mcpp1/mysql-connector-cpp-26.7.0-mcpp1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/mysql-connector-cpp/releases/download/26.7.0/mysql-connector-cpp-26.7.0-mcpp1.tar.gz",
                },
                sha256 = "2f1fe982a32bfd07fc55df2ad877fede0b35d2c978e3caf138173944229a1537",
                -- 11: install()-time CMake build -> source package (mcpplibs/mysql-connector-cpp).
                revision = 11,
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}
