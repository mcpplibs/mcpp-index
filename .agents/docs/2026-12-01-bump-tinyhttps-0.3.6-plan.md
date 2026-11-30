# Design doc: bump `mcpplibs.tinyhttps` to 0.3.6

Date: 2026-12-01

Follow-up to `.agents/docs/exec-plan-0.3.5.md` in `mcpplibs/tinyhttps` (the 0.3.5 release and
its index entry, mcpplibs/mcpp-index#517). Upstream published `0.3.6` ([#27](https://github.com/mcpplibs/tinyhttps/pull/27),
the release commit for [#26](https://github.com/mcpplibs/tinyhttps/pull/26)); this adds `0.3.6` to
`pkgs/t/tinyhttps.lua` on the three platforms and moves the consumer to it.

## Source and versions

| | `0.3.6` |
|---|---|
| Upstream | `https://github.com/mcpplibs/tinyhttps` |
| Tag | `0.3.6` (annotated, commit `9b57ebe`) |
| Tarball | `archive/refs/tags/0.3.6.tar.gz` |
| sha256 (checked twice, and against the mirror's download) | `174b4347c8fc17ad42161e7b468a7995bfe7339d7baa10fdac58ab7ac9bd3ba4` |
| Wrap dir | `tinyhttps-0.3.6/` (GitHub names it after the tag object) |
| CN mirror | `https://gitcode.com/mcpp-res/tinyhttps/releases/download/0.3.6/tinyhttps-0.3.6.tar.gz` — the same tarball uploaded, same sha256 |
| License | Apache-2.0 (unchanged) |

## What changed upstream

`0.3.5` -> `0.3.6`: `Socket::platform_init()` (`WSAStartup`) existed and was never called, so on
Windows every request ended in `statusCode = 0`, `statusText = "Connection failed"`, with nothing
saying why.

- `Socket::ensure_platform_started()` runs once per process at the top of `Socket::connect`, before
  the first `socket()` or `getaddrinfo()`; `Socket::platform_started()` says whether it ran.
- `platform_init()` is unchanged and still public; `platform_cleanup()` as before.
- The module interface is `mcpplibs.tinyhttps` as before (Form A: the tarball's own `mcpp.toml`).

A patch release: a dependency written as `tinyhttps = "^0.3.1"` resolves to it, and the one change in
behaviour — every request on Windows working — is the end of a total failure, not a new mode.

## Descriptor and workspace changes

- `pkgs/t/tinyhttps.lua`: added `["0.3.6"]` to `xpm.linux`, `xpm.macosx` and `xpm.windows`
  (GLOBAL + CN table, one sha256), every earlier entry kept as it was.
- `tests/examples/tinyhttps/mcpp.toml`: `tinyhttps = "0.3.6"`.
- `tests/examples/tinyhttps/tests/api.cpp`: a 0.3.6 check, read before any request in the
  program (the sends below it start Winsock too): `platform_started()` is false, then true after
  `ensure_platform_started()`, called twice to show it is idempotent.

## Verification

- `mcpp xpkg parse pkgs/t/tinyhttps.lua` -> `parse OK`, `0.3.6` on the three platforms.
- The mirror asset was downloaded back from gitcode and hashed: `174b4347…bd3ba4`, the same as
  the GitHub archive.
- Upstream's own CI for the release commit (mcpplibs/tinyhttps#27): 10/10, gcc and llvm on Linux,
  macOS and Windows, plus the OpenKal images; `tests/test_winsock_start.cpp` is the first socket of
  its process and checks the flag both ways.
- Not run locally: `tests/run_members.sh tinyhttps` on this machine stopped at syncing the index
  from GitHub (the host's route to it resets), so the consumer's build and run on the three
  platforms is this PR's `workspace (linux|macos|windows)` jobs.

Authorship: ai-and-human
