# AI 修改记录

## 2026-12-27 20:05

- 修改目的：按用户要求仅打包 RKNN 运行时动态库与头文件，推送到用户 GitHub 仓库，并据此将 `compat.rknn` 2.3.2 加入 mcpp-index。
- 涉及文件 / 资源：
  - GitHub 新仓库 `tz12323/rknpu2`（分支 `main`，标签 `v2.3.2`）：`include/{rknn_api.h,rknn_custom_op.h,rknn_matmul_api.h,Float16.h}`、`Linux/aarch64/librknnrt.so`、`LICENSE`。
  - `pkgs/compat/rknn.lua`（新增）：`compat.rknn` 2.3.2 描述符。
  - `tests/members/rknn/mcpp.toml`、`tests/members/rknn/tests/rknn_test.cpp`（新增）：消费测试成员，仅 Linux aarch64 声明依赖，其余平台空 `main`。
  - `mcpp.toml`：注册 `tests/members/rknn`。
  - `.agents/docs/2026-12-27-add-compat-rknn-plan.md`（新增）：设计说明与验证记录。
  - `CHANGELOG.md`：`[Unreleased] / Added` 新增条目。
  - `AI_CHANGELOG.md`（新增）：本记录文件。
- 具体修改内容：
  - 从本地 `rknpu2/`（与 airockchip/rknn-toolkit2 v2.3.2 的 `rknpu2/runtime/Linux/librknn_api` 逐字节一致，另含示例 `Float16.h`）打包头文件与 `librknnrt.so`，并附带上游 v2.3.2 `LICENSE`，推送到 `https://github.com/tz12323/rknpu2` 标签 `v2.3.2`。
  - xpm 版本 `2.3.2` 使用 GitHub 标签归档 `https://github.com/tz12323/rknpu2/archive/refs/tags/v2.3.2.tar.gz`，两次下载 sha256 一致：`8417755ae74bccf84b51752bb07ca4a7515f4e397da2a77037f9746bae88b038`。
  - `compat.rknn` 仅 Linux（`platform_versions_diverge = true`），锚点 TU 拒绝非 aarch64/非 glibc；`install()` 从 `xim:gcc-runtime@15.1.0` 与 `xim:glibc@2.44.3` 链接 libstdc++/libgcc_s 及 glibc 兼容桩到库目录，并 `elfpatch.skip()` + `patchelf --force-rpath` 设 `DT_RPATH=$ORIGIN`。
  - 许可声明 `LicenseRef-Rockchip-RKNN-License`，`license_files = { "*/LICENSE" }` 部署上游 LICENSE；无自动更新、无 CN 镜像。
- 修改原因：用户要求仅打包动态链接库和头文件并利用其仓库推送，以便加入 mcpp-index。
- 编译及测试结果：
  - `mcpp 2026.12.27.1 xpkg parse pkgs/compat/rknn.lua` -> `parse OK`；描述符各 lint 脚本通过。
  - `bash tools/ci/run_members.sh rknn`（x86_64 Linux，空 `main` 路径）：`test result ok. 1 passed; 0 failed`。
  - 临时项目 `mcpp fetch`：`compat.rknn@2.3.2` 下载并执行 `install()`，符号链接与 `DT_RPATH=$ORIGIN` 已核对。
  - `aarch64-linux-gnu-g++` 交叉编译 `tests/members/rknn/tests/rknn_test.cpp` 并链接 `librknnrt.so` 成功（未运行）。
- 潜在风险及注意事项：
  - 未在 Linux aarch64 或 Rockchip NPU 板卡上运行真实 `rknn_init`/推理；CI 当前无 Linux aarch64 workspace 腿，aarch64 路径未被 CI 执行。
  - 上游 v2.3.2 头文件含 Rockchip 保密声明、仓库 LICENSE 为 Copyright Statement，非 SPDX；后续可考虑升级到 v2.5.0 并重新确认许可。
  - 尚未把 `add-compat-rknn` 分支推送到 mcpp-index fork，也未创建 PR。

## 2026-12-27 20:18

- 修改目的：修复 PR #1213 的 `scan` 作业失败（`missing autoupdate: compat:rknn`）。
- 涉及文件：`pkgs/compat/rknn.lua`、`.agents/docs/2026-12-27-add-compat-rknn-plan.md`、`CHANGELOG.md`、`AI_CHANGELOG.md`。
- 具体修改内容：
  - 将 xpm 版本 `2.3.2` 的 url 从标签归档 `.../archive/refs/tags/v2.3.2.tar.gz`（sha256 `8417755a…`）改为不可变提交归档 `https://github.com/tz12323/rknpu2/archive/4bf13255ebb2db4d0342f07a53f383ae506622ac.tar.gz`（两次下载 sha256 均为 `c7af64af8d2894528d9564194ee0f78bb5843a15e0a9e57d148ee9e78534a02d`）。完整 40 位提交归档 URL 会被 `tools/ci/autoupdate/ci.py` 识别为手动快照，无需 `extensions.autoupdate`。
  - 归档顶层目录随 URL 形式变化（`rknpu2-<version>` 或 `rknpu2-<commit>`）：`install()` 改为 `import("xim.libxpkg.fs")` 并用 `fs.list(".")` 查找 `rknpu2-*` 目录，移动到固定目录 `rknn/`；描述符路径相应改为 `rknn/include`、`rknn/LICENSE`、`rknn/Linux/aarch64`。
  - 同步更新设计说明与 CHANGELOG。
- 修改原因：PR #1213 CI 的 `scan` 失败，日志为 `missing autoupdate: compat:rknn`；其余检查（lint、every-listed-version、linux/llvm/windows workspace 等）均通过。
- 编译及测试结果：
  - `mcpp 2026.12.27.1 xpkg parse pkgs/compat/rknn.lua` -> `parse OK`；mirror/xpm_form/platform_parity lint 通过。
  - 临时项目 `mcpp fetch` 重新下载提交归档并执行 `install()` 成功：安装目录为 `rknn/{LICENSE,include,Linux/aarch64}`，符号链接与 `DT_RPATH=$ORIGIN` 已核对。
  - 本地 x86_64 `run_members.sh rknn` 为门控空 `main` 路径，待复跑确认。
- 潜在风险及注意事项：
  - 仍未在 Linux aarch64/NPU 板上实际运行；CI 的 aarch64 路径不执行。
  - 首次校验时发现 `fs` 不是兼容层全局变量，需 `import("xim.libxpkg.fs")`（已修复）。

## 2026-12-27 20:25

- 修改目的：按用户提供的 `/home/tz/下载/rknnrt`（RKNN runtime 2.5.0）将 `compat.rknn` 从 2.3.2 升级到 2.5.0，并更新运行时仓库。
- 涉及文件 / 资源：
  - GitHub 仓库 `tz12323/rknpu2`：更新 `include/{rknn_api.h,rknn_custom_op.h,rknn_matmul_api.h}`、`Linux/aarch64/{librknnrt.so,librknnmrt.so}`、`LICENSE`（上游 v2.5.0）；提交 `9db9227b4b15865afa0090dd26f7dcd9bdd38bb1`，标签 `v2.5.0`；`include/Float16.h` 保持为 v2.5.0 examples 中同字节文件。
  - `pkgs/compat/rknn.lua`、`tests/members/rknn/mcpp.toml`、`tests/members/rknn/tests/rknn_test.cpp`、`.agents/docs/2026-12-27-add-compat-rknn-plan.md`、`CHANGELOG.md`、`AI_CHANGELOG.md`。
- 具体修改内容：
  - 核对 `/home/tz/下载/rknnrt` 的 3 个头文件与 aarch64 库与上游 `rknn-toolkit2 v2.5.0` 的 `rknpu2/runtime/Linux/librknn_api/` 逐字节一致；`librknnrt.so` 版本串 `2.5.0 (74ea630ce8@2026-09-30T09:41:17)`。
  - 推送运行时仓库 2.5.0 更新（新提交 + 新标签 v2.5.0，保留旧 v2.3.2 标签）；提交归档 sha256 两次下载一致：`7d9a250abca4368ebf3f87c7d797ac087c3592caa5da5d87b9e77d1ecbd17bb0`。
  - `compat.rknn` 版本键、描述、锚点断言、测试成员版本改为 2.5.0；xpm url 指向新提交归档；`install()` 额外为 `librknnmrt.so` 设置 `DT_RPATH=$ORIGIN`（未打包 armhf/armhf-uclibc 库）。
  - 设计说明与 CHANGELOG 同步更新到 2.5.0（许可改为上游 v2.5.0 RKNN SDK License，头文件为普通版权声明）。
- 修改原因：用户已下载 RKNNRT 2.5.0 要求据此更新。
- 编译及测试结果：
  - `mcpp 2026.12.27.1 xpkg parse pkgs/compat/rknn.lua` -> `parse OK`（versions: linux 2.5.0）；全部 lint 通过；固定版本 updater `ci.py audit --base main` 通过（`compat:rknn` 归为不可变提交快照）。
  - 临时项目 `mcpp fetch` 下载 `compat.rknn@2.5.0`（2.4 MB）并执行 `install()` 成功：`rknn/{LICENSE,include,Linux/aarch64}`，`librknnrt.so` 与 `librknnmrt.so` 的 `DT_RPATH` 均为 `$ORIGIN`。
  - `bash tools/ci/run_members.sh rknn`（x86_64 门控空 `main`）-> `test result ok. 1 passed; 0 failed`。
  - `aarch64-linux-gnu-g++` 交叉编译并链接 `rknn_test.cpp`（使用 2.5.0 头文件/库）成功（未运行）。
- 潜在风险及注意事项：
  - 仍未在 Linux aarch64 / Rockchip NPU 板卡上实际运行。
  - 上游 v2.5.0 LICENSE 为完整 RKNN SDK License，再分发条款需维护者确认。

## 2026-12-27 20:35

- 修改目的：按用户要求保留 RKNN 2.5.0 与 2.3.2 两个版本，均可供用户选择使用。
- 涉及文件：`pkgs/compat/rknn.lua`、`.agents/docs/2026-12-27-add-compat-rknn-plan.md`、`CHANGELOG.md`、`AI_CHANGELOG.md`。
- 具体修改内容：
  - `xpm.linux` 同时列出 `["2.5.0"]` 与 `["2.3.2"]`，分别指向 `tz12323/rknpu2` 的提交归档 `9db9227b…`（sha256 `7d9a250a…`）与 `4bf13255…`（sha256 `c7af64af…`）。
  - 描述改为 “2.5.0 / 2.3.2”，锚点 static_assert 提示改为通用文案；`install()` 已版本无关（固定 `rknn/` 目录，`librknnmrt.so` 存在时才设置 RPATH）。
  - 设计说明与 CHANGELOG 补充双版本表与说明。
- 修改原因：用户指示两个版本均应当保留。
- 编译及测试结果：
  - `mcpp 2026.12.27.1 xpkg parse pkgs/compat/rknn.lua` -> `parse OK`（versions: linux 2.5.0, 2.3.2）；lint 通过；固定版本 updater `ci.py audit --base main` 通过。
  - 临时项目 `mcpp fetch` 分别安装 `compat.rknn@2.5.0` 与 `compat.rknn@2.3.2` 成功：`rknn/` 下包含对应版本头文件、LICENSE、aarch64 库及符号链接，`librknnrt.so` 的 `DT_RPATH=$ORIGIN`（2.5.0 的 `librknnmrt.so` 同为 `$ORIGIN`）。
  - 消费测试成员默认使用 2.5.0；x86_64 门控空 `main` 路径通过，aarch64 测试源已分别用 2.5.0 与 2.3.2 头文件/库交叉编译链接成功（未运行）。
- 潜在风险及注意事项：
  - 2.3.2 仍带旧头文件保密声明、Copyright Statement；2.5.0 为 RKNN SDK License，再分发条款均需维护者确认。

## 2026-12-27 20:40

- 修改目的：记录双版本提交的本地与 CI 验证结果；重新触发因 GitHub 下载 503 导致失败的 `lint` 作业。
- 涉及文件：`AI_CHANGELOG.md`。
- 具体修改内容：补充本节记录；代码与描述符无改动。
- 修改原因：提交 `b31b3b0` 的 CI 中 `scan`、`every-listed-version`、`mirror-cn-reachable`、`select` 及 Linux/LLVM/Windows workspace、graphics 检查均通过；`lint` 在 `setup-mcpp` 安装 pinned mcpp 时遇到 GitHub Releases 503（重试 2 次后失败），并与 OpenCV 已安装模板检查同时因同一网络故障退出 1，与本包改动无关。
- 编译及测试结果：
  - `b31b3b0`：`every-listed-version` 成功（已安装 2.5.0 与 2.3.2 两个版本）；本地 parse/lint/audit、双版本 `mcpp fetch` 与成员测试均通过。
- 潜在风险及注意事项：
  - 若新一次运行的 `lint` 仍出现 OpenCV 已安装模板检查失败，需要维护者重跑或确认是否上游基础设施问题。
