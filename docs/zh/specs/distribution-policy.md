# 分发规范

[English](../../specs/distribution-policy.md) | **简体中文**

本索引可以放什么、二进制从哪里来、改动怎样进入 `main`。通用规则(`G`)与
[xim-pkgindex](https://github.com/openxlings/xim-pkgindex/blob/main/docs/specs/distribution-policy.md)
一致,xim 另有自己的规则(`X`);本索引的规则是 `M`。CI、评审和 skill 按编号引用。

一句话:**二进制由 xim 发布;本索引只放源码或胶水代码,并引用它们。**

## 通用规则(两个索引)

| 编号 | 规则 | 谁来查 |
|---|---|---|
| G1 | 二进制(可执行文件、动态库、静态库、导入库)只经 xim 分发。 | 本索引 `binaries` 任务;xim 评审 |
| G2 | 新增或更新二进制时写明来源、产出者、允许再分发的许可和 sha256。 | PR 简介;评审 |
| G3 | 本索引的绑定包不和它绑定的 xim 包同 (namespace, name):按名字查找时分不开。 | `lint` 任务 |
| G4 | 引用写全:`<namespace>:<名>@<版本>`。已有的无版本引用保持原样,新增的不允许。 | `lint` 任务 |
| G5 | 裸名有多家时,无 namespace 或 `xim` 的那个优先,不设字段。客户端尚未实现,这也是 G4 的理由之一。 | 客户端 |
| G6 | 先在贡献者 fork 的 PR 上跑通,主仓库 PR 附链接。 | PR 评论;评审 |
| G7 | 发布内容不带本机路径、用户名、邮箱、令牌。 | 评审 |

## 本索引的规则

| 编号 | 规则 | 谁来查 |
|---|---|---|
| M1 | 每个包都有 `namespace`。 | `lint` 任务 |
| M2 | 包要**链接、部署或运行**的二进制只来自 xim:不来自下载的归档,也不由 `install()` 或构建脚本自行下载。 | `binaries` 任务和例外清单 |
| M3 | 能从源码构建的库写成源码描述符,有预构建包时加 `mcpp_prebuilt`;只有二进制的库写成绑定包。 | 评审 |
| M4 | `install()` 只做接线和少量整理,PR 写明理由。 | PR 评论;评审 |
| M5 | `main` 必须通过 `required` 检查。 | 分支保护 |

## 引用二进制的两种方式(M3)

**能从源码构建。** 描述符保留源码;版本项可以指向同一个库的预构建包([预构建包](../prebuilt.md)):

```lua
["1.4"] = { url = { ... }, sha256 = "...", mcpp_prebuilt = "xim:zlib-dev@1.4" },
```

项目写了 `try-prebuilt` 才使用,否则照常从源码构建。

**只有二进制**(厂商 SDK、带 C API 的 Rust 库、导入库)。包绑定 xim 载荷
([包形态](../package-types.md#j-绑定-xim-的二进制compatpdfium--compatslint)):

- 每个版本条目声明自己的 `deps = { "xim:<名>@<版本>" }`,并写 `min_client = "2026.12.14.1"` 或更新
  (能读版本条目 `deps` 的最早客户端);
- 包自己的下载是这份构建的许可文件;
- `install()` 把载荷的目录放进包目录(链接;Windows 上复制),名字与 `mcpp` 块里用的一致;
- `mcpp` 块写锚点源和链接声明。

消费者什么都不用改。`compat.slint`、`compat.pdfium`、`compat.onnxruntime` 都是这种形态。

带前缀的 xim 包写上前缀:`deps` 里写 `acme:foo@1.0`,或 `mcpp_prebuilt = "acme:foo@1.0"`。不要写 `xim:acme:foo`。

## 下载内容里的二进制(M2)

规则针对的是包**要用到**的二进制。归档里的测试数据、示例、工具目录带有二进制可以保留,但要登记。CI 读改动到的
描述符的下载内容,按每个文件的文件头识别(ELF、PE、Mach-O、`ar`;sha256 在基线里已有的下载不重读),不在
[`tools/ci/binary-exceptions.txt`](../../../tools/ci/binary-exceptions.txt) 里就失败。清单分两段:

- **待迁移**:包仍在使用的二进制,只减不增。
- **未使用**:包的任何构建都不读取的二进制。条目写明理由,由评审判断。

## hook(M4)

可以写 `install()`,但要简单:链接或复制载荷的目录、少量目录整理、生成头文件、小的源码补丁。不下载、不跑构建系统、
不改厂商二进制(这些放到 xim 配方里)。PR 写明 hook 做什么,以及描述符的键为什么做不到。

## PR(G6)

不要动 fork 的 `main`。

```bash
# 一次性:在自己 fork 的 Actions 页启用工作流(fork 默认关闭)
git fetch upstream main
git switch -c <branch> upstream/main                 # 改动、提交
git push origin upstream/main:refs/heads/ci-base     # fork 上的对比基线
git push -u origin <branch>
gh pr create --repo <you>/mcpp-index --base ci-base --head <branch>
# 通过后,用同一分支向主索引开 PR
gh pr create --repo mcpplibs/mcpp-index --base main --head <you>:<branch>
```

- 通过 = `required` 成功,其他任务成功或跳过;与本改动无关的基础设施故障,列出链接和原因。
- 之后推送会同时更新两个 PR,简介里的链接和 head SHA 一起改;rebase 后 `ci-base` 重推。
- 主索引 PR 合入后关掉 fork PR。
- 豁免:自动更新 bot;分支直接在本仓库的维护者。没有触发任何任务的改动写 `N/A`。
- fork 有自己的缓存,首次运行是冷启动。

简介按[模板](../../../.github/pull_request_template.md)填写。

## CI 做什么

| 任务 | 内容 |
|---|---|
| `required` | `main` 唯一要求的检查:`validate.yml` 任一任务失败或取消即失败,跳过算通过 |
| `lint` | 除原有检查外:`namespace`(M1)、绑定包命名(G3)、引用写全(G4) |
| `binaries` | 改动到的描述符的二进制检查(M2) |
| `pr-comment.yml` | 在 PR 上发一条评论并原地更新:二进制检查、hook 理由、fork 运行情况(G6)。不 @ 任何人,不检出 PR 代码 |

管理员可以绕过必过检查合入,例如某个系统排不到 runner 时。
