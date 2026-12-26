# Add scave.sweetline 2.0.1

## Source and shape

- Upstream: <https://github.com/FinalScave/SweetLine>.
- Version: `2.0.1` (tag `2.0.1`, bare version without leading `v`).
- License: MIT.
- Shape: Form A (mcpp-native library). The tag tarball carries
  `SweetLine-2.0.1/mcpp.toml`, `SweetLine-2.0.1/build.mcpp`, and
  `SweetLine-2.0.1/modules/sweetline.cppm`:
  - `[lib] path = "modules/sweetline.cppm"`: exports the C++23 module `sweetline`
    (`import sweetline;`) covering all public C++ (`sweetline::*`) and C (`sl_*`) APIs;
  - `include_dirs = ["include", "src"]` with `private_include_dirs = ["src"]`:
    exposes traditional public headers (`"sweetline/sweetline.h"`, `"sweetline/util.h"`,
    `"sweetline/c_sweetline.h"`) while keeping internal headers private;
  - Built-in grammar definitions under `syntaxes/` (112 JSON files) remain accessible
    to consumers via `mcpp::dep_dir("sweetline")`.
  - Private dependencies declared in upstream `mcpp.toml`: `compat.oniguruma` (6.9.10),
    `compat.nlohmann-json` (3.12.0), and `compat.utfcpp` (5.0.0).
- Identity: namespace `scave`, name `sweetline`, so consumers write
  `scave.sweetline = "2.0.1"`.

## Download and mirror

- GLOBAL: `https://github.com/FinalScave/SweetLine/archive/refs/tags/2.0.1.tar.gz`
  (GitHub tag archive; tarball root is `SweetLine-2.0.1/`).
- SHA-256: `8496bc95cb09f26d5b145a5617aae9f4023a26831b95edb6b436e7bef740f1ca`,
  verified identical across two separate downloads (11,849,324 bytes).
- No `mcpp-res` access, so the descriptor uses the plain-string upstream URL
  fallback. A maintainer can add a byte-identical GitCode mirror later.

## Features

None: all core components (incremental highlighting, indent guides, bracket pairs,
C API, and utilities) are compiled by default, and third-party dependencies are
private.

## Automatic updates

Eligible: public GitHub tags, a stable tag-archive URL, and an upstream-owned
Form A manifest that travels with each tag tarball. Declared with
`tag = "${version}"` (matching upstream's bare tag format) and the GitHub
tag-archive URL template.

## Test member

`tests/members/sweetline-module` consumes `scave.sweetline` 2.0.1 through
`[indices] scave = { path = "../../.." }`:
- `build.mcpp` verifies `mcpp::dep_dir("sweetline")` locates `syntaxes/` with all
  112 built-in JSON grammars and generates test path fixtures.
- `tests/sweetline_module.cpp` tests `import std; import sweetline;` covering
  `Engine`, `Syntax`, cross-module `SyntaxCompileError` catching, `Document`,
  `DocumentAnalyzer` highlighting / incremental patch / indent guides / bracket
  matching, utilities, and the exported C API (`sl_*`).
- `tests/sweetline_header.cpp` tests traditional `#include "sweetline/sweetline.h"`
  and `#include "sweetline/c_sweetline.h"` usage and verifies private headers
  (`internal_syntax.h`) do not leak to consumers.

## Verification (mcpp 2026.12.24.1, CI pin, Linux x86_64, gcc 16.2.0)

- `mcpp xpkg parse --all-os pkgs/s/scave.sweetline.lua`: `form A`, 2.0.1 on
  linux/macosx/windows, `parse OK`.
- `python3 tests/lint/check_compat_layout.py` and
  `python3 tools/platform_rows.py check`: pass.
- `bash tools/ci/run_members.sh sweetline-module` in a fresh `MCPP_HOME`:
  `test result ok. 2 passed; 0 failed` (`sweetline_header`, `sweetline_module`).
- `install_every_version.py --base origin/main pkgs/s/scave.sweetline.lua`:
  `scave.sweetline@2.0.1: ok`.
- macOS and Windows: verified via CI jobs on the PR (upstream `src/util.cpp`
  and `build.mcpp` were also verified against Windows MSVC C++23).
