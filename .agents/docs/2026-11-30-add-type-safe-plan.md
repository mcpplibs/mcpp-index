# Add foonathan/type_safe 0.2.4 as compat.type-safe

## Source and shape

- Upstream: <https://github.com/foonathan/type_safe>.
- Version: `0.2.4`, the newest tag observed (`v0.1` through `v0.2.4`).
- License: MIT for type_safe; the bundled `debug_assert.hpp` carries its Zlib
  license notice.
- Shape: Form B, header-only. Upstream's CMake INTERFACE target exposes
  `include/` and links the bundled `external/debug_assert` header. The
  descriptor exports both include roots and uses a trivial anchor TU to
  provide a buildable `type_safe` library target.
- No features: the archive has no optional compiled component. No C++23 module
  wrapper is included; this addition is the compat header package only.

## Download and mirror

- GLOBAL:
  `https://github.com/foonathan/type_safe/archive/refs/tags/v0.2.4.tar.gz`
- SHA-256:
  `a631d03c18c65726b3d1b7d41ac5806e9121367afe10dd2f408a2d75e144b734`
- Two downloads of the GitHub archive matched byte-for-byte and had the same
  digest.
- The descriptor uses the upstream URL directly; no unverified CN mirror is
  declared.

## Automatic updates

The package uses the stable GitHub tag archive with `tag = "v${version}"` and
the corresponding archive URL template. The pinned auto-update test suite
passed, and the repository audit recognized `compat:type-safe` among the
updateable GitHub-direct packages.

## Test member

`tests/examples/type-safe/` is registered in the root workspace. Its consumer
asserts that a `strong_typedef` retains its distinct type and value, and that
`type_safe::optional` handles both present and empty states. Assertions affect
the process exit status.

## Verification

- Pinned mcpp `2026.11.23.1`: `mcpp xpkg parse pkgs/c/compat.type-safe.lua`
  passed; `MCPP_BUILD_CACHE=off bash tests/run_members.sh type-safe` reported
  `test result ok. 1 passed; 0 failed`.
- The package-specific Lua syntax, mirror URL, name, reserved namespace,
  platform parity, duplicate version, and cross-package reference checks
  passed.
- `tests/autoupdate` unit tests passed (30 tests); the pinned updater audit
  reported all 134 updateable GitHub-direct descriptors declared, including
  this package.
- `git diff --check` passed.
