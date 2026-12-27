# AI 修改记录

## 2026-12-27 18:10

- 修改目的：按 mcpp-index 的包添加原则，将 OpenVINO（openvinotoolkit/openvino 2026.5.1）加入包索引。
- 涉及文件：
  - `pkgs/compat/openvino.lua`（新增）：`compat.openvino` 2026.5.1 描述符，封装 Intel 官方预构建运行时 SDK（Linux x86_64、macOS arm64、Windows x86_64）。
  - `tests/members/openvino/mcpp.toml`、`tests/members/openvino/tests/openvino_test.cpp`（新增）：消费测试成员，校验版本、CPU 设备并执行一次 CPU 推理。
  - `mcpp.toml`：在 `[workspace].members` 注册 `tests/members/openvino`。
  - `.agents/docs/2026-12-27-add-openvino-plan.md`（新增）：设计说明（形态选择、平台产物与 sha256、运行时布局、验证、注意事项）。
  - `CHANGELOG.md`：在 `[Unreleased] / Added` 下新增条目。
  - `AI_CHANGELOG.md`（新增）：本记录文件。
- 具体修改内容：
  - OpenVINO 上游为 CMake + FetchContent 大型工程，无法用描述符的源文件 glob 构建，沿用 `compat.onnxruntime` / `compat.paddle-inference` 的“官方预构建 SDK”compat 形态；`repo` 指向 https://github.com/openvinotoolkit/openvino，归档版本 2026.5.1.23908.ab249a03430 对应标签 2026.5.1（提交 ab249a03430）。
  - 三平台归档 URL 使用官方 storage.openvinotoolkit.org 上游地址（无 gitcode 写权限，按 `docs/cn-mirror.md` 使用纯字符串 url，暂不建 CN 镜像表）；sha256 与上游发布的 `.sha256` 一致。
  - 许可证声明 `Apache-2.0` 与 `LicenseRef-Intel-OpenVINO-Distribution-License`，并通过 `license_files = { "*/docs/licensing/*" }` 部署 EULA、LICENSE、third-party notices 等文件。
  - Linux：声明 `requires = { "mcpp:c++-abi=libstdc++" }`；`install()` 调用 `elfpatch.skip()` 避免宿主自动 ELF 改写覆盖 RUNPATH，将内置 oneTBB 库合并到 `runtime/lib/intel64` 并用 patchelf 设置 `DT_RPATH=$ORIGIN`，使整个闭包在单目录解析（消除了 dlopen surface 警告）；`deps` 增加 `xim:patchelf@0.19.3`。
  - macOS/Windows 按上游目录与 `@rpath`/DLL 布局声明 runtime library 与搜索目录。
  - 未声明 `extensions.autoupdate`：归档文件名含构建号与提交哈希，没有稳定的按版本 URL 模板。
- 修改原因：用户要求克隆 mcpp-index 并依据库添加原则将 OpenVINO 加入代码仓库。
- 编译及测试结果：
  - `lua5.5` 语法检查、`tests/lint` 各脚本（mirror url、package name、reserved namespace、mwrap identity、xpm form、platform version parity、check_compat_layout.py）全部通过。
  - `mcpp 2026.12.27.1 xpkg parse pkgs/compat/openvino.lua`：`parse OK`。
  - `bash tools/ci/run_members.sh openvino`（mcpp 2026.12.27.1，gcc@16.1.0）：`test result ok. 1 passed; 0 failed`，输出 `OpenVINO: OpenVINO Runtime (2026.5.1-23908-ab249a03430-releases/2026/5/1)`、`result: 2.500000 4.500000`，无 runtime closure / dlopen_surface 警告。
  - 手动使用系统 g++ 编译同一冒烟程序并运行：输出一致（辅助验证，不替代 mcpp 测试）。
  - Windows/macOS 未在本机运行，仅下载归档核对 sha256、目录布局、Mach-O install name 与 DLL 依赖；需由 CI 原生平台验证。
- 潜在风险及注意事项：
  - `compat.openvino` 与 `compat.paddle-inference` 不应链接进同一进程：后者 SDK 内置了另一份 `libopenvino.so` 与 `libtbb`。
  - GPU/NPU 插件需要宿主 OpenCL / Level Zero 驱动库，本包未提供，仅验证 CPU 设备。
  - Linux aarch64 官方有归档但因 xpm 每平台仅支持单 URL/架构而暂未接入；Linux musl、macOS x86_64、Windows arm64 不支持（锚点 TU 会拒绝）。
  - 新版本需要同时更新 `xpm` URL/sha256、`install()` 中的顶层目录名及锚点静态断言；`compat.openvino` 尚无 CN 镜像，需有 `mcpp-res` 权限的维护者后续补 `{ GLOBAL, CN }` 并递增 `revision`。
  - 尚未执行 `git push` 或创建 PR（用户全局规范要求推送前另行授权）。
