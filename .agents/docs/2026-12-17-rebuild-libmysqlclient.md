# libmysqlclient 8.4.6 客户端源码和模块

[GitCode 仓库](https://gitcode.com/wellwei/libmysqlclient) 的 8.4.6 版本由 MySQL 官方 mysql-8.4.6 源码提取。维护者运行仓库里的 tools/extract.py，收集客户端编译单元、所需头文件、字符集表及各平台实现。索引只下载 6.2 MiB 的发布附件，用户用本机 CMake 生成 my_config.h 并编译静态库。升级时需要重新提取、检查模块导出并发布独立附件。

项目在 `[dependencies]` 下写 `wellwei.libmysqlclient = "8.4.6"`，然后用 `import wellwei.libmysqlclient;`。模块保留 C API 的类型、函数和枚举名。版本等常量放在 `wellwei::libmysqlclient::macros` 下。原有的 `<mysql.h>` 和 Connector/C++ 26.7.0 使用同一份头文件及静态库。

客户端包含上游自带的 zlib 和 zstd，依赖 compat.openssl 3.5.9。系统编译器在 Linux 上生成的库要求 libstdc++，在 macOS 上要求 libc++。Windows 使用 MSVC，链接系统 DNS 和身份认证库。

## Connector/C++ 26.7.0

在 `mcpp.toml` 中选择需要的接口。默认只使用 X DevAPI。

```toml
[dependencies.compat]
mysql-connector-cpp = "26.7.0"
```

需要通过经典 MySQL 协议连接数据库时，启用 `jdbc`。

```toml
[dependencies.compat]
mysql-connector-cpp = { version = "26.7.0", features = ["jdbc"] }
```

两种配置都使用同一个模块。用 MSVC 时请把标准库头文件放在 `import` 前。

```cpp
#include <string>
import compat.mysql_connector_cpp;

int main() {
    mysqlx::Value value(std::string("mcpp"));
    return value.get<std::string>() == "mcpp" ? 0 : 1;
}
```

启用 `jdbc` 后可调用 `compat::mysql_connector_cpp::get_mysql_driver_instance()` 获取驱动。模块保留常用的 `mysqlx` 和 `sql` 类型。驱动入口在模块内调用上游的静态函数。输出 `sql::SQLString` 时可用 `.asStdString()`。

安装时 CMake 构建 X DevAPI 静态库，并从同一份上游源码准备 JDBC 头文件和驱动源码。mcpp 只在启用 `jdbc` 时编译这 23 个驱动源文件并引入 `wellwei.libmysqlclient`。升级客户端时要同步调整 JDBC 版本头的 `MYSQL_VERSION` 和 `MYSQL_NUM_VERSION`。

Windows 使用 Ninja 和 Visual Studio C++ 工具链。CMake 直接调用归档工具合并 X DevAPI、CDK、Protobuf 和压缩库。升级 Connector 时需核对这些目标的名称。客户端的临时目录设置和模块导出由索引安装脚本修正。

## 运行记录

macOS arm64 使用 mcpp 2026.12.13.2，分别运行 `mysql-connector-cpp` 和 `mysql-connector-cpp-jdbc` 示例。切回默认配置后依赖记录只有 Connector 和 OpenSSL。Windows x64 使用 Clang、Ninja 和 llvm-lib 交叉构建，通过 Wine 运行 protoc 和两种配置的程序。另用 MSVC 编译模块和 JDBC 示例并运行。两平台均通过模块连接 MySQL 8.4.11，JDBC 和 X DevAPI 执行 `SELECT 6 * 7` 都得到 42。Linux、macOS 和 Windows 原生 mcpp 安装由 CI 的 workspace 与 every-listed-version 覆盖，三个示例（客户端、默认 Connector、JDBC）在三个平台都已通过。

## 使用前须知

- 旧的 `compat.libmysqlclient` 已删除，它的 GitHub 源（wellwei/libmysqlclient）已经 404。依赖它的项目改写为 `wellwei.libmysqlclient`。
- 两个包都由安装钩子调用系统编译器和 CMake 生成静态库，所以 Linux 上要求 libstdc++，使用 libc++ 的 LLVM 工具链会在解析阶段被拒绝；Linux 需要系统自带 `/usr/bin/cc` 和 `/usr/bin/c++`，Windows 需要安装 Visual Studio C++ 工具链。旧的 `compat.libmysqlclient` 由 mcpp 自己编译，没有这些限制。
- `compat.mysql-connector-cpp` 26.7.0 的默认配置现在只有 X DevAPI，不再带 JDBC。此前直接 `#include <mysql/jdbc.h>` 的项目需要启用 `jdbc`，否则会在链接阶段报错。
- 默认特性会给使用者定义 `STATIC_CONCPP`，直接包含 `<mysqlx/xdevapi.h>` 的 Windows 项目因此不会去找 dllimport 桩。
- 发布附件里的模块名仍是 `compat.libmysqlclient`，安装钩子在安装时改成 `wellwei.libmysqlclient`，匹配不到会直接报错。下次重新发布附件时应当直接使用新名字，钩子里的改名可以删除。
- `include/jdbc` 和 `include/jdbc/cppconn` 无条件加入使用者的头文件路径，因为 mcpp 的特性不能携带 `include_dirs`。
