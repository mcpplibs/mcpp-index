# mcpp-index

[English](README.md) · [简体中文](README.zh-CN.md)

The default package index for [mcpp](https://github.com/mcpp-community/mcpp):
C++ modules and third-party C/C++ libraries built from source.

[Browse packages](https://mcpplibs.github.io/mcpp-index/) · [Quick start](docs/quick-start.md)

## Usage

```sh
mcpp search <keyword>
mcpp add ftxui@6.1.9
mcpp build
```

Use `mcpp self config --mirror CN` to select the CN mirror.
The minimum supported mcpp version is recorded in [index.toml](index.toml).

With an agent: paste this, and it learns the repository and asks what you need.

```text
Read https://github.com/mcpplibs/mcpp-index (README.md, docs/README.md and
.agents/skills/add-mcpp-index-package/SKILL.md) to learn what this repository is: the package
index of mcpp, with C++ modules and third-party C/C++ libraries. Then ask me what I want to do:
  1. use a library or package in my project (find it, add it, build it);
  2. add a new library or package to the index, or fix or update an existing one;
  3. understand the project, its documents and how it works.
For 2, follow the skill and verify before you claim anything works. Ask before you change files.
```

## Contributing

Follow the [package contribution guide](docs/README.md) or the
[agent skill](.agents/skills/add-mcpp-index-package/SKILL.md).
Each package has a Lua descriptor and a consumer test. Eligible GitHub packages
use [automatic updates](docs/automatic-updates.md): daily checks open version PRs
for review while preserving existing versions.

- [Package types and templates](docs/package-types.md)
- [Descriptor examples](docs/descriptor-examples.md)
- [CN mirrors](docs/cn-mirror.md)
- [Repository, schema and CI](docs/repository-and-schema.md)
- [openkal compatibility](docs/openkal-compat.md)

## License

Package descriptors are CC0. Upstream libraries retain their own licenses.
