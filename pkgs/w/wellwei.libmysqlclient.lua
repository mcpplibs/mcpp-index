-- MySQL 8.4.6 客户端库（C API + C++23 模块），由 mcpp 从源码编译。
--
-- 归档是 github.com/mcpplibs/libmysqlclient 的发布包：MySQL 客户端源码、上游 CMake
-- 在各平台生成的 my_config.h 与安装头文件，以及列出源文件的 mcpp.toml。没有安装期
-- 构建，不需要 cmake / make / ninja；zlib、zstd、OpenSSL 用索引里的包。
--
-- 8.4.6 的归档在 2026-12-22 换过一次（url、sha256、revision），是"已发布版本字节不变"
-- 的一次性例外：为了去掉 install() 钩子，由维护者决定。此后修正归档要发新版本条目。
package = {
    spec        = "1",
    namespace   = "wellwei",
    name        = "libmysqlclient",
    description = "MySQL C API client library and C++23 module (static)",
    licenses    = {"GPL-2.0-only", "Universal-FOSS-exception-1.0"},
    repo        = "https://gitcode.com/wellwei/libmysqlclient",
    type        = "package",

    xpm = {
        linux = {
            ["8.4.6"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/libmysqlclient/releases/download/v8.4.6-mcpp1/libmysqlclient-8.4.6-mcpp1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/libmysqlclient/releases/download/8.4.6/libmysqlclient-8.4.6-mcpp1.tar.gz",
                },
                sha256 = "a42e0f02133b62969143eb476c60193d71f0bbc0c603a0ae7b90cf489f8da9e9",
                -- 8: install()-time CMake build -> source package (mcpplibs/libmysqlclient).
                revision = 8,
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}
