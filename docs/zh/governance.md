# 治理

[English](../governance.md) | **简体中文**

这个索引如何维护、变更如何合入：策略写在文件里（人和 AI agent 读同一份文档），
执行交给 branch protection 与几个小 bot，契约始终由人持有。这是对 AI 时代
开源自治的一次刻意实验。

## 单一事实来源

[`.github/MAINTAINERS.yml`](../../.github/MAINTAINERS.yml) 决定一切：

| 段 | 含义 |
|---|---|
| `roles` | 治理身份到 GitHub 仓库角色的映射，每个身份一句话简介，以及该席位上的维护者名单 |
| `tiers.manual` | 任何 bot 永远不得合入的路径 glob（Tier B） |

它由 [`tools/render_maintainers.py`](../../tools/render_maintainers.py) 渲染成
README 的「维护者」表格（PR 里提交的渲染过期会让 CI 失败；push 到 main 由
bot PR 回填表格）。`.github/CODEOWNERS` 把 `tiers.manual` 的路径映射到
GitHub 的 code-owner review —— branch protection 强制的是 CODEOWNERS，
MAINTAINERS.yml 是其背后人类可读的策略。

**认领席位**：发 PR 在对应角色的 `maintainers:` 下加你的 login（附一句话简介）；
晋升需要该角色现有成员或仓库负责人的 approve。角色任命与 `tiers` 调整由仓库负责人决定。

## 角色（GitHub 权限模型）

我们的身份是 [GitHub 仓库角色](https://docs.github.com/zh/organizations/managing-user-access-to-your-organizations-repositories/managing-repository-roles/repository-roles-for-an-organization)
的精确映射——README 表格的每一行都对应一个真实被执行的权限，而不是口头承诺：

| 身份 | GitHub 角色 | 在本仓的权力 |
|---|---|---|
| 仓库负责人 | `admin` | 全部权限（含敏感/破坏性操作）；持有契约（规范、CI、版本下限）；人工合并 Tier B |
| 核心维护者 | `maintain` | 无敏感/破坏性操作的仓库管理；CI 与发版协调 |
| 维护者（Committer） | `write` | push、approve/merge PR、担任 code owner；`/merge` 门禁要求这一级 |
| 活跃贡献者 | `triage` + `moderate` | 无代码权限的 issue/PR 管理——标签、指派、关闭/重开，外加编辑任何 issue 标题/正文、锁定 issue、转移 issue、隐藏评论 |
| 贡献者 | `read`（默认） | 查看、讨论、从 fork 发 PR |

**Triage 与 Moderate 的区别**（`活跃贡献者` 涵盖的两者）：Triage 做**分类与路由**
（标签、指派、关闭/重开、里程碑、标重复、请求 review）；Moderate 额外给**改写与执法**
——编辑任何人的 issue 标题与正文、编辑任何人的 issue 评论、锁定 issue 会话、
转移 issue、创建/编辑标签与里程碑。Moderate 以 issue 为中心，对 PR 没有任何额外权力
（锁 PR 会话本来就需 `write`）；该角色 2026-10-28 才 GA。在本仓，Moderate 是
议题规范化 agent 的天然席位，Triage 是社区成员的席位。两者都不能 approve 或 merge 任何东西。

## 合入分级

### Tier A —— 包与测试

变更文件全部落在 `tiers.manual` 之外的 PR（`pkgs/**`、`tests/**`、docs 等），
quorum 满足即可合入：

1. `MIN_APPROVALS`（当前 1）个来自有写权限用户的 approve，且不计 PR 作者；
2. head SHA 上所有 check run 完成且成功；
3. 所有 commit status 成功（更新 bot 的 `xpkgindex-update/ci` 聚合状态从这里进门）。

两条路径，同一 quorum：

- **原生 auto-merge** —— 作者开启开关，branch protection 满足后 GitHub 自动合入。
  适合自己盯着的普通 PR。
- **`/merge`** —— 有写权限的用户在 PR 上评论 `/merge`；门禁在运行时重新核对
  approve、check run 与 status，然后 squash 合入并说明是谁批准的。quorum 不满足
  时只在 PR 上说明缺什么，什么都不合并。

### Tier B —— 官方基础设施

`tiers.manual` 列出的路径：`.github/workflows/**`、`.github/CODEOWNERS`、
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

- PR 72 小时无维护者响应：任何人都可在 PR 上 at committer。
- 7 天后仍无响应：仓库负责人可人工合入该 Tier A PR（附说明），或发
  MAINTAINERS.yml 的 PR 晋升新的 committer。
- 角色、档位或 CI 的争议：仓库负责人、人工、手动合并——这是有意的设计。

## 安全说明

`/merge` 只对有写权限的用户生效（每次调用都现查，workflow 层已排除 bot）。
门禁只把评论上下文用于识别自己，不信任其余内容：PR、review、check 与档位
清单都在运行时现读。每次自动合入都是一个标题带 PR 号的 squash commit，
审计轨迹就是历史本身。
