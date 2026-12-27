# Prebuilt packages

**English** | [简体中文](zh/prebuilt.md)

A version of a package of this index may name a **prebuilt package**: the same library, already compiled, published in
the xim index.

```lua
["1.4"] = {
    url    = { ... },
    sha256 = "...",
    mcpp_prebuilt = "xim:zlib-dev@1.4",
},
```

The reference names the xim package in full. One with a namespace of its own is written with it
(`mcpp_prebuilt = "acme:zlib-dev@1.4"`), not as `xim:acme:zlib-dev`
([distribution policy](specs/distribution-policy.md)).

A library that exists only as a binary has no sources to fall back to: it is a binding package instead
([Package types, J](package-types.md#j-binding-a-binary-of-xim-compatpdfium--compatslint)).

A project that writes `try-prebuilt = true` on a dependency (mcpp SPEC-004 §21) then links the published library where
it serves the build, and compiles the source where it does not, with the reason in the build output. A project that
does not write it, and an mcpp that does not know the key, build from source as before. The rules that decide are the
engine's (mcpp SPEC-014 §4.11); this index states nothing of them a second time. Using a line needs mcpp 2026.12.26.1
or later; the index's floor of mcpp is not raised for it.

The line of a package mirrored from `mcpplibs/mwrap` (`pkgs/mwrap-compat/`) is made in mwrap, in
`mcpp/index/pkgs/compat/`; `tools/compat_index.py sync` brings it here.

## What holds a line

CI checks each line of a changed descriptor, and every line weekly (job `prebuilt`, `tools/ci/check_prebuilt.py`):

- the xim index has the referenced version for each system whose entry states the line;
- on Linux x86_64 and aarch64, macOS and Windows, a project that asks `try-prebuilt` is given the package: mcpp fetches
  the archive by its digest, checks the package's record (`[distribution]`: source and source digest, features,
  dependencies) and picks a leg, and `mcpp why features` reports it. Nothing is compiled.

A line whose version the xim index does not list yet is refused, with the command that makes and submits the package.

## Making, trying and submitting a package

The workflow `.github/workflows/prebuilt.yml`, started by hand:

```bash
gh workflow run prebuilt.yml -R mcpplibs/mcpp-index -f package=compat.zlib@1.4
```

| Input | Meaning | Without an answer |
|---|---|---|
| `package` | `<namespace>.<name>@<version>` of this index | required |
| `as` | its name in the xim index | the library's name, `-dev` where another package holds it |
| `features` | features it is made with beside its defaults, those its dependents ask for: `upb` | none |
| `member` | the test member that uses it | the one named after it, else the first that asks for no feature it lacks |
| `systems` | systems to make it for | `linux-x86_64 linux-aarch64 macos-aarch64 windows-x86_64 windows-aarch64` |
| `native` | a library of each system | yes |
| `images` | openkal images, built once on Linux | yes |
| `made_with` | toolchains the libraries are made with, for one whose modules a later one alone compiles: `linux-x86_64=gcc@16.1.0,llvm@20.1.7`, a word for each system meant | the lowest of each C++ library; a library of C takes the first alone |
| `toolchains` | consumer toolchains, written alike | of each C++ library, the oldest and the newest a leg allows |
| `xim_ref` | branch of `openxlings/xim-pkgindex` the run reads, where a pull request holds the entries of the dependencies | its main branch |
| `revision` | `N` for a version published before and made again | none |
| `mcpp_version` | a release, or `run:<number>` for a candidate | the pinned one |
| `publish` | upload the archives to `xlings-res` | no |

The run makes the package as the branch it is started on describes it, in an mcpp home of its own that reads that branch
and the xim index as its indices. It packs each system's library on that system and merges it with the images, so that
one archive for a system and an architecture holds both. A leg serves the C++ library it was made with and the later
versions of it, so each library is made with its lowest toolchain. The package's own test member then builds and runs
with `try-prebuilt` against each archive, and fails unless the build takes the package: mcpp fetches it by the entry the
package will have, which the run adds to its copy of the xim index. The result is the archives, the entry `mcpp emit
xpkg --package` writes for xim-pkgindex, the line for this index as a patch, and a summary of them.

To submit:

1. Run with `publish`: the archives go to `xlings-res/<name>` on GitHub and GitCode with a `.sha256` beside each, one
   release a version; an asset already published is compared and never replaced. The repositories of a new name
   are made before, by xim-pkgindex's `mirror-provision` workflow, the one lane that may create them.
2. Open a pull request to `openxlings/xim-pkgindex` with the entry.
3. After it is merged, open a pull request here (or in mwrap, for a mirrored package) with the line. CI asks mcpp for
   the package on each system.

A package with dependencies is made after them, in the order of the graph (for `grpc.grpc`: abseil, c-ares, re2,
openssl, and protobuf with the feature `upb` first), on a branch with their lines in place and, until their entries are
merged, with `xim_ref` naming the branch that holds them: one pull request in each index then holds the whole graph. The
entry lists in `deps` the dependencies whose version names a prebuilt package; the others are named by the run, and a
build without mcpp has to provide them.

## The toolchains the packages are made with

A leg serves the versions it was made with and the later ones, never the earlier ones (mcpp's
[docs/12](https://github.com/mcpp-community/mcpp/blob/main/docs/12-binary-distribution.md) states each range and what
it follows from). The packages of this index are therefore made with the earliest toolchain that serves:

| System | Made with | A build that takes them has |
|---|---|---|
| Linux x86_64 | GCC 15.1.0; LLVM 20.1.7 | libstdc++ 15 or libc++ 20, or later |
| Linux aarch64 | LLVM 23.1.3 | libc++ 23 or later |
| macOS arm64 | LLVM 20.1.7 | libc++ 20 or later, macOS 14.0 or later |
| Windows x86_64 | Clang 23.1.3 over Visual Studio 2022 | the MSVC toolset 14.44 or later, `/MD` |
| Windows arm64 | Visual Studio 2026, `cl.exe` 19.52 | `cl.exe` 19.52 or later, `/MD` |

`MADE_WITH` in `tools/ci/try_prebuilt.py` holds these versions; `made_with` states others for one package. A library
of C asks for no C++ library, so its package serves each of them.

- **A library whose modules a later compiler alone compiles** states that compiler. The interfaces of `grpc.grpc` and
  `opencv.opencv` expose names with internal linkage of the headers they wrap, which GCC 15 refuses; GCC 16.1.0 makes
  their libstdc++ leg, which asks for libstdc++ 16.
- **glibc** follows from the library: 2.38 for most, 2.34 for sqlite3 and SQLiteCpp, 2.17 or earlier for zlib. 2.38
  comes from the headers of the glibc the index's toolchains compile over. Their libstdc++ asks for it too, and their
  libc++ for 2.34. `sysroot` of the workflow states an older one, `xim:glibc@2.34`, for a library of C or of C++ over
  libc++ that is made by LLVM.
- **Linux aarch64** has no GCC leg: the GCC mcpp uses there is one of musl. **Windows arm64** is made by `cl.exe`,
  the compiler mcpp takes there by default. `compat.ffmpeg` and `opencv.opencv` are made by Clang: it assembles their
  NEON code, which `cl.exe` does not take, for the same ABI. A program that imports `std` and builds with Clang there
  needs mcpp 2026.12.27.1 or later.

A package outside this index does well to take the same versions: a project then takes both with one toolchain.
Nothing refuses others; the package states what it was made with, and mcpp decides by that.

## What an interface needs to be told

Images serve programs of Linux, macOS and Windows through an interface that `mcpp pack` makes from the library's headers
or modules (mcpp SPEC-014 §6.1). A library of modules needs no statement. What the headers of a C library do not say
stands in the descriptor, in the block of the platform that reads it (`compat.sqlite3`):

```lua
openkal = {
    metadata = { interface = {
        headers = { "sqlite3.h" },          -- what a program includes
        words   = { sqlite3_config = 3 },   -- the words after the fixed parameters of a variadic function
        absent  = { "sqlite3_win32_*" },    -- declared there and not defined by this build
    } },
},
```

A build for openkal reads the `openkal` block in place of the `linux` one. A descriptor whose `linux` block gives that
build something repeats it in the new block; `mcpp xpkg parse` names what is left out.

## When a dependency changes

A package records the versions of its dependencies it was made with. A build with another version of a dependency that
compiles C++, or an older version of a dependency that compiles only C, does not take the package and builds from
source (the build output says which). After a change of the version of such a dependency in this index, make the
dependents again: run the workflow with `revision` set to the next number, publish, and add `revision = <N>` to the
entry of the version in xim-pkgindex. The line here does not change.

The same holds after a change of the source archive or of the descriptor's features for a published version: the record
states the source digest and the features.

## Withdrawing a package

Remove the line. Projects that asked `try-prebuilt` then build from source. The xim entry and the archives stay:
a published asset is never replaced or removed, and a client with a cached index still holds its digest. A defective
package is fixed by making a new revision, not by changing an asset.
