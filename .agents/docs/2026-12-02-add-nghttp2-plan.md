# 收录 nghttp2 1.71.0

使用上游发行归档构建 C11 静态库。消费端负责 TLS 和网络传输，默认 staticlib 特性向消费端传递 NGHTTP2_STATICLIB。下载地址使用 GitHub Release，以 SHA-256 固定内容，自动更新跟踪上游版本标签。

nghttp2 和 nghttp3 均内置 sfparse。仅在 nghttp2 的编译参数中重命名九个 sfparse 符号，使两个库可以同时链接。许可证文件取自发行包的 COPYING 和带 sfparse 许可声明的头文件。

Linux x86_64 上的独立消费用例以分片帧完成两次 HTTP/2 DoH 交换，检查 HPACK 和二进制 DNS 响应。附加消费工程与官方 nghttp3 1.19.0 同时链接，两个库都正确解析了 HTTP Priority 字段。macOS 和 Windows 由索引 CI 验证。
