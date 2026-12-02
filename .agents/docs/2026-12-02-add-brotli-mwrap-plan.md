# 收录 mcpplibs.mwrap.brotli 1.2.1（brotli-m）

> 日期：2026-12-02

## 1. 来源与形态

- 来源：(b) 基于 mcpp 开发的模块封装库，[FarnaHerry/brotli-m](https://github.com/FarnaHerry/brotli-m)，tag / release `mwrap-1.2.1`。
- 形态：Form A，底层依赖索引内既有的 `compat.brotli@1.2.1`（纯 C 图内静态构建，跨平台支持 glibc/musl/macOS/Windows/Android/iOS）。
- 许可：封装层 Apache-2.0，上游 Brotli 为 MIT；通过 `runtime.deploy` 随产物部署 `LICENSE`、`NOTICE` 及 `upstream/brotli/{LICENSE,README.md}`。
- 归档校验：`brotli-m-1.2.1.tar.gz` 重复下载两次 sha256 一致，为 `5b974300cc59a3cb3e948c69c1d541abe4f95e1beac84879613a5f0aa35e0ce2`。

## 2. 镜像与自动更新

- 暂无 `mcpp-res` 写权限，使用上游纯字符串 `url`（lint 允许）。
- 已声明 `extensions.autoupdate` 跟随 `mwrap-${version}` release 资产。

## 3. 验证结论

- `tests/mwrap/brotli-compress` 覆盖 `import mcpplibs.mwrap.brotli;` 一次性压缩/解压、流式解码器、版本接口及 `mcpplibs::mwrap::brotli::macros` 常量/宏函数。
- 本地使用 `mcpp 2026.11.23.1` 验证 GCC 16.2.0、LLVM 23.1.3、`mcpp new --template mcpplibs.mwrap.brotli@1.2.1` 安装模板验收及 `x86_64-linux-musl` 纯静态打包均通过。
