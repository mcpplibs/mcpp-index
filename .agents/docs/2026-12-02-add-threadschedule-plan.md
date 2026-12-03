# ThreadSchedule 4.1.0

ThreadSchedule ships a native mcpp manifest in its source archive. The Form A
entry `katze719.threadschedule` points to that manifest and uses the release
asset produced by `mcpp publish`. The same archive serves all three platform
blocks. The entry uses a single GitHub URL because a GitCode mirror has not
been configured.

The default package exposes the headers. The `modules` feature exposes the
experimental `threadschedule` module, and the `runtime` feature links the
optional shared registry. The index workspace member exercises the C++23
module with `import std` and a move-only task on Linux with GCC 16.2.0. That
configuration is covered by upstream CI. The upstream header build covers
Windows as well.

The updater derives later archive URLs from upstream GitHub tags. The tagged
source tree contains the same manifest, module, headers and runtime sources as
the published package.

Validation used the index's pinned mcpp 2026.11.23.1. The released archive
matched the SHA-256 in the descriptor and the workspace consumer downloaded,
compiled and ran it successfully. The descriptor passed `mcpp xpkg parse`
and the index identity, platform parity, mirror and duplicate-version checks.
