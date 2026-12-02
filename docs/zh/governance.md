# 治理

[English](../governance.md) | **简体中文**

这个索引如何维护、变更如何合入：策略写在文件里（人和 AI agent 读同一份文档），
执行交给 branch protection 与几个小 bot，契约始终由人持有。这是对 AI 时代
开源自治的一次刻意实验。

## 单一事实来源

[`.github/MAINTAINERS.yml`](../../.github/MAINTAINERS.yml) 决定一切：

| 字段 | 含义 |
|---|---|
| `duty` | 该职责域负责什么 |
| `scope` | 域拥有的路径 glob（同时是 Tier B 的判定依据，见下） |
| `intro` | README 里展示的一句话简介 |
| `maintainers` | 可点击的 GitHub login，一格内可多人 |
| `merge` | `manual`（Tier B）或 `auto`（Tier A） |

它由 [`tools/render_maintainers.py`](../../tools/render_maintainers.py) 渲染成
README 的「维护者」表格（PR 里提交的渲染过期会让 CI 失败；push 到 main 由
bot PR 回填表格）。`.github/CODEOWNERS` 把同样的路径映射到 GitHub 的
code-owner review —— branch protection 强制的是 CODEOWNERS，MAINTAINERS.yml
是其背后人类可读的策略。

**认领职责域**：发 PR 在 `maintainers:` 下加你的 login（附一句话简介），
需要该域现有维护者的 approve。新职责域与任何 `merge` 档位的调整由 infra 域决定。

## 角色

| 角色 | 谁 | 权限 |
|---|---|---|
| Owner（infra 域） | 见 MAINTAINERS.yml | 规范/CI/下限决策；人工合并 Tier B；stall 兜底 |
| 职责域维护者 | 各域下所列 | 在本域范围内 approve/拒绝 PR；认领切片 |
| 贡献者 | 任何人 | 发 PR，通过同样的门禁 |
| 更新 bot | `xpkgindex-update` | 每日版本 PR + 聚合 CI status；永不合并 |
| 头像墙 bot | `thanks-contributors` | 每周贡献者墙 PR；永不合并 |
| 合入门禁 | `merge-gate.yml` | quorum 满足时按 `/merge` 合入 Tier A；拒绝 Tier B |

## 合入分级

### Tier A —— `merge: auto`（包与测试）

变更文件全部落在 `auto` 域（`pkgs/**`、`tests/**`）的 PR，quorum 满足即可合入：

1. `MIN_APPROVALS`（当前 1）个来自有写权限用户的 approve，且不计 PR 作者；
2. head SHA 上所有 check run 完成且成功；
3. 所有 commit status 成功（更新 bot 的 `xpkgindex-update/ci` 聚合状态从这里进门）。

两条路径，同一 quorum：

- **原生 auto-merge** —— 作者开启开关，branch protection 满足后 GitHub 自动合入。
  适合自己盯着的普通 PR。
- **`/merge`** —— 有写权限的用户在 PR 上评论 `/merge`；门禁在运行时重新核对
  approve、check run 与 status，然后 squash 合入并说明是谁批准的。quorum 不满足
  时只在 PR 上说明缺什么，什么都不合并。

### Tier B —— `merge: manual`（官方基础设施）

`manual` 域列出的 scope：`.github/workflows/**`、`.github/CODEOWNERS`、
`.github/MAINTAINERS.yml`、`index.toml`、`mcpp.toml`、
`docs/repository-and-schema.md`、`docs/governance.md`。`/merge` 对触及它们的
PR 一律拒绝，无论多绿：这些文件由人工在 GitHub 界面上主动合并。

为什么这些留给人：它们决定每个客户端能解析什么、以及之后谁有权限合入什么。
`index.toml` 的下限只在描述符真的读不动时才移动（旧客户端失去整个索引是必须
避免的失败模式）；引擎 pin 牵动缓存与 CI 预算——`validate.yml` 里的成本注释
就是记录。一次糟糕的包合入，损害被每周全量回归兜住；一次糟糕的策略合入，
损害没有边界。**这个不对称就是分级的全部理由。**

## 为什么 AI review 是 status 而不是 approve

GitHub 要求 PR 的 approve 由人负责，机器账号的 approve 不计入可合并性；PR 作者
永远不能 approve 自己的 PR——更新 bot 的每日 PR 也一样。所以自动 review 进入
门禁的方式与更新 bot 的 CI 相同：**一张有否决权的 commit status**。计划中的
AI reviewer 在 head SHA 上发布 `ai-review/approved` / `ai-review/blocked`；
`blocked` 让 `/merge` 停下，`approved` 单独永远不够——人工 approve 始终另需一票。
它 review diff 与 CI 事实，不读 PR 描述（prompt injection 的入口面）。

## Branch protection 检查单（仓库设置，一次性）

- Require a pull request before merging：1 个 approve；**Require review from
  Code Owners**；dismiss stale approvals；要求对最近一次 push 的 approve。
- Require status checks：`validate`。
- 允许 auto-merge；允许 GitHub Actions 创建与 approve PR（bot PR 需要）；
  合并方式限定 squash。

branch protection 始终是硬底线：每次 `/merge` 都被服务端按它重新校验，
门禁自己的检查是在这之上的建议层。

## 升级路径

- PR 72 小时无维护者响应：任何人都可在 PR 上 at 该域维护者。
- 7 天后仍无响应：infra owner 可人工合入该 Tier A PR（附说明），或发
  MAINTAINERS.yml 的 PR 把域委托给新维护者。
- 策略、档位或 CI 的争议：infra 域、人工、手动合并——这是有意的设计。

## 安全说明

`/merge` 只对有写权限的用户生效（每次调用都现查，workflow 层已排除 bot）。
门禁只把评论上下文用于识别自己，不信任其余内容：PR、review、check 与档位
清单都在运行时现读。每次自动合入都是一个标题带 PR 号的 squash commit，
审计轨迹就是历史本身。
