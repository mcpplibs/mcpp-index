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

## Maintenance & Contribution

### Maintainers

<!-- maintainers-flag-start -->
| Responsibility | Scope | Maintainers | About | Merge tier |
|---|---|---|---|---|
| Specification & CI: workflows, index.toml, mcpp.toml, schema and governance docs | `.github/workflows/**` `.github/CODEOWNERS` `.github/MAINTAINERS.yml` `index.toml` `mcpp.toml` `docs/repository-and-schema.md` `docs/governance.md` | [Sunrisepeak](https://github.com/Sunrisepeak "Initiator of the mcpp / d2learn ecosystem") | The contract every client and package depends on. Changes are reviewed and merged by hand; see docs/governance.md for why bots never merge these. | manual — bots never merge |
| Package descriptors and consumer tests (compat.*, mwrap, module packages) | `pkgs/**` `tests/**` | *(open for adoption)* | Open for adoption — claim a package family or directory slice by PR; the gate merges a PR once one maintainer approval plus green CI are in. | `/merge` after 1 approval + green CI |
<!-- maintainers-flag-end -->

### Contributors

<!-- thanks-contributors-flag-start -->
<!-- thanks-contributors-flag-end -->

### Merge tiers

- Packages and tests (`pkgs/**`, `tests/**`) — one maintainer approval plus
  green CI is enough: enable auto-merge on the PR, or comment `/merge` and the
  gate bot squash-merges it.
- Official infrastructure (workflows, `index.toml`, `mcpp.toml`, schema and
  governance docs) — the gate bot refuses to merge these; an owner reviews and
  merges by hand.

Roles, responsibility domains and the claiming process live in the
[governance guide](docs/governance.md).

### Contribute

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
- [Governance](docs/governance.md)

## License

Package descriptors are CC0. Upstream libraries retain their own licenses.
