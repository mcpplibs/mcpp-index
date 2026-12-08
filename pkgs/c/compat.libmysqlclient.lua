-- Form A: 发布归档自带根级 mcpp.toml，消费者直接用 mcpp 构建客户端静态库。
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "libmysqlclient",
    description = "MySQL C API client library (static, client-only source)",
    licenses    = {"GPL-2.0-only", "Universal-FOSS-exception-1.0"},
    repo        = "https://github.com/wellwei/libmysqlclient",
    type        = "package",

    -- DEPRECATED (mcpp-index#781). The upstream account wellwei no longer exists:
    -- the repository and its 8.4.6 archive answer HTTP 404, so the version below
    -- cannot be downloaded from its URL, and no successor is known. The version
    -- stays listed so a lock file naming it keeps resolving; `extensions.autoupdate`
    -- is removed so the updater no longer scans the missing repository
    -- (tests/autoupdate/ci.py audit accepts a deprecated descriptor without one).
    -- compat.mysql-connector-cpp builds on it and cannot be installed either.
    status = "deprecated",

    xpm = {
        linux = {
            ["8.4.6"] = {
                url = "https://github.com/wellwei/libmysqlclient/archive/refs/tags/8.4.6.tar.gz",
                sha256 = "0c2d4b1b25d828bc40f760c50f7d49a3b6377073ac352ed5a52c2de45c7a2cad",
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    -- 无 `mcpp` 字段：默认查找会命中归档根目录的 mcpp.toml。
}
