# 收录 bolt-cpp

使用 Xsoda/bolt-cpp 的固定提交 39b22494fdfda0b4c4c4cbeb0ae11fbfe39ef28d。发行版 v0.1.4 缺少 macOS 文件后端。2026.11.27 是此快照的索引版本，下载地址指向 GitHub，以 SHA-256 校验内容。升级时需重新选择并验证上游提交。

配方直接构建 C++ 源码，依赖 compat.fmt 12.2.1。附带的许可证涵盖主项目、源自 Go Bolt 的代码和 FNV 实现。

Linux 严格消费测试使用临时数据库验证二进制键、嵌套桶、事务回滚与重开。额外互操作验证让 Go Mihomo 和 C++ 依次读写同一数据库。Windows 上 bolt-cpp 和 Go bbolt 使用不同的锁对象，同时写入需要额外协调。
