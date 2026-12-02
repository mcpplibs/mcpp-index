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
| Role | Permissions | About | Maintainers |
|---|---|---|---|
| Repository owner | `admin` | Holds the contract — spec, CI and version-floor decisions; merges official paths by hand | [Sunrisepeak](https://github.com/Sunrisepeak "Initiator of the mcpp / d2learn ecosystem") |
| Core maintainer | `maintain` | Day-to-day repo management and CI/release coordination — no sensitive or destructive actions | *(open for adoption)* |
| Committer | `write` | Module owners — package review, approvals and /merge (Tier A) | *(open for adoption)* |
| Active contributor | `triage`, `moderate` | Issue/PR triage and moderation — no code access | *(open for adoption)* |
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

Roles, permissions and the claiming process live in the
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
