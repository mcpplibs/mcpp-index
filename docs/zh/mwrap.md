# 模块化封装：mcpplibs.mwrap

`mcpplibs.mwrap` 为已有 C/C++ 头文件库提供模块入口；原生模块项目仍位于各自的直接命名空间下。
封装保持上游 API 名称、namespace、类型身份、重载与行为。这里不重新设计上游 API。

[English](../mwrap.md)

## 命名与实现归属

| 对象 | 约定 | 示例 |
|---|---|---|
| 仓库 | `<上游库名>-m` | mcpplibs/opencv-m |
| 包命名空间（官方） | mcpplibs.mwrap | 官方封装：仓库托管在 mcpplibs 组织 |
| 包命名空间（个人） | `<owner>.mwrap` | 个人/第三方风格封装：仓库托管在 owner 自己的账号或组织 |
| 包短名 | 上游库名，单个原子段，用连字符 | opencv、mysql-connector-cpp |
| 根模块 | 完整包身份，连字符写作下划线 | mcpplibs.mwrap.opencv、mcpplibs.mwrap.mysql_connector_cpp |
| 子模块 | 沿用上游功能分组 | mcpplibs.mwrap.opencv.core |
| API | 保留上游 | cv::Mat、Ort::Session |
| 宏映射模块 | `<根模块>.macros` | mcpplibs.mwrap.opencv.macros |

### 官方仓库与个人 mwrap 仓库

mwrap 封装按托管归属分两类。**强制的是官方关键字边界**：`mcpplibs.mwrap` 命名空间与
mcpplibs 组织托管专属于官方封装——声明 `mcpplibs.mwrap` 的包，其仓库与 GLOBAL 下载
URL 必须真的在 mcpplibs 组织下（`github.com/mcpplibs/<...>-m`），由
`tests/lint/check_mwrap_repo_identity.lua` 在 lint 中硬性拦截，防止非官方包冒用官方的包名、
命名空间与模块名。个人/第三方风格封装使用自己的前缀 `<owner>.mwrap.<lib>`（owner 全小写）
即可与官方关键字完全隔离；描述符文件名必须带 owner 前缀（`<owner>.<lib>.lua`，强制——
这是平铺目录中非官方包的可见标识），其余个人形态（仓库 `<owner>/<...>-m`、URL 归属）
为规范**推荐**，检查器只给 `::warning` 不拦截。
CN 镜像指向 gitcode `mcpp-res`，不受此约束：

| | 官方封装 | 个人/第三方封装 |
|---|---|---|
| 仓库托管 | `mcpplibs/<lib>-m`（组织下，强制） | `<owner>/<lib>-m`（owner 自己的账号或组织，推荐） |
| 包身份 | `mcpplibs.mwrap.<lib>` | `<owner>.mwrap.<lib>`（owner 全小写，与官方关键字隔离） |
| 描述符文件 | `pkgs/mwrap/<lib>.lua`（强制） | `pkgs/mwrap/<owner>.<lib>.lua`（owner 前缀，强制） |
| GLOBAL 下载 URL | `github.com/mcpplibs/<...>-m/…`（强制） | `github.com/<owner>/<...>-m/…`（推荐） |
| 根模块 / C++ 命名空间 | `mcpplibs.mwrap.<lib>` / `mcpplibs::mwrap::<lib>` | `<owner>.mwrap.<lib>` / `<owner>::mwrap::<lib>` |

- 包名以及以包名命名的文件（描述符、模块接口源文件、`include/mwrap/<lib>/`、许可证目录）
  沿用上游名称的连字符。模块名与 C++ 命名空间是标识符，连字符在那里写作下划线。
  已用下划线发布的包保持原名。
- 包短名与仓库 slug 允许既有变体（`llamacpp` ↔ `llama.cpp-m`、`basis_universal` ↔
  `basis-universal-m`），检查按归属而非 slug 逐字匹配。
- 官方封装发布的 CN 镜像是 `gitcode.com/mcpp-res/mwrap-<slug>`，`<slug>` 为去掉
  `-m` 的仓库名（`llama.cpp-m` 的镜像为 `mwrap-llamacpp`），其 release tag 只含版本号
  （GitHub 上的 tag 是 `mwrap-<version>`）。不带前缀的 `mcpp-res/<lib>` 是源码包的镜像。
- 个人封装的仓库与发布资产归作者所有，索引只登记身份与下载地址；不得冒用 `mcpplibs.`
  前缀，官方封装也不得把 repo 指向个人仓库（两者都被 lint 拒绝）。
- 两种身份不可互迁：已发布身份、版本与内容保持不可变；归属错误的包只能在收敛窗口内
  由维护者授权改名，并同步 wrapper 仓库内部身份（模块名、C++ 命名空间、manifest）与
  重新发布。

上游库名取库本身的名字，不含仅用于区分语言的仓库后缀：Abseil 的仓库是 abseil-cpp，
封装仓库为 `abseil-m`，包为 `mcpplibs.mwrap.abseil`。
包和模块名不带 -m，不创建另一套普通 API namespace。已发布旧身份、版本和内容保持不可变，
通过新 mwrap 身份迁移。简单实现优先依赖 compat.xxx；复杂库可以 vendor 到 upstream/。
同一程序的同一实现只能有一个所有者，不能把 compat 与 vendored 实现重复链接。
C 标准库是第三种实现来源：实现由目标的 C 库提供，由 mcpp 随目标选定（glibc、musl、Windows CRT、macOS libSystem、
openkal-musl、mingw-w64）。`mcpplibs.mwrap.libc` 不链接任何实现；版本号表示所依据的标准（ISO/IEC 9899:2018 为 17.0.0），
记录在 `[package.metadata.mwrap]` 的 `standard` 中。

## 封装放在哪里

- **先从自己的仓库开始。**`<owner>/<lib>-m`，包 `<owner>.mwrap.<lib>`，按本规范的仓库布局、README、sheet 与 CI。它独立维护，也可以直接提交到
  mcpp-index。开发者自己的仓库，本规范只是指导，[skill `mwrap-new-wrapper`](https://github.com/mcpplibs/mwrap/blob/main/.agents/skills/mwrap-new-wrapper/SKILL.md)让 AI 能直接创建；在 `mcpplibs` 下则严格执行。
- **`mcpplibs.mwrap` 集合**收封装不复杂、上游知名的库。仅作参考，不做检查：上游约 1000 star，或有等量的知名度（不在 GitHub 上的老牌基础设施项目）；
  或开发者自己的 `-m` 仓库约 100 star 且上游只有头文件。上游已经支持模块的，直接添加到 mcpp-index。
- **复杂的封装保持独立仓库**（默认 `mcpplibs/<lib>-m`）。集合只在 README 和 sheet 里列出它，不内置、不接成 feature、不重导出，
  所以没有版本跨仓库。
- **每个 `-m` 仓库提供 sheet**（见下）；集合用 `mcpp info <包> --agent-skill-doc` 指向它。
- 集合里新增封装要有 issue 和 PR。作者至少人工审核一次内容（无论谁写的），在本地运行测试，并在留言中确认（[集合的规则](https://github.com/mcpplibs/mwrap/blob/main/docs/collection.md））。

## 识别 mwrap 仓库

人和 AI 一眼就能认出：

- 仓库名 `<lib>-m`，GitHub topics `mcpp`、`mwrap`、`cpp-modules`（再加上游的名字）；
- `mcpp.toml` 的命名空间是 `<owner>.mwrap`（mcpplibs 下是 `mcpplibs.mwrap`），目录布局如下；
- 中英文 README 符合 README 规范，`docs/skill.md` 由 `[package] agent_skill_doc` 指定；
- 可运行的 `templates/<名称>/`，以及 import 模块的测试；
- CI 在 Linux、macOS、Windows 上用 GCC 和 Clang 构建与测试，渲染并运行模板，检查 sheet；
- 发布 tag 用 `mwrap-<version>`。

参考：[mcpplibs/mwrap](https://github.com/mcpplibs/mwrap)（`modules/` 下内置封装的布局、集合的 sheet、CI）、
[mcpplibs/cmdline](https://github.com/mcpplibs/cmdline)（`docs/skill.md`）和 [Sunrisepeak/sqlite3-m](https://github.com/Sunrisepeak/sqlite3-m)（个人封装）。

## 仓库分层

```text
<库名>-m/
  mcpp.toml / build.mcpp / .xlings.json
  upstream/              来源、版本、校验和、许可证；需要时含原始源码
  patches/               最小可重放补丁与原因
  port/                  适配实现、兼容头、配置模板
  src/<库名>.cppm        公共根模块
  src/macros.cppm
  generated/             必须提交的稳定可复现生成物
  templates/<名称>/     快捷模板
  tests/                 API、行为、混用与安装后消费
  tools/                 同步、生成与审计
```

上游与适配分开，记录 tag/commit、SHA256、裁剪与许可。按 feature/target 变化的生成文件
写入构建输出目录，不能覆盖共享源码。获取依赖由 provider 负责，不在模块编译时偷偷下载。

## 版本

版本与上游一致，最多追加一个数字封装修订段，例如 5.0.0、5.0.0.1、5.0.0.2。
上游升级到 5.0.1 后从 5.0.1 重新开始；修订从 1 开始，不发布排序等同原版本的 .0。
不使用独立 0.x 封装版本，不修改上游 patch 号冒充封装修复，不使用 +build 进行升级排序。
metadata 与上游锁文件仍明确记录来源。破坏性模块/API 变化必须附迁移说明。
非数字或预发布上游版本需要明确映射规则，保持原版本含义。

第四段在本索引中有两种含义：上游本身的四段版本（Vulkan SDK 的 `1.4.321.0`）与封装修订（`1.19.0.2`）。命令行按书写的前缀读二者
（mcpp 2026.11.21.1 起）：`--template mcpplibs.mwrap.slint@1.19.0` 选最新的 `1.19.0.x`，`@=1.19.0.1` 选这一个键。修订只递增，不为另一份字节复用。

新 mwrap 身份首发直接使用上游版本，不追加封装修订尾号；旧身份与历史发布保持原字节。
仓库 tag 统一采用独立 `mwrap-${version}` 序列，例如 `mwrap-8.1.2`，包版本仍为 `8.1.2`。
不移动旧 tag；updater 精确选择新序列，不依赖 GitHub latest。

## 导出与宏

优先 export using 上游实体，每个实体仅有一个导出归属，根模块聚合已启用的公共模块闭包。
以公共 C/C++ 头文件审计模板、重载和函数，不把绑定标记当完整清单，不静默 prune 失败导出。
内部链接实体确需替换时列出清单并验证语义。

模块不能传递预处理宏。常量可映射为 constexpr，可保持语义的计算宏可映射为函数；
映射置于 mcpplibs::mwrap::<库名>::macros，保留原宏名。字符串化、token 拼接、条件编译、
控制流宏通过 `<mwrap/<库名>/macros.hpp>` 保留，在 import 前 include。
限定名仍会被宏展开；原始宏与映射常量的用法必须分别测试，断言函数不能默认代替断言宏。

同一翻译单元既 include 上游头文件又 import 封装模块时，所有 `#include` 放在第一个 `import` 之前
（GCC 拒绝在已声明同一实体的模块被 import 之后再引入头文件），README 写明。Clang 要求命名空间作用域上
经实参依赖查找找到的运算符也要导出，因此以 Clang 审计导出面。手工无法维护的大型导出面由工具推导为
紧凑的记录提交到仓库，由 `build.mcpp` 在构建时生成模块单元，不提交生成物
（openssl-m：`src/surface.tsv`、`tools/surface.py`）。

## feature

采用小写 kebab-case，复用上游术语：模块 dnn/highgui/stitching；后端 highgui-gtk3、
videoio-ffmpeg、dnn-onnxruntime；格式 imgcodecs-png/imgcodecs-tiff；跨模块依赖 opencl/tbb/lapack；
扩展 contrib-<上游模块名>；模块全集 all-modules 必须给出展开清单。

feature 为加法并集，通过 implies、依赖转发、feature-deps 与 target 条件表达。
消费者可通过依赖边的 default-features=false 关闭该边的默认集合，显式 feature 仍激活；其他边仍可能要求默认项。
可替换/大体积后端使用明确命名的 feature 门控。
模块 API 与实际运行后端分开说明，缺失目标/SDK 与冲突组合明确报错，不能静默跳过。
capability 选择不会自动移除另一份实现对象文件，必须先防止重复运行库进入图。
记录 ABI、CPU baseline、C++ runtime 和 SDK 约束。

## README 风格

遵循 [mwrap / xxx-m README 布局规范](mwrap-readme.md)：默认英文 README.md，必须提供中文
README.zh.md，语言/上游/Releases/mcpp/Index 合为单行导航；每语言通常约 100–150 行以内，更短也可以。
保留有用原栏目，页首只留一句介绍，较长说明放在 badges 下、Modules 前，不增加 Characteristics 标题；实际存在的 mcpp 清单 feature 开关
可用简洁表格说明。省略固定工具版本/索引发布提示段，必要的命令前提在相关栏目说明。

## Agent sheet

每个 `-m` 仓库提供 agent 使用它所读的 sheet（`mcpplibs` 下必须，其他推荐）：`docs/skill.md`，在 `[package] agent_skill_doc` 中指定（mcpp 2026.12.6.1 及以后），
`mcpp info <package> --agent-skill-doc` 会整份打印。它是写给 agent 的，不是 README 的拷贝，并保持简短（约 100 行以内）：

- front matter 含 `name` 与 `description`（什么时候用这个库）；
- 带 feature 的依赖写法、一个使用真实模块名的完整程序、宏的规则、feature 表；
- 相关页面用相对路径；不写包无法兑现的说法。

一个包只有一份 sheet。所以一个集合（一个包、每个库一个 feature）以它为入口：怎么开 feature、feature 列表、
各库的页面、测试和 template 在哪里。写给 agent 的提示词、sheet 和技术术语在两种语言里都用英文。
建议在 CI 中检查指定的文件存在，且锁定的 mcpp 认识这个键。

## 每个 -m 包必须有可运行快捷模板

至少提供一个默认 templates/<名称>/template.toml 与项目骨架。默认模板不要求 GPU、摄像头、
桌面会话或另行下载模型/数据；高级模板单独说明前提。

```sh
mcpp new vision --template mcpplibs.mwrap.opencv@5.0.0
mcpp new --list-templates mcpplibs.mwrap.opencv@5.0.0
mcpp new viewer --template mcpplibs.mwrap.opencv@5.0.0:window
```

模板是纯数据，不执行 hook。当前 mcpp 的 self.name 为完整包选择器，写成不加引号的点分 key（不需要引号的 key 带引号自
mcpp 2026.11.8.1 起弃用，`--strict` 下被拒绝，2027.2 移除；`tools/ci/check_installed_template.py` 拒绝写成引号键的模板，
并以 `--strict` 构建渲染出的工程）：

```toml
[dependencies]
{{self.name}} = { version = "{{self.version}}", features = ["imgproc", "imgcodecs-png"] }
```

不能再把 self.name 放入另一层 namespace 表。版本与 self.version 绑定，明确所需 feature。
测试必须执行实际 mcpp new 后 build/run；未发布候选可使用隔离的已安装包 fixture，
先确认渲染的身份与版本，再添加本地依赖覆盖。发布归档也必须携带模板。

## 本地测试资源预算

本地测试合计 CPU 与内存占用不得超过本机有效资源的 **80%**；按物理资源、CPU affinity
与容器/cgroup 限额取实际可用值，默认预留更多桌面余量。上限覆盖全部并发测试及其依赖构建、
代码生成、编译器和 AST 子进程，不能让每个任务各占 80%。

启动前检查负载与可用内存，限制构建并发和同时运行的重型任务；运行中监测资源。
Linux 可使用任务专属 cgroup/systemd slice 设置 CPU/内存共享上限，并用 MCPP_JOBS 控制构建并发。
接近预算时降低并发或等待本任务的构建结束，不停止用户的其他进程；资源限制不替代验证门槛。

## 索引与验收

描述符平铺于 pkgs/mwrap/<lib>.lua，消费者置于 tests/members/mwrap/<成员>/，不再增加字母子目录。
客户端按声明身份扫描 pkgs 的一级分类目录，发布原样复制，无需 staging 转换。
分类已表达封装含义，文件采用短名，如 `pkgs/mwrap/ffmpeg.lua`，文件内仍声明
`namespace = "mcpplibs.mwrap"`、`name = "ffmpeg"`。文件名不决定身份。
依赖、模板与 import 显示完整 `mcpplibs.mwrap.ffmpeg`；`mwrap.ffmpeg` 是另一个身份，不是简写。
Godot 采用 `mcpplibs.mwrap.godot_cpp`，仓库仍为 godot-cpp-m。

测试注册 workspace，并接入选择器、分片、lint、镜像、搜索与站点；传统供应者仍归 compat。

使用最新已测试稳定 mcpp，在清单、CI、模板与例子中精确固定。核查源码前更新 remote main。
Linux 本地执行，CI 重跑发布门槛；Windows/macOS 原生 CI。区分编译验证与实际 GUI/设备/GPU 运行，
覆盖冷索引消费和动态加载库的运行时分发。SDK 附带 LICENSE 与第三方通知时，通过
`runtime.deploy` 显式声明它们的相对部署位置，并在搬迁后的消费方分发包中校验字节；
自动许可证收集可能只复制 LICENSE 而遗漏其他通知，无需为此修改引擎。
vendored 静态实现同样需要显式部署，不能依赖共享库扫描发现通知。保留许可/版权文件的来源路径，避免不同组件的同名 LICENSE 相互覆盖。
每仓库一个 PR，保留 checkpoint commits；
逐项核查最终 API/ABI/依赖图，并等待相关 CI 全通过后报告合入与发布就绪。

## 候选索引的跨 namespace 测试

固定客户端在同一 workspace 混用完整项目索引与 namespace 视图时可能报告候选歧义。
mwrap 成员保留显式空 `[indices]` 表，`tools/ci/run_members.sh` 先将完整且字节不变的候选索引放进测试 home 的唯一内置索引。
未设置 MCPP_HOME 时使用任务自有的 target/mwrap-test-home；CI 在刷新已发布索引后准备候选。
保留旧 workspace 重定向的语义；`[workspace.indices]` 会合并条目，不能仅视为同义语法替换。

tools/ci/prepare_mwrap_indices.py 的 namespace 视图仅供隔离的单项目消费者，描述符保留字节及源 SHA256。
不能以独立项目通过证明混合 workspace 顺序可用。视图是不提交、不发布的输出，不是新的发布格式。

正常安装由 tools/ci/check_installed_template.py 独立验证：把完整 pkgs/index.toml 发布布局放进独立 MCPP_HOME 的单一内置索引，
下载真实且带校验的源码归档，执行 mcpp new，再原样构建/运行生成清单，不替换为 path 依赖。该 home 默认从 GLOBAL 镜像下载，`--mirror CN` 改用 CN（发布时的 CN 验收）。
Git 与发布的 pkgs/mwrap 目录始终一致。

`--package mcpplibs.mwrap.<lib>` 不写版本：检查取本 checkout 中 `pkgs/mwrap/<lib>.lua` 声明的最新数字版本，
因此发布 wrapper 只需改描述符和消费者，不必改 `validate.yml`。必须固定某个发布的步骤才写版本
（`--package <identity>@<version>`），如 llama.cpp 因上游非数字键而显式指定。

运行库、插件、构建模块耦合的测试可能同时依赖多个候选 namespace。使用 `python3 tools/ci/prepare_builtin_index.py --home <独立测试目录>`，将完整且字节不变的候选布局放入该测试 home 的唯一内置索引；成员用空 `[indices]` 覆盖旧 workspace 路由。自动更新候选 CI 同样使用此模式。不要将同一个完整 checkout 注册为多个项目别名。这只是测试 home 准备，不需要发布 staging、路径转换或修改 mcpp 引擎。

Linux 消费方即使通过 C API 加载 C++ SDK，也要验证 C++ 运行时契约及异常路径。OpenCV/ORT 组合实测中，静态运行时与共享 SDK 运行时混用会使 typed catch 终止；选择 `cxx_runtime = "toolchain-coupled"` 后同一测试通过。模板必须声明已验证的契约，并执行一次类型化错误路径。

生成清单、模块入口和配置头是构建输入；内容不变时保留时间戳，避免触碰公共配置头导致整份 vendored 实现重编。除了字节幂等，还应验证增量构建行为。

README 导航统一使用 `[Upstream](上游地址)`；Modules 位于 Getting started 前，以完整 import 逐项列出核心模块，下方加 `> More Modules API` 文档链接。

## 封装许可

所有 mwrap / xxx-m 仓库遵守[许可规范](mwrap-licensing.md)：封装层默认 Apache-2.0，
归属标识 mcpp-community，上游 README/许可证原样保留在 upstream/，已发布更正采用修订版。

首次发布收敛例外：用户已明确授权覆盖尚未进入正式索引的问题首发时，保持上游原始版本，
同步替换 tag、源码资产、镜像和 hash，重新通过当前提交 CI 与真实安装验收。
本轮七库已获此授权，不追加封装修订尾号。
