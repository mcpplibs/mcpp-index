# mcpp-index

[English](README.md) · [简体中文](README.zh-CN.md)

[mcpp](https://github.com/mcpp-community/mcpp) 的默认包索引，
收录 C++ 模块库和从源码构建的第三方 C/C++ 库。

[浏览包](https://mcpplibs.github.io/mcpp-index/) · [快速开始](docs/zh/quick-start.md)

## 使用

```sh
mcpp search <keyword>
mcpp add ftxui@6.1.9
mcpp build
```

使用 `mcpp self config --mirror CN` 切换国内镜像。
最低 mcpp 版本见 [index.toml](index.toml)。

## 维护与贡献

### 维护者

<!-- maintainers-flag-start -->
| 身份 | 权限 | 简介 | 维护者 |
|---|---|---|---|
| 仓库负责人 | `admin` | 契约持有者：规范、CI 与版本下限的最终决策；官方路径人工合并 | [Sunrisepeak](https://github.com/Sunrisepeak "mcpp / d2learn 生态发起人") |
| 核心维护者 | `maintain` | 仓库日常管理与 CI/发版协调，无敏感与破坏性操作 | *(待认领)* |
| 维护者（Committer） | `write` | 模块负责人：包准入 review、approve 与 `/merge`（Tier A） | *(待认领)* |
| 活跃贡献者 | `triage`, `moderate` | issue/PR 分流与议题规范化，无代码权限 | *(待认领)* |
<!-- maintainers-flag-end -->

### 贡献者

<!-- thanks-contributors-flag-start -->
<!-- thanks-contributors-flag-end -->

### 合入策略（分级）

- 三方包与测试（`pkgs/**`、`tests/**`）—— 1 个维护者 approve + CI 全绿即可：
  在 PR 上开启 auto-merge，或评论 `/merge` 由门禁 bot squash 合入。
- 官方基础设施（workflows、`index.toml`、`mcpp.toml`、schema 与治理文档）——
  门禁 bot 拒绝合入；由 owner 人工 review 后主动合并。

角色、权限与认领流程见[治理文档](docs/zh/governance.md)。

### 贡献

参考[包贡献指南](docs/zh/README.md)或
[agent skill](.agents/skills/add-mcpp-index-package/SKILL.md)。
每个包包含 Lua 描述符和消费测试。符合条件的 GitHub 包接入
[自动更新](docs/zh/automatic-updates.md)：每日检查新版本并创建 PR，
保留已有版本，由维护者 review 后合并。

- [包形态与模板](docs/zh/package-types.md)
- [描述符示例](docs/zh/descriptor-examples.md)
- [国内镜像](docs/zh/cn-mirror.md)
- [仓库、schema 与 CI](docs/zh/repository-and-schema.md)
- [openkal 兼容性](docs/zh/openkal-compat.md)
- [治理](docs/zh/governance.md)

## License

包描述符采用 CC0；上游库保留各自的许可证。
