# 收录 compat.blake3 1.8.9

> 日期：2026-12-02

## 1. 来源与形态

- 来源：(a) 第三方上游库，[BLAKE3-team/BLAKE3](https://github.com/BLAKE3-team/BLAKE3)，官方 release tag `1.8.9`。
- 形态：**A. 纯 C 源码 compat**（Form B 内联描述符）。
- 编译 `c/` 下 3 个便携 C 源文件（`blake3.c`、`blake3_dispatch.c`、`blake3_portable.c`），通过 `-DBLAKE3_NO_SSE2 -DBLAKE3_NO_SSE41 -DBLAKE3_NO_AVX2 -DBLAKE3_NO_AVX512 -DBLAKE3_USE_NEON=0` 实现全平台零汇编器依赖图内静态构建（Linux glibc/musl、macOS、Windows、Android、iOS）。
- 许可：`Apache-2.0` / `CC0-1.0`（含 `LICENSE_A2`、`LICENSE_A2LLVM`、`LICENSE_CC0`，已通过 `license_files` 声明）。
- 归档校验：`1.8.9.tar.gz` 重复下载两次 `sha256sum` 一致，为 `e5c4e4cc0cf38530aa34ed9db3579e0bcfb8a130029f724196a7e8ec9be69748`。

## 2. 镜像

暂无 `mcpp-res` 写权限，`xpm` 三平台采用上游纯字符串 `url`（lint 允许），后续由维护者补充 CN 镜像。

## 3. feature 与自动更新

- C 实现核心无需额外 feature 门控（可选 TBB 绑定不引入外部重量级依赖）。
- 自动更新：已声明 `extensions.autoupdate`（`tag = "${version}"`），跟踪上游稳定数字 tag。

## 4. 验证结论

消费测试 `tests/examples/blake3` 对照官方 `test_vectors.json` 验证版本字符串、空输入/2 字节哈希、`blake3_hasher_reset`、keyed hash、`derive_key` 与 XOF `finalize_seek`。

本地使用 CI 固定版本 `mcpp 2026.11.23.1`（独立 `MCPP_HOME`，`MCPP_INDEX_MIRROR=GLOBAL`）验证：
- 全部 descriptor lint 与 `mcpp xpkg parse pkgs/c/compat.blake3.lua` 通过；
- `bash tests/run_members.sh blake3`（GCC 16.2.0 与 LLVM 23.1.3）通过；
- macOS / Windows 交由 GitHub Actions 原生 CI 验证。
