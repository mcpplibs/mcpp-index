# Distribution policy

**English** | [简体中文](../zh/specs/distribution-policy.md)

What this index may hold, where binaries come from, and how a change reaches `main`. The
general rules (`G`) are the same in
[xim-pkgindex](https://github.com/openxlings/xim-pkgindex/blob/main/docs/specs/distribution-policy.md),
which has its own rules (`X`); the rules of this index are `M`. CI, review and the skills
refer to the rules by number.

In one line: **xim publishes binaries; this index holds source or glue, and refers to them.**

## General rules (both indexes)

| # | Rule | Checked by |
|---|---|---|
| G1 | A binary — an executable, a shared or static library, an import library — is distributed by xim only. | `binaries` job here; review in xim |
| G2 | A change that adds or updates a binary states where it comes from, who produced it, the licence that permits redistributing it, and its sha256. | pull request description; review |
| G3 | A binding package here does not carry the same (namespace, name) as the xim package it binds: a lookup by name could not tell them apart. | `lint` job |
| G4 | A reference is written in full: `<namespace>:<name>@<version>`. Older references without a version are left as they are; a change adds none. | `lint` job |
| G5 | When a bare name is answered by several packages, the one with no namespace, or `xim`, takes precedence. There is no field for it. The client does not implement this yet, which is one more reason for G4. | client |
| G6 | A pull request is verified on a pull request in the contributor's fork first, and links it. | pull request comment; review |
| G7 | What is published carries no local path, user name, e-mail address or token. | review |

## Rules of this index

| # | Rule | Checked by |
|---|---|---|
| M1 | Every package has a `namespace`. | `lint` job |
| M2 | A binary a package **links, deploys or runs** comes from xim: not from a downloaded archive, not from `install()` or a build script fetching it. | `binaries` job and its exception list |
| M3 | A library that can be built from source is a source descriptor, with `mcpp_prebuilt` where a prebuilt package exists. One that exists only as a binary is a binding package. | review |
| M4 | `install()` does wiring and small arrangements only, and the pull request says why. | pull request comment; review |
| M5 | `main` requires the check `required`. | branch protection |

## Two ways to refer to a binary (M3)

**It can be built from source.** The descriptor keeps its sources; a version may name a
prebuilt package of the same library ([Prebuilt packages](../prebuilt.md)):

```lua
["1.4"] = { url = { ... }, sha256 = "...", mcpp_prebuilt = "xim:zlib-dev@1.4" },
```

A project takes it with `try-prebuilt`, and builds from source otherwise.

**It exists only as a binary** (a vendor SDK, a Rust library with a C API, an import
library). The package binds the xim payload ([Package types](../package-types.md#j-binding-a-binary-of-xim-compatpdfium--compatslint)):

- each version entry declares its own `deps = { "xim:<name>@<version>" }` and states `min_client = "2026.12.14.1"`
  or newer, the first client that reads an entry's `deps`;
- its own download is the licence of that build;
- `install()` places the payload's directories in the package (links; copies on Windows),
  under the names the `mcpp` block uses;
- the `mcpp` block holds the anchor source and the link declarations.

The consumer changes nothing. `compat.slint`, `compat.pdfium` and `compat.onnxruntime` are
of this form.

A namespaced xim package is named with its namespace: `acme:foo@1.0` in `deps`, and
`mcpp_prebuilt = "acme:foo@1.0"`. Do not write `xim:acme:foo`.

## Binaries in a download (M2)

The rule is about what a package uses. An archive that carries test data, examples or a
tool directory with binaries in it may stay; it is listed. CI reads the first bytes of
every file of each changed descriptor's downloads (ELF, PE, Mach-O, `ar`; a download whose
sha256 the base already states is not read again) and fails on one that is not in [`tools/ci/binary-exceptions.txt`](../../tools/ci/binary-exceptions.txt). The
list has two sections:

- **to migrate**: binaries a package still uses. It only shrinks.
- **unused**: binaries no build of the package reads. An entry states why, and review
  decides.

## Hooks (M4)

`install()` is allowed; keep it simple: linking or copying a payload's directories, a small
directory arrangement, generating a header, a small source patch. It does not download, run
a build system, or edit a vendor's binary (that belongs in the xim recipe). The pull request
states what the hook does and why the descriptor's keys cannot do it.

## The pull request (G6)

The fork's `main` is not touched.

```bash
# once: enable Actions on your fork (a fork has them off)
git fetch upstream main
git switch -c <branch> upstream/main                 # change, commit
git push origin upstream/main:refs/heads/ci-base     # the base to compare against, on the fork
git push -u origin <branch>
gh pr create --repo <you>/mcpp-index --base ci-base --head <branch>
# when it has passed, the same branch, to the index
gh pr create --repo mcpplibs/mcpp-index --base main --head <you>:<branch>
```

- Passed means `required` succeeded and every other job succeeded or was skipped. A failure
  of infrastructure that the change does not touch is listed, with its link and the reason.
- A later push updates both pull requests; update the link and the head SHA in the
  description. After a rebase, push `ci-base` again.
- Close the fork pull request when the index's one is merged.
- Exempt: the update bot, and maintainers whose branch is in this repository. A change that
  starts no job writes `N/A`.
- A fork has its own caches, so its first run is cold.

The description follows [the template](../../.github/pull_request_template.md).

## What CI does

| Job | What |
|---|---|
| `required` | the one check `main` requires: it fails when any job of `validate.yml` failed or was cancelled; a skipped job passes |
| `lint` | among the other lints: `namespace` (M1), a binding's name (G3), full references (G4) |
| `binaries` | the binary check of the changed descriptors (M2) |
| `pr-comment.yml` | one comment on the pull request, updated in place: the binary check, the hook's reason, the fork run (G6). It mentions nobody and checks out nothing of the pull request |

Administrators may merge past the required check, for example when no runner of a system can
be had.
