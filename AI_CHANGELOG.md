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

## 2026-12-27 18:55

- 修改目的：修复 PR #1212（mcpplibs/mcpp-index）的 CI 失败：Windows 编译失败、macOS 下载证书校验失败。
- 涉及文件：
  - `pkgs/compat/openvino.lua`
  - `tests/members/openvino/mcpp.toml`、`tests/members/openvino/tests/openvino_test.cpp`
  - `.agents/docs/2026-12-27-add-openvino-plan.md`
  - `CHANGELOG.md`
  - `AI_CHANGELOG.md`
- 具体修改内容：
  - Windows：CI 日志显示 `openvino/core/except.hpp:42` 在 Clang/C++23 下报 `non-const lvalue reference to type 'const char *' cannot bind to a temporary`（P2266 隐式移动使 lambda 内 `return arg;` 返回右值；该分支仅在 `path::string_type == std::wstring` 即 Windows 编译）。`install()` 在 Windows 上将这一处改写为 `return static_cast<decltype(arg)&>(arg);`，找不到或匹配不唯一时安装失败。
  - macOS：CI 日志显示 `download failed: certificate verification failed: The certificate is not correctly signed by the trusted CA`，原因是 tinyhttps 在 macOS 读取 `/etc/ssl/cert.pem`，不含 storage.openvinotoolkit.org 的 Sectigo Public Server Authentication Root R46。移除 `xpm.macosx` 与 `mcpp.macosx`，加 `platform_versions_diverge = true`，暂只提供 Linux x86_64 与 Windows x86_64；成员依赖改为 `cfg(linux)` / `cfg(windows)` 两段，测试源在 macOS 编译空 `main`。
  - 锚点 TU 的平台检查改为仅接受 x86_64（Linux/Windows）；同步更新设计说明与 CHANGELOG。
- 修改原因：PR 检查失败（workspace windows 编译失败、workspace macos 下载失败）。
- 编译及测试结果：
  - `lua5.5` 语法检查、`tests/lint` 各脚本（mirror url、package name、reserved namespace、mwrap identity、xpm form、platform version parity、check_compat_layout.py）全部通过；`mcpp xpkg parse pkgs/compat/openvino.lua` -> `parse OK`（versions: linux 2026.5.1, windows 2026.5.1）。
  - `bash tools/ci/run_members.sh openvino`（Linux，mcpp 2026.12.27.1，gcc@16.1.0）：`test result ok. 1 passed; 0 failed`，输出 `OpenVINO: OpenVINO Runtime (2026.5.1-23908-ab249a03430-releases/2026/5/1)`、`result: 2.500000 4.500000`，无警告。
  - Windows 归档的 `except.hpp` 补丁模式已用 Lua `gsub` 在真实归档文件上演练（恰好替换 1 处，行变为 `return static_cast<decltype(arg)&>(arg);`）；该 lambda 模式已用 clang++ 23 / g++ 16 C++23 最小复现验证：未修补失败，修补后编译通过并保持左值引用。
- 潜在风险及注意事项：
  - Windows 运行时（DLL 复制、插件加载、MSVC 运行时）未在本机验证，需要等待 CI Windows 任务。
  - macOS arm64 归档（sha256 086451d1…）暂未接入；待有 CN 镜像或 macOS 信任链修复后按原 `mcpp.macosx` 配置恢复。
