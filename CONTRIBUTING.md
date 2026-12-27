# Contributing | 贡献指南

Every change reaches `main` through a pull request whose `required` check passed.
任何改动都通过 `required` 检查通过的 PR 进入 `main`。

## Before writing a descriptor | 写描述符之前

- **Binaries come from [xim](https://github.com/openxlings/xim-pkgindex), not from this index.** A library that can be
  built is a source descriptor; one that exists only as a binary is published by xim and bound here.
  **二进制由 xim 发布,本索引不放。** 能从源码构建的写成源码描述符;只有二进制的先在 xim 发布,这里绑定它。
  → [distribution policy](docs/specs/distribution-policy.md) · [分发规范](docs/zh/specs/distribution-policy.md)
- How to add a package | 如何加包:[`.agents/skills/add-mcpp-index-package`](.agents/skills/add-mcpp-index-package/SKILL.md),
  [package types](docs/package-types.md) · [包形态](docs/zh/package-types.md)

## Your fork first | 先在自己的 fork 上跑

Open the pull request on your fork, let it pass, then open it here from the same branch. The fork's `main` is not
touched. 先在 fork 上开 PR 跑通,再用同一分支向本仓库开 PR;fork 的 `main` 不用动。

```bash
# once: enable Actions on your fork (a fork has them off) | 一次性:在 fork 的 Actions 页启用工作流
git fetch upstream main                                 # upstream = mcpplibs/mcpp-index
git switch -c <branch> upstream/main                    # change, commit
git push origin upstream/main:refs/heads/ci-base        # the base on your fork
git push -u origin <branch>
gh pr create --repo <you>/mcpp-index --base ci-base --head <branch>
# when it has passed | 通过后
gh pr create --repo mcpplibs/mcpp-index --base main --head <you>:<branch>
```

The full steps are in [`.agents/skills/pr-workflow`](.agents/skills/pr-workflow/SKILL.md).

## What the pull request is checked for | PR 会查什么

| Check | What it holds |
|---|---|
| `required` | every job of `validate.yml`: the one check `main` requires |
| `lint` | descriptor grammar, names, mirrors, namespaces and references |
| `binaries` | no binary in a download unless it is listed in [`tools/ci/binary-exceptions.txt`](tools/ci/binary-exceptions.txt) |
| `workspace`, … | the members the change reaches build and pass on Linux, macOS and Windows |
| comment | one comment, updated in place: the binary check, the reason for a hook, the fork's run |

What CI and bots write (job output, comments, the bodies of the pull requests they open) is in English.
CI 和机器人写出的内容(任务日志、评论、它们所开 PR 的说明)一律用英文。
