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

用 agent：把下面这段提示词（提示词统一用英文）交给它，它会先了解本仓库，再问你要做什么。

```text
Read https://github.com/mcpplibs/mcpp-index (README.md, docs/README.md and
.agents/skills/add-mcpp-index-package/SKILL.md) to learn what this repository is: the package
index of mcpp, with C++ modules and third-party C/C++ libraries. Then ask me what I want to do:
  1. use a library or package in my project (find it, add it, build it);
  2. add a new library or package to the index, or fix or update an existing one;
  3. understand the project, its documents and how it works.
For 2, follow the skill and verify before you claim anything works. Ask before you change files.
```

## 贡献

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

## License

包描述符采用 CC0；上游库保留各自的许可证。
