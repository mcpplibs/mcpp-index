# compat.icu 78.3

Boost.Regex 的 ICU 后端需要 ICU4C 的 common、i18n 和 Unicode 数据。版本采用 Boost 封装设计第 4.2 节中的 78.3，从 Unicode 发布的源码归档构建。已核对上游 SHA-256，两次下载结果一致。自动更新使用 ICU 的 `release-${version}` 标签和对应的源码资产。

- [Boost.Asio 与 Boost.Regex 互斥后端验证](https://github.com/mcpplibs/boost-m/pull/19)
- [ICU 78.3 发布](https://github.com/unicode-org/icu/releases/tag/release-78.3)

Linux、macOS 和 Windows 共用源码归档及静态目标。安装钩子读取归档中的小端数据，用分块的 C 字符串字面量生成 16 字节对齐的数据定义。每个完整数组行恰好容纳其数据字节，C 初始化规则会省略行尾终止符，因此 ICU 可以按一个连续数据块读取。生成的 C 文件由消费者的工具链和 common、i18n 一起编译。MSVC 使用 `__declspec(align(16))`，其他编译器使用 C11 的 `_Alignas`。数据文件名和符号名都取自包版本的主版本号。

Windows 的 `advapi32` 通过工具链无关的链接声明提供。默认启用的 `static` 特性向消费者传播 ICU 头文件所需的 `U_STATIC_IMPLEMENTATION`。显式禁用默认特性的消费者需请求 `static`。

## 验证

- 用 CI 固定版本 mcpp 2026.12.13.2 解析三个平台的描述符。Linux x86_64 上使用 GCC 16.2.0 和 LLVM 23.1.3 运行消费者测试，覆盖 Unicode 正则匹配和瑞典语排序。
- 用 Boost.Regex 头文件链接 GCC 构建出的 ICU 对象，验证 UTF-8 匹配和替换。ELF 的动态依赖中没有 `libicu*` 或 `libstdc++.so`。
- 用 Clang 将生成的数据源编译为 Windows x86_64 COFF 和 macOS arm64 Mach-O 对象，确认两者都包含逐字节一致的原始数据和 16 字节对齐的 ICU 数据符号。
- Windows CI 曾额外运行 `mcpp test -p icu --toolchain msvc@system`，原生编译、链接和运行验证均已通过，随后移除了该临时 CI 步骤。
- 更新器识别出 79.1。当前环境的 GitHub DNS 映射触发了更新器的公网地址校验。已另外使用校验过的 79.1 官方资产在临时索引中运行同一测试，并核对锁文件中的版本。
