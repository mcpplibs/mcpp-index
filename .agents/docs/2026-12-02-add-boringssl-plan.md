# 收录 compat.boringssl 0.20261105.0

> 日期：2026-12-02

## 1. 来源与形态

- 来源：(a) 第三方上游库，[google/boringssl](https://github.com/google/boringssl)，官方稳定 release tag `0.20261105.0`。
- 形态：**A. 原生图内源码构建 compat**（Form B 内联描述符），不使用 `install()` 钩子或 `platform-sdk` 宿主预编译。
- 上游 release 归档自带预生成的 `gen/sources.json` 与 `gen/crypto/err_data.cc`，构建期无需 Perl、Go 或 CMake。
- 源码清单直接提取自 `gen/sources.json`：`bcm`（1 个 `.cc`）+ `crypto`（246 个 `.cc`）+ `ssl`（38 个 `.cc`），共 285 个 C++ 翻译单元；默认启用 `-DOPENSSL_NO_ASM` 与 `-DBORINGSSL_IMPLEMENTATION`，保障跨平台可移植构建（Linux glibc/musl、macOS、Windows、Android、iOS）。
- 许可：`Apache-2.0`（通过 `license_files = { "*/LICENSE" }` 声明部署）。
- 归档校验：`0.20261105.0.tar.gz` 重复下载两次 `sha256sum` 一致，为 `2df2b287f3406a3d2f7f51dccb82cffbddf6cf981811e8edcfffe8fbf02c3ac4`。

## 2. 镜像

暂无 `mcpp-res` 写权限，`xpm` 三平台采用上游纯字符串 `url`（lint 允许），后续由维护者补充 CN 镜像。

## 3. feature 与自动更新

- 可选 feature：`decrepit`（门控 `gen/sources.json` 中的 17 个 `decrepit/*.cc` 兼容源码，默认不编译）。
- 自动更新：已声明 `extensions.autoupdate`（`tag = "${version}"`），跟踪上游稳定数字 tag。若未来上游增减源码文件，候选 CI 将捕获并由维护者刷新源码清单。

## 4. 验证结论

消费测试 `tests/examples/boringssl` 覆盖：
1. 启用 GREASE、`SSL_CTX_set_permute_extensions`、`SSL_set_enable_ech_grease`、ALPN（`h2`）与 ALPS 的内存 BIO TLS 1.3 回环握手及应用数据收发；
2. RFC 9001 `SSL_QUIC_METHOD` 回调注册、Initial/Handshake/Application 密钥派生与 `SSL_export_keying_material` 一致性校验；
3. `EVP_aead_xchacha20_poly1305`、`X25519`、`ED25519` 与后量子 `MLKEM768` 往返测试。

本地使用 CI 固定版本 `mcpp 2026.11.23.1`（独立 `MCPP_HOME`，`MCPP_INDEX_MIRROR=GLOBAL`）验证：
- 全部 descriptor lint 与 `mcpp xpkg parse pkgs/c/compat.boringssl.lua` 通过；
- `bash tests/run_members.sh boringssl`（GCC 16.2.0 与 LLVM 23.1.3）通过；
- `mcpp pack --mode static --target x86_64-linux-musl` 纯静态可执行文件打包与运行验证通过；
- macOS / Windows 交由 GitHub Actions 原生 CI 验证。
