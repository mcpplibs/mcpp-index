# Add `skl.cmdly` to the index

Date: 2026-12-13

## Shape

Form A (external module repository). The fork `Sukanle/cmdly` is already an
mcpp workspace: the library member `packages/cmdly` declares the public module
`skl.cmdly` in its own `mcpp.toml`, and the other members are examples and the
test suite. A tagged release carries the whole workspace, and the descriptor
points at the member:

```lua
mcpp = "*/packages/cmdly/mcpp.toml",
```

The library needs nothing an inline descriptor could not express, but keeping
the workspace in the archive lets the tag be built exactly as the repository is
tested. There are no runtime dependencies: formatting uses the C++23 standard
library (`std::format`, `std::println`) and the only dependency,
`mcpplibs.mtest`, is a dev-dependency of the library's own test member.

## Identity

`namespace = "skl"`, `name = "cmdly"`.

- The modules are exported as `skl.cmdly` and every type lives in
  `skl::cmdly`, so the import prefix is `skl`.
- `name` is the project name as a single atomic segment; the repository is
  `Sukanle/cmdly`.
- The upstream manifest was renamed in 2.0.0 from `cmdly.cmdly` to
  `skl.cmdly`; mcpp compares the archive's `[package] name` against the
  dependency key at prepare time, so the rename is a prerequisite of this
  entry, not a follow-up.

One entry, not several: the examples and tests members expose no API of their
own.

## Platforms

Linux, macOS and Windows share the same source archive (`ref = "linux"`). The
library has a POSIX terminal backend and a Win32 one behind `#ifdef _WIN32`;
CI builds and tests it natively on Linux and Windows, and the module graph
cross-compiles for `x86_64-windows-gnu`.

## Autoupdate

```lua
tag = "v${version}"
url = "https://github.com/Sukanle/cmdly/releases/download/${tag}/cmdly-v${version}.tar.gz"
```

Every version is a GitHub release asset whose name repeats the project, so the
template names both the tag and the asset.

## Consumer member

`tests/examples/cmdly-module` depends on `skl.cmdly = "2.0.0"` with
`[indices] skl = { path = "../../.." }`, imports only `skl.cmdly` and asserts:

- key constants and `Key::Ctrl`;
- the decoder's `Insert` mapping from the escape sequence;
- `MemoryHistory` navigation and `std::expected` from `save()`;
- `Completion::search` and its longest common prefix;
- the `std::formatter` specialisations for `Key` and `TextStyle`.

No terminal is created, so the member runs headless on every runner.

## 2.0.1

2.0.0 used `std::move_only_function` for listener callbacks and the line
suggestion provider. The index's Linux/LLVM shard builds with libc++, which
does not implement P0288, so the module failed there. 2.0.1 uses
`std::function`; 2.0.0's tag and asset stay untouched.

## Local validation

- `mcpp xpkg parse pkgs/s/skl.cmdly.lua --all-os`
- `lua tests/check_package_name.lua`, `check_mirror_urls.lua`,
  `check_xpm_form.lua`, `check_reserved_namespace.lua`
- archive served over `http://127.0.0.1:8765`, `bash tests/run_members.sh
  cmdly-module` with the same mcpp as CI
- release URL and sha256 substituted afterwards; the release asset is built
  with `git archive --prefix=cmdly-v2.0.0/`
