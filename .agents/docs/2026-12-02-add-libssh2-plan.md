# 收录 compat.libssh2 1.11.1

> 日期：2026-12-02

## 1. 来源与形态

- 来源：(a) 第三方上游库，[libssh2/libssh2](https://github.com/libssh2/libssh2)，官方 release tag `libssh2-1.11.1`。
- 形态：**A + E. 纯 C 生成 config 的图内原生源码构建**（Form B 内联描述符），编译 `src/Makefile.inc` 指定的 26 个核心 `.c` 文件，并生成跨平台 `libssh2_config.h`。
- 加密与压缩依赖：默认使用同为图内纯 C 静态构建的 `compat.mbedtls@3.6.8`（`-DLIBSSH2_MBEDTLS`）与 `compat.zlib@1.3.2`（`zlib` 默认 feature，可按 `default-features = false` 关闭），全程无 `install()` 钩子或 `platform-sdk` 依赖，支持 Linux glibc/musl 静态打包、macOS、Windows、Android 与 iOS。
- 许可：`BSD-3-Clause`（已通过 `license_files = { "*/COPYING" }` 声明）。
- 归档校验：`libssh2-1.11.1.tar.gz` 双次下载 sha256 一致，为 `d9ec76cbe34db98eec3539fe2c899d26b0c837cb3eb466a56b0f109cabf658f7`。

## 2. 镜像与自动更新

- 暂无 `mcpp-res` 写权限，`xpm` 三平台采用上游纯字符串 `url`（lint 允许）。
- 已声明 `extensions.autoupdate` 跟踪 `libssh2-${version}` release 资产。

## 3. 验证结论

- `tests/examples/libssh2` 实测版本校验、`libssh2_init`/`libssh2_session_init`、mbedTLS 加密套件（KEX/CRYPT/MAC）与 zlib 压缩算法注册、knownhosts 初始化及 banner 设置。
- 本地使用 `mcpp 2026.11.23.1` 验证 GCC 16.2.0、LLVM 23.1.3 与 `mcpp pack --mode static --target x86_64-linux-musl` 均通过；macOS / Windows 由 GitHub Actions 原生 CI 验证。
