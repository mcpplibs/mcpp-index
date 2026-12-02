# 收录 compat.ngtcp2 1.26.0

> 日期：2026-12-02

## 1. 来源与形态

- 来源：(a) 第三方上游库，[ngtcp2/ngtcp2](https://github.com/ngtcp2/ngtcp2)，官方 release tag `v1.26.0`。
- 形态：**A + E. 纯 C 生成 config 的图内原生源码构建**（Form B 内联描述符），编译 `lib/` 全部 46 个核心 C 文件，并通过 `generated_files` 合成 `ngtcp2/version.h` 与跨平台便携 `config.h`。
- 静态库接口宏：通过 `default -> implies = { "staticlib" }` 传播 `NGTCP2_STATICLIB`，避免 Windows `__declspec(dllimport)` 链接问题。
- 许可：`MIT`（已通过 `license_files = { "*/COPYING" }` 声明）。
- 归档校验：`ngtcp2-1.26.0.tar.gz` 双次下载 sha256 一致，为 `85174d674e7f8fd911a827c6e483fd417b21b1f54d7853dac464cee446c8d35f`。

## 2. 镜像、feature 与自动更新

- 暂无 `mcpp-res` 写权限，`xpm` 三平台采用上游纯字符串 `url`（lint 允许）。
- 核心包无外部 TLS 依赖，全平台零门槛构建；`include_dirs` 同时暴露 `*/crypto/includes` 以便后续与 `compat.boringssl` 等 TLS 后端桥接。
- 已声明 `extensions.autoupdate` 跟踪 `v${version}` release 资产。

## 3. 验证结论

- `tests/examples/ngtcp2` 实测版本校验、QUIC Transport Parameters 编解码往返、Version Negotiation 报文构造/解析以及默认配置与错误码 API。
- 本地使用 `mcpp 2026.11.23.1` 验证 GCC 16.2.0、LLVM 23.1.3 与 `mcpp pack --mode static --target x86_64-linux-musl` 均通过；macOS / Windows 由 GitHub Actions 原生 CI 验证。
