# 收录 mcpplibs.mwrap.boringssl 0.20261105.0（boringssl-m）

> 日期：2026-12-02

## 1. 来源与形态

- 来源：(b) 基于 mcpp 开发的模块封装库，[FarnaHerry/boringssl-m](https://github.com/FarnaHerry/boringssl-m)，tag / release `mwrap-0.20261105.0`。
- 形态：Form A，底层依赖 `compat.boringssl@0.20261105.0`（图内原生源码静态构建，支持 glibc/musl/macOS/Windows/Android/iOS）。
- 模块导出面参考 `mcpplibs/openssl-m` 架构：由 `tools/surface.py` 通过 Clang 23 AST 推导全部公共 `<openssl/...>` 头文件声明（3,206 crypto 函数、714 ssl 函数、4,418 宏常量、75 单调用宏、6 内联适配函数）记录于 `src/surface.tsv`，构建期由 `build.mcpp` 幂等渲染为 `mcpplibs.mwrap.boringssl.{crypto,ssl,macros}`，根模块 `mcpplibs.mwrap.boringssl` 统一重导出。
- 许可：封装层 Apache-2.0，上游 BoringSSL 为 Apache-2.0；通过 `runtime.deploy` 部署 `LICENSE`、`NOTICE` 及 `upstream/boringssl/{LICENSE,README.md}`。
- 归档校验：`boringssl-m-0.20261105.0.tar.gz` 重复下载两次 sha256 一致，为 `ff257813736f0b01c1ed9d367d2b12f58870af3ba39a357d2fa87ba8e2c6d062`。

## 2. 镜像与自动更新

- 暂无 `mcpp-res` 写权限，使用上游纯字符串 `url`（lint 允许）。
- 已声明 `extensions.autoupdate` 跟随 `mwrap-${version}` release 资产。

## 3. 验证结论

- `tests/mwrap/boringssl-tls` 纯模块测试（不 `#include <openssl/...>`）覆盖：
  1. 启用 GREASE + `permute_extensions` + ECH GREASE + ALPN + ALPS 的内存 BIO TLS 1.3 回环握手；
  2. RFC 9001 `SSL_QUIC_METHOD` 回调注册、Initial/Handshake/Application 密钥派生与 `SSL_export_keying_material`；
  3. `EVP_aead_xchacha20_poly1305`、`X25519`、`ED25519` 与后量子 `MLKEM768` 往返测试；
  4. `<mwrap/boringssl/macros.hpp>` 与模块 import 混用测试。
- 本地使用 `mcpp 2026.11.23.1` 验证 GCC 16.2.0、LLVM 23.1.3、模板安装验收及 `x86_64-linux-musl` 纯静态打包均通过。
