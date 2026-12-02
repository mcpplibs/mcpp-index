# 收录 compat.nghttp3 1.19.0

> 日期：2026-12-02

## 1. 来源与形态

- 来源：(a) 第三方上游库，[ngtcp2/nghttp3](https://github.com/ngtcp2/nghttp3)，官方 release tag `v1.19.0`（release 资产自带 `sfparse` 子模块）。
- 形态：**A + E. 纯 C 生成 config 的图内原生源码构建**（Form B 内联描述符），通过 `generated_files` 合成 `nghttp3/version.h` 与跨平台便携 `config.h`。
- 静态库接口宏：通过 `default -> implies = { "staticlib" }` 将 `NGHTTP3_STATICLIB` 同时传播至库自身及消费方（消除 Windows `__declspec(dllimport)` 问题）。
- 许可：`MIT`（已通过 `license_files = { "*/COPYING" }` 声明）。
- 归档校验：`nghttp3-1.19.0.tar.gz` 双次下载 sha256 一致，为 `0dc9a55d38ca04c282524bfecdc5e31d393a4bb430200263dd06a87801a150af`。

## 2. 镜像与自动更新

- 暂无 `mcpp-res` 写权限，`xpm` 三平台采用上游纯字符串 `url`（lint 允许）。
- 已声明 `extensions.autoupdate` 跟踪 `v${version}` release 资产。

## 3. 验证结论

- `tests/examples/nghttp3` 实测版本校验、client/server HTTP/3 控制流与 QPACK 流绑定、以及完整请求头编码/传输/解码往返断言。
- 本地使用 `mcpp 2026.11.23.1` 验证 GCC 16.2.0、LLVM 23.1.3 与 `mcpp pack --mode static --target x86_64-linux-musl` 均通过；macOS / Windows 由 GitHub Actions 原生 CI 验证。
