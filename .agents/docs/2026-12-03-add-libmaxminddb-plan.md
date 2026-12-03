# 收录 libmaxminddb 1.14.1

从 MaxMind 正式发行归档编译公开 C 接口所需的两个源文件。沿用上游对 128 位整数和 Windows Winsock 的处理。安装钩子只解包和生成版本头，C 源码由消费工程的工具链编译成静态库。打包保留 Apache 2.0 许可、NOTICE 和兼容代码的 BSD 声明。

发行包从 GitHub 下载，以 SHA-256 校验。自动更新跟踪相同的标签和发行资产格式。消费测试使用发行归档随附的 MaxMind 公开测试数据库，按其 MIT 许可保留许可文本。

Linux、macOS 和 Windows 的用例覆盖 IPv4 和 IPv6 查询、国家码、ASN 数值、库类型和语言列表。
