# 收录 mcpplibs.mwrap.blake3 1.8.9（blake3-m）

> 日期：2026-12-02

## 1. 来源与形态

- 来源：(b) 基于 mcpp 开发的模块封装库，[FarnaHerry/blake3-m](https://github.com/FarnaHerry/blake3-m)，tag / release `mwrap-1.8.9`。
- 形态：Form A，底层依赖 `compat.blake3@1.8.9`（纯 C 便携图内静态构建）。
- 许可：封装层 Apache-2.0，上游 BLAKE3 为 CC0-1.0 / Apache-2.0 / Apache-2.0 WITH LLVM-exception；通过 `runtime.deploy` 部署全部许可文件与 NOTICE。
- 归档校验：`blake3-m-1.8.9.tar.gz` 重复下载两次 sha256 一致，为 `559e07ab5c87e2d3ad2f07822be3c1d896fdfab02fd5d54beb742c6c9ef862ba`。

## 2. 镜像与自动更新

- 暂无 `mcpp-res` 写权限，使用上游纯字符串 `url`（lint 允许）。
- 已声明 `extensions.autoupdate` 跟随 `mwrap-${version}` release 资产。

## 3. 验证结论

- `tests/mwrap/blake3-digest` 对照 BLAKE3 官方测试向量验证标准哈希、keyed hash、`derive_key` 与 XOF `finalize_seek`。
- 本地使用 `mcpp 2026.11.23.1`（候选内置索引含 `compat.blake3`）验证 GCC 16.2.0、LLVM 23.1.3、模板安装验收及 `x86_64-linux-musl` 纯静态打包均通过。
