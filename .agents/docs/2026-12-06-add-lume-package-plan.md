# weiwei201906.lume 0.1.6

Lume is a library-only C++23 widget/layout/render framework. The v0.1.6
release archive contains the native `mcpp.toml`, the Linux OpenGL install tree
under `thirdparty/_install`, and the Taitank sources under `thirdparty/taitank`.
The descriptor is Form A and only names the archive, its SHA-256, the
`weiwei201906` namespace, and the `v<version>` autoupdate pattern.

This release adds the per-root `WidgetTree`, a thin Stateless/Stateful widget
layer, fluent `Widget::Options`/`Build()` factories, build-before-sample frame
ordering, idempotent setters, and the safety/testing fixes from issues #19-#38.

A clean Linux consumer builds `import lume` without external environment: the
bundled native tree supplies headers and archives. Windows and macOS consumers
still need their own native tree; the index consumer test imports Lume only on
Linux and compiles an empty program elsewhere. Windows is covered by the Lume
Windows CI job with the mcpp MinGW GCC toolchain.

Validation: `mcpp xpkg parse --all-os` reports Form A and parses OK; the
descriptor SHA-256 matches the release asset. Lume CI and CD preflight run
`scripts/check-package.sh`, `scripts/check-version.sh`, format, ASCII, tidy,
tests, and benchmarks before publishing.
