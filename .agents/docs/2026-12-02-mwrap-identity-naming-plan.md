# mwrap 归属命名规范与检查机制（官方 / 个人两类）

> 日期：2026-12-02

## 背景

2026-12-02 收录的三个个人封装（brotli-m、blake3-m、boringssl-m）登记为
`mcpplibs.mwrap.<lib>`，但仓库与发布资产托管在作者个人账号 `FarnaHerry/<lib>-m` 下。
既定实践中全部 47 个既有 `mcpplibs.mwrap.*` 包的仓库均托管在 mcpplibs 组织
（含 `llama.cpp-m`、`basis-universal-m` 等 slug 变体），前缀语义是"mcpp-community
官方封装"。前缀与托管位置不一致会让索引为非组织托管的代码背书，也让个人封装
无法与官方封装区分。此前 lint 只检查身份形态与保留名，不检查 repo/url 归属。

## 规范（docs/zh/mwrap.md「官方仓库与个人 mwrap 仓库」）

| | 官方封装 | 个人/第三方封装 |
|---|---|---|
| 仓库托管 | `mcpplibs/<lib>-m` | `<owner>/<lib>-m`（owner 自己的账号或组织） |
| 包身份 | `mcpplibs.mwrap.<lib>` | `<owner>.mwrap.<lib>`（owner 全小写） |
| 描述符文件 | `pkgs/mwrap/<lib>.lua` | `pkgs/mwrap/<owner>.<lib>.lua` |
| GLOBAL url | `github.com/mcpplibs/<...>-m/…` | `github.com/<owner>/<...>-m/…` |
| 根模块 / C++ 命名空间 | `mcpplibs.mwrap.<lib>` / `mcpplibs::mwrap::<lib>` | `<owner>.mwrap.<lib>` / `<owner>::mwrap::<lib>` |

- 检查按归属而非 slug 逐字匹配（兼容 `llamacpp`/`llama.cpp-m` 等 legacy 变体）。
- CN 镜像（gitcode `mcpp-res`）不受约束。
- 两种身份不可互迁；改名只能在收敛窗口内由维护者授权，并同步 wrapper 仓库内部
  身份（模块名、C++ 命名空间、manifest）与重新发布。

## 检查机制

`tests/check_mwrap_repo_identity.lua`（validate.yml lint 任务接入）。

触发策略（与 weekly 全量回归同一取舍）：

- **pull_request：只扫 PR 改动的描述符**（`git diff <base>...HEAD -- pkgs/*/*.lua`）。
  所有规则都单文件可见，只扫改动文件不漏判；PR 未改任何描述符时跳过
  （workflow 顶层 `paths:` 过滤本就会跳过这类 PR 的整个 validate）。
- **push/main、schedule、workflow_dispatch：全仓扫描**——合入后兜底网，
  覆盖逐 PR diff 看不到的交叉影响。
- base sha 拉取失败时回退全仓扫描（宁多勿漏）。

强制（`::error`，lint 失败）：

1. 声明 `mcpplibs.mwrap.<lib>` 的包：必须位于 `pkgs/mwrap/<lib>.lua`（平铺、
   一库一文件）；`repo` 必须是 `github.com/mcpplibs/<...>-m`；`xpm` 的 GLOBAL url 与
   裸字符串 url、`extensions.autoupdate.url` 必须在 `github.com/mcpplibs/<...>-m/` 下
   （`CN` 键豁免）——官方关键字（包名、命名空间、模块名、组织托管）专属于官方封装。
2. 个人风格包（`<owner>.mwrap.<lib>`，owner ≠ mcpplibs）在 `pkgs/mwrap/` 内的描述符
   文件名必须带 owner 前缀：`<owner>.<name>.lua`——平铺目录中非官方包的可见标识，
   与官方 `<name>.lua` 永不冲突。

推荐（`::warning`，不拦截）：

3. 个人风格包的 owner 全小写 `[a-z0-9][a-z0-9-]*`；位于 `pkgs/mwrap/`；`repo` 在
   `github.com/<owner>/<...>-m`；GLOBAL url 在 `github.com/<owner>/<...>-m/` 下。

## 本次修正

三个归属错误的包按"个人风格封装"重新登记（维护者授权的收敛窗口修正）：

- `pkgs/mwrap/brotli.lua` → `pkgs/mwrap/farnaherry.brotli.lua`，
  namespace `mcpplibs.mwrap` → `farnaherry.mwrap`（blake3、boringssl 同）。
- 消费者 `tests/mwrap/{brotli-compress,blake3-digest,boringssl-tls}` 的依赖、
  `import` 与 C++ namespace 别名同步改为 `farnaherry.mwrap.*`。
- repo 与下载 URL 本就指向 `FarnaHerry/<lib>-m`，按个人封装规则即为正确归属，无需改。

## 待作者侧完成（PR 合并前提）

wrapper 仓库内部 manifest 仍声明 `mcpplibs.mwrap.<lib>`，归档内模块名
`mcpplibs.mwrap.<lib>`、C++ 命名空间 `mcpplibs::mwrap::<lib>` 与模板渲染身份必须与
索引身份一致。作者需在 blake3-m / brotli-m / boringssl-m 三个仓库中：

1. manifest `namespace` 改为 `farnaherry.mwrap`，模块单元改为
   `farnaherry.mwrap.<lib>`（及 `.macros`），C++ 命名空间 `farnaherry::mwrap::<lib>`，
   README/模板中的 import 同步；
2. 重新发布 `mwrap-${version}`（收敛窗口覆盖，tag/资产名不变，字节变化 → sha256 更新）；
3. 新 sha256 回填到本 PR 的三个描述符（或由维护者代为回填），CI 的三个 mwrap
   workspace 成员在回填前预期红，其余检查绿。
