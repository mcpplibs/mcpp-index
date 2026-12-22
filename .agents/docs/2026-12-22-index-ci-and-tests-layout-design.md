# 索引 CI 优化与 tests 目录整理

> 日期：2026-12-22　状态：维护者确认与 OpenSSL 钩子移除同一个 PR 实现
> 同批：`2026-12-22-openssl-hook-removal-design.md`

## 1. 动机（实测）

| 现象 | 数据（run 50913037375、50712813730、50936683685） |
|---|---|
| 全量运行 | 526–599 runner 分钟，墙钟 126–139 分钟 |
| macOS | 单分片最长 67 分钟，排队最长 76 分钟 |
| gRPC 安装模板 job | 约 90 runner 分钟，单个最长 58 分钟 |
| 版本升级类 PR | 约 29 runner 分钟，`every-listed-version` 占 11–14 分钟 |
| 并发取消 | `validate`、`openkal-compat` 没有 `concurrency`，旧提交的运行继续占 runner |
| `tests/` | `examples/` 实为测试成员；根目录 36 个文件混着静态检查、CI 脚本、单测、数据表 |

## 2. CI 改动

1. `validate.yml`、`openkal-compat.yml` 加 `concurrency`：PR 的新提交取消旧运行；`push`、定时、手动运行不取消。
2. `every-listed-version`：描述符 xpm 表以外的代码（**忽略注释**）与 `deps` 都没变时，只安装值有变化或新增的版本；否则照旧安装全部版本。
3. gRPC 安装模板 job：只在全量运行、改动的描述符名含 `grpc` / `protobuf`、或模板检查脚本本身改动时运行。代价：gRPC 的传递依赖改动对模板的影响，要到每周全量才发现。
4. 内联脚本抽出：成员选择与分片（`tools/ci/select.sh`、`fanout.sh`）、mcpp 安装（`tools/ci/install_mcpp.sh`）、48 个几乎相同的"安装归档与模板检查"步骤（`tests/data/installed-templates.tsv` + `tools/ci/check_installed_templates.py`，逐行全跑，最后汇总失败）。
5. 多版本包的逐版本构建做成通用机制：`tests/standalone/versions/<namespace.name>/` 放一个消费者工程，版本矩阵从描述符读出。取代只服务 OpenSSL、版本列表手写的 `openssl-versions` job。

## 3. 目录

```
tests/
  members/<name>/              workspace 成员（原 tests/examples/）
  members/mwrap/<name>/        封装包成员（原 tests/mwrap/）
  standalone/versions/<pkg>/   逐版本构建的独立工程
  standalone/openkal/          openkal 兼容性测量
  lint/                        描述符静态检查 check_*
  data/                        数据表（timings、known-red、installed-templates …）
  fixtures/                    成员共享的头文件
tools/ci/                      CI 选择、分片、运行、准备脚本
tools/ci/tests/                这些脚本与 lint 的单测
tools/ci/autoupdate/           更新 bot 的脚本与单测
```

约定写进 `tests/README.md`。`tools/ci/**` 的改动按"共享测试脚本"对待（定时与手动运行时扩为全量），`tools/` 其余仍不选任何成员。

## 4. 影响

- 改名与开放中的 PR 冲突（实施时 6 个开放 PR 中 4 个改了 `tests/`），它们需要 rebase。
- `.agents/docs`、`docs/superpowers` 里的历史记录不改写。
- `main` 没有分支保护和 ruleset，job 改名不影响合入。
- 仓库外没有发现引用这些路径的代码。

## 5. 验收

- 现有全部单测在新位置通过（autoupdate 用固定版本的 updater 源码）。
- 选择脚本对本 PR 的 diff 本地模拟，输出合理。
- 模板数据表与原 48 个步骤一一对应（生成后比对）。
- PR 上 `validate` 全量通过。
