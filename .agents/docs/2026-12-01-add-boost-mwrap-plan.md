# 收录 mcpplibs.mwrap.boost 1.92.0（boost-m）

> 日期：2026-12-01

## 1. 来源与形态

- 来源：(b) 基于 mcpp 开发的库，[mcpplibs/boost-m](https://github.com/mcpplibs/boost-m)，tag / release `mwrap-1.92.0`。
- 形态：Form A，描述符只声明元数据与下载地址。Boost 1.92.0 源码 vendor 在归档内，不依赖 `compat.boost-*`。
- 版本：首发等于上游版本，不带封装修订尾号。旧身份 `ZheFeng7110.boost` 的描述符、归档和成员不改动。
- 许可：封装 Apache-2.0，Boost 为 BSL-1.0；包经 `runtime.deploy` 部署封装、Boost 与旧封装三处的通知，目录互不覆盖。
- 归档 `boost-m-1.92.0.tar.gz`，sha256 `02c09eff17ef18ad911194a305d19421c2795335c9333ed936233324a9a0f2d0`：
  从 release 下载两次一致，并与 tag 提交的本地 `git archive` 逐字节一致。

## 2. 镜像

暂无 CN 镜像，`url` 用纯字符串（lint 允许）；镜像由维护者后续补充。

## 3. feature 与自动更新

- feature 在 boost-m 的清单中（每库一个，默认闭包 51 库，`all-modules` 为全集）。成员以 `default-features = false`
  只选 `optional`、`json`、`filesystem`、`version`，不构建整个封装。
- `extensions.autoupdate` 跟随 `mwrap-${version}` tag 的 release 资产。

## 4. 消费者与验收

- `tests/mwrap/boost-libs`：`behavior.cpp` 覆盖纯头库、编译库、类型化 catch 与版本常量；`side_header.cpp` 覆盖
  `<mwrap/boost/macros.hpp>` 与根模块 import 的混用，原始宏与映射常量分别验证。
- `check_installed_template.py` 增加 Boost 的 `--deploy` 契约：boost-m 的封装许可在 `licenses/boost/wrapper/`，
  与 `STATIC_NOTICES` 的布局不同，所以单列分支。`validate.yml` 加对应步骤。

本地结果（Linux x86_64，mcpp 2026.11.23.1，独立 MCPP_HOME，GLOBAL）：

| 命令 | 工具链 | 结果 |
|---|---|---|
| `run_members.sh boost-libs` | gcc@16.2.0（默认） | 2 passed |
| `run_members.sh boost-libs --cache local` | llvm@23.1.3 | 2 passed |
| `check_installed_template.py --package mcpplibs.mwrap.boost --deploy` | llvm@23.1.3 | 通过，6 份通知逐字节一致 |

描述符的各项 lint 与 `mcpp xpkg parse` 通过；Windows 与 macOS 由 CI 验证。

## 5. 注意事项

- 归档内 `examples/git-dep` 仍写迁移前的 `boost::BOOST_VERSION`，不能编译；示例不属于包的构建，模块、模板与测试不受影响。
- 未更新 `tests/member-timings.tsv`：本地 gcc 的首次耗时含工具链下载，不能代表 CI。
