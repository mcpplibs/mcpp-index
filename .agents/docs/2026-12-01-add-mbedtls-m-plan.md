# 收录 mcpplibs.mwrap.mbedtls 3.6.8(mbedtls-m)

> PR: https://github.com/mcpplibs/mcpp-index/pull/935
> 日期:2026-12-01
> 背景:gitxxx(Sunrisepeak/gitxxx)需要 sha256/HMAC,索引里没有模块化的哈希 API(wuffs-m 只包了 crc32/adler32,tinyhttps 未导出 sha256),而 `compat.mbedtls` 已在索引中。按 mwrap 规范为 Mbed TLS 的哈希接口做模块包装,再登记进索引。

## 1. 来源与形态判定

- 来源:**(b) 基于 mcpp 开发的库**。[mcpplibs/mbedtls-m](https://github.com/mcpplibs/mbedtls-m) 自带 `mcpp.toml`,依赖 `compat.mbedtls = "3.6.8"`。
- 版本:首发 `3.6.8`(等于上游 Mbed TLS 版本;tag `mwrap-3.6.8`)。
- License:包装层 Apache-2.0;Mbed TLS 为 Apache-2.0 OR GPL-2.0-or-later,静态链接,包通过 `runtime.deploy` 部署其 README 与 LICENSE。
- 形态:**Form A** 模块库,描述符只声明元数据与下载地址。

## 2. 包内容

`src/<module>.cppm` 由 `tools/generate.py` 从 `compat.mbedtls` 的头文件生成(`--check` 在 CI 审计):模块 `sha256`、`sha512`、`sha1`、`md5`、`sha3`、`md`(通用摘要与 HMAC),根模块重导出全部。上游名字原样保留(`mbedtls_sha256`、`mbedtls_md_hmac`、`mbedtls_md_type_t` …),位于全局命名空间。

三条导出规则(clang 23 实测)写在生成文件里:非作用域枚举的枚举量经 `using enum` 导出;不透明句柄(`typedef struct mbedtls_md_info_t mbedtls_md_info_t;`)只能由命名空间作用域的 `using` 导出,`export { … }` 块内无效;`mbedtls_internal_*_process` 不导出。

## 3. 镜像

无 `mcpp-res` 写权限,描述符使用纯字符串 `url = "<GLOBAL release>"`(lint 允许),CN 镜像由维护者后续补充。

## 4. 自动更新

`extensions.autoupdate = { tag = "mwrap-${version}", url = ".../releases/download/${tag}/mbedtls-m-${version}.tar.gz" }`:GitHub release、独立 tag 序列 `mwrap-*`,符合自动更新条件。

## 5. 消费者与验证

- `tests/mwrap/mbedtls-hashes`:`tests/digests.cpp` 以 `return n` 形式断言——SHA-224/256、SHA-384/512、SHA-1、MD5、SHA3-256 对 `abc` 的公开摘要值,流式与一次调用一致,RFC 4231 的 HMAC-SHA-256。
- 已加入仓根 `[workspace].members`。
- 本地:`bash tests/run_members.sh mbedtls-hashes`(结果见 PR)。
- 上游仓库 CI(linux gcc/llvm、linux-musl、macos、windows)与默认模板的实装运行均已通过:https://github.com/mcpplibs/mbedtls-m/actions。

## 6. 注意事项

- `*_self_test` 函数由头文件声明并导出,但 `compat.mbedtls` 未以 `MBEDTLS_SELF_TEST_C` 构建,链接它们会失败;`tests/linked.cpp` 说明了这一点,文档要求在 `#if defined(MBEDTLS_SELF_TEST_C)` 下调用。
- 版本尾号:首个 mwrap 身份直接用上游版本 `3.6.8`,后续包装修订才加 `.1`。

## 3.6.8.1(2026-12-01,wrapper 修订)

- 起因:首个消费者(xgit)按 README 写 `import mcpplibs.mwrap.mbedtls.sha256;`,得到 "module not found":各算法组在 mwrap-3.6.8 里是根模块的**分区**(`mcpplibs.mwrap.mbedtls:sha256`),只能经根模块导入,与 README 和 mwrap 规范(根模块 + 子模块 `mcpplibs.mwrap.<lib>.<group>`,docs/zh/mwrap.md)都不一致。
- 修复:mcpplibs/mbedtls-m#1——`tools/generate.py` 生成 `export module mcpplibs.mwrap.mbedtls.<group>;`,根模块 `export import` 六个子模块(根的导入方不变);`tests/submodule_test.cpp` 只导入 `.sha256`。CI 6/6 通过,squash 合入,tag/release `mwrap-3.6.8.1`。
- 来源:release 资产 `mbedtls-m-3.6.8.1.tar.gz`(GitHub `archive/refs/tags/mwrap-3.6.8.1.tar.gz` 原样上传;下载两次 sha256 一致,资产回读一致):`bcd9eb19871be089bf1add6672941425eab92a0310ec236a63115ca0b3a15e94`。
- 索引:三平台加 `["3.6.8.1"]`(GLOBAL 字符串 url,CN 镜像仍为维护者步骤);`tests/mwrap/mbedtls-hashes` 升到 3.6.8.1,新增 `tests/submodule.cpp` 只导入 `.sha256`,钉住子模块契约。`mcpp xpkg parse` 通过。
