# Add akj7.result 1.5.0

## Source and shape

- Upstream: <https://github.com/AKJ7/result>.
- Version: `1.5.0` (tag `v1.5.0`, the latest).
- License: MIT.
- Shape: Form A (mcpp-native library). The tag tarball carries
  `result-1.5.0/mcpp.toml`; that manifest is the build. It declares:
  - `[lib] path = "modules/result.cppm"`: the module `result`;
  - `include_dirs = ["include"]`: the headers, exported, so a consumer can
    `#include <result/macros.hpp>` after the import (macros cannot be exported);
  - `standard = "c++20"`. mcpp builds the graph at the root package's
    standard, so the module follows the consumer: under C++23 it also exports
    `from_expected` and the `std::expected` conversions.
- No features and no dependencies: the library is header-only. GoogleTest
  (`compat.gtest`) is a dev-dependency of the upstream's own tests and is not
  fetched by consumers.
- Identity: namespace `akj7`, name `result`, so consumers write
  `akj7.result = "1.5.0"` (a bare `result` would mean `mcpplibs.result`).

## Download and mirror

- GLOBAL: `https://github.com/AKJ7/result/archive/refs/tags/v1.5.0.tar.gz`
  (the GitHub tag archive; the tarball root is `result-1.5.0/`).
- SHA-256: `21b1da29bf547a9cfbc755d86db6f833042ef8c20cb0f580569c690d839bc037`,
  computed on two separate downloads, identical.
- No `mcpp-res` access, so the descriptor uses the plain-string upstream URL
  fallback. No CN mirror is invented; a maintainer can add a byte-identical
  GitCode release later.

## Features

None: the library has no optional components, so there is nothing to gate.

## Automatic updates

Eligible: public GitHub tags, a stable tag-archive URL, and a recipe that does
not change per version (the manifest travels in the tarball). Declared as
`tag = "v${version}"` (upstream tags carry a `v`; the xpm key is bare) with the
tag-archive URL template. `ci.py audit` passes and `xpkgindex_update inspect`
reads the declaration as `akj7:result`. `v1.5.0` is the newest upstream tag, so
there is no candidate today.

## Test member

`tests/members/result-module` consumes `akj7.result` 1.5.0 through
`[indices] akj7 = { path = "../../.." }`, imports `result`, includes
`<result/macros.hpp>`, and asserts `Ok`/`Err`, `map`/`and_then`/`unwrap_or`,
`RESULT_TRY_ASSIGN` early return, `co_await` on `Option`, and the
`std::expected` round trip (`to_expected` / `from_expected`, under
`__cpp_lib_expected`). It exits non-zero on any failed check.

## Verification (mcpp 2026.12.24.1, the CI pin, Linux x86_64, gcc 16.2.0)

- `bash tools/ci/run_members.sh result-module` in a fresh `MCPP_HOME`:
  `test result ok. 1 passed; 0 failed`. The member builds at `-std=c++23`, so
  the `std::expected` block runs.
- Negative check: a deliberately wrong assertion makes the member fail
  (`FAIL (exit 1)`); reverted.
- `mcpp xpkg parse pkgs/a/akj7.result.lua`: `form A`, 1.5.0 on all three
  platforms, `parse OK`.
- The `validate.yml` Lua lints over `pkgs/*/*.lua` and
  `check_compat_layout.py`: pass.
- `install_every_version.py --base origin/main`: `akj7.result@1.5.0: ok`.
- macOS and Windows: not run locally; left to the native CI jobs.
