# LLVM 23.1.3 source packages: llvm.libcxx, llvm.compiler-rt-builtins, std-freestanding pin

Date: 2026-12-16
Scope: `pkgs/l/llvm.libcxx.lua`, `pkgs/l/llvm.compiler-rt-builtins.lua`,
`pkgs/s/std-freestanding.lua`, and the new workspace member
`tests/examples/llvm-libcxx-patch/` (the project-side #2116 example/acceptance test).
Existing versions stay byte-identical; no index package carries an upstream workaround.

## Source repositories and tags

- `mcpplibs/compiler-rt-builtins` tag `23.1.3` (commit `fbc974a`): every file under
  `builtins/` copied byte for byte from `compiler-rt/lib/builtins` at `llvmorg-23.1.3`
  (394 files: the upstream top-level files and the `aarch64`, `arm`, `i386`, `riscv`,
  `x86_64` directories; CMake-only `CMakeLists.txt`, `addtf3.cpp`, `fp_libc_config.h`
  and the architectures this package does not build are not vendored). 16 existing files
  changed in 23; 47 new arm/aarch64 files were added. Upstream 23 moved
  `arm/addsf3.S` to the Arm/Thumb2 ISA and added `arm/thumb1/addsf3.S`; the five
  M-profile `cfg(arch = ...)` blocks now select `builtins/arm/thumb1/addsf3.S` so the
  same one-list-for-seven-profiles selection keeps assembling on Thumb1 (verified by the
  repo's CI M-profile job).
- `mcpplibs/libcxx` tag `23.1.3` (commit `577323e`): `llvm/libcxx`, `llvm/libcxxabi`
  and the 162-file `llvm/libc` include closure of libc++ 23 copied byte for byte from
  `llvmorg-23.1.3` (`llvm/UPSTREAM-REV` = `llvmorg-23.1.3 0d261d1c...`);
  `generated/__config_site` is the official 23.1.3 payload's configure product,
  `generated/std.cppm` / `std.compat.cppm` were generated from upstream 23.1.3
  `std.cppm.in` / `std.compat.cppm.in` with the 23.1.3 module source lists (validated by
  reproducing the old 22.1.8 generated files byte for byte first). `[package] standard`
  moved to `"c++26"`: upstream libc++ 23 compiles its own sources at C++26 and
  `text_encoding.cpp` fails under `-std=c++23` (measured locally with clang 23.1.3);
  consumers still compile at c++20/c++23.
- GitHub archive sha256: `libcxx-23.1.3.tar.gz` =
  `e65917ecf63e9496312093d39f6bfbfeda923977c0c17c58772b534e79127f83`;
  `compiler-rt-builtins-23.1.3.tar.gz` =
  `88f499ef69f3bf14ac438ff4e49c3a42c4832fa3b92e3c9e9a1e225aa35db020`.
  Both are mirrored under `gitcode.com/mcpp-res/{libcxx,compiler-rt-builtins}` tag
  `23.1.3` with identical bytes (read back and compared).

## Descriptor entries

- `llvm.libcxx@23.1.3` and `llvm.compiler-rt-builtins@23.1.3`: `linux` entries (the
  other platforms are `ref = "linux"`); GLOBAL GitHub tag archive, CN `mcpp-res` mirror.
  No autoupdate block: the source repository is vendored and its tag is the release.
- `std-freestanding`: Windows dependency moved from `xim:libcxx-headers@22.1.8` to
  `@23.1.3` after the D5 verification gate below. `xpm.deps` is per platform, so this
  affects every listed version (0.2.0-0.5.2).
- `tests/examples/compiler-rt-builtins` now names 23.1.3 (its row is `cfg(os =
  "openkal")`, so the runner member stays a plain resolver check).

## D5: std-freestanding against libcxx-headers 23.1.3

All eight listed versions (`0.2.0`, `0.3.0`, `0.3.1`, `0.3.2`, `0.4.0`, `0.5.0`,
`0.5.1`, `0.5.2`) were checked against the 23.1.3 header package and each version's
synthesized `__config_site`:

- headers: `libcxx-headers-23.1.3` layout (include/c++/v1, share/libc++/v1, no
  `__config_site`), i.e. the Windows fallback path;
- config: the exact string table from each tag's `build.mcpp` (identical across all
  tags; threads/filesystem/localization/... off, ABI v1, hardening 2, PSTL serial,
  picolibc 1);
- compiler: clang 23.1.3 (`--target=riscv64-none-elf -march=rv64gc -mabi=lp64d
  -mcmodel=medany -std=c++23 -ffreestanding -fno-exceptions -fno-rtti -nostdinc++
  --no-default-config`), picolibc 1.8.12 target includes, `-x c++-module --precompile`
  of each tag's `src/std_freestanding.cppm`.

Result: all 8/8 precompiled successfully (no diagnostic). libc++ 23's new
`_LIBCPP_LIBC_LLVM_LIBC` is absent from the synthesized config, which evaluates as 0 in
the `#if` uses (and the generated config_site carries it explicitly as 0). The pin is
therefore moved to `xim:libcxx-headers@23.1.3`; `std-freestanding`'s source repository
is unchanged.

## #2116 project-side workaround (documentation + acceptance test)

Upstream fix llvm/llvm-project#219926 (commit `08eb97dea196ec5bc76c231c97e7810bfe86ec4b`)
is on `main` since 2026-08-31 and absent from `release/23.x`; libc++ 23.1.3 still has
the duplicate `using std::remove _LIBCPP_USING_IF_EXISTS;` in
`llvm/libcxx/modules/std/cstdio.inc` beside `using std::remove;` in `std/algorithm.inc`.
Neither index package nor payload is patched; a project using the source package opts in:

```toml
[toolchain]
default = "llvm@23.1.3"

[dependencies]
llvm.libcxx = { version = "23.1.3", patches = ["patches/0001-libcxx-std-cstdio-remove.patch"] }
```

`tests/examples/llvm-libcxx-patch/` is the acceptance test (local run on Linux glibc,
clang 23.1.3, mcpp 2026.12.13.2):

- `src/b.cppm` (`export module B; import std;`) and `src/a.cppm` (`module; #include
  <vector> ... export module A; import B; ... std::remove(...)`) are the two-module
  reproducer from the issue; `tests/patch_import_std.cpp` imports `std` and exercises
  algorithm `std::remove`, the C `std::remove` overload, `std::atomic` and
  `std::unordered_map`.
- Patched (`mcpp test -p llvm-libcxx-patch-tests`): builds and passes — report names
  `c++-abi libc++ (libcxx+p44c79b481b54@23.1.3, graph)`; `mcpp.lock` records the
  variant (`variant = "44c79b..."`) and the patch path + sha256; the cached source
  `23.1.3+p44c79b481b54/.../llvm/libcxx/modules/std/cstdio.inc` has the line removed.
  The generated lock is gitignored (workspace `mcpp.lock`), as elsewhere in this repo.
- Unpatched (same two modules, dependency without `patches`): the build did not finish
  within a 45 s timeout (interrupted with signal 2), matching the upstream hang.
- Observed C overload after the line is removed: `int (*)(const char*) =
  &std::remove` still resolves and `cremove("")` returns non-zero (`-1` locally) through
  `import std` — the overload remains reachable via `algorithm.inc`'s `using
  std::remove;` (and the textual `<cstdio>` declaration); the patch removes the
  duplicate module-interface declaration without losing the C function. The test keeps
  both the algorithm and C overloads plus `std::atomic`/`std::unordered_map` in the
  acceptance program.
- This covers only projects that add `llvm.libcxx@23.1.3` and the patch; payload-only
  users, `xim:libcxx-headers` consumers, openkal and upstream itself are not fixed by it
  (see xim-pkgindex's design record section 5.3). The patch retires when a bundled LLVM
  contains #219926 (24.0.0 or a 23.x backport).

## Verification

- `lua5.4 tests/check_mirror_urls.lua`, `check_xpm_form.lua`,
  `check_platform_version_parity.lua`, `check_duplicate_versions.lua` on the changed
  descriptors pass.
- Local member `mcpp test -p llvm-libcxx-patch-tests` passes (above).
- Compiler-rt-builtins repo CI: M-profile rows pass with the 23.1.3 sources/selection;
  iOS simulator and ok-image rows run on the PR. libcxx repo CI: Linux passes; macOS
  rows re-run after this index publishes compiler-rt-builtins 23.1.3 (its example pin).
- CI: `validate.yml` selective workspace (member), `mirror-cn-reachable`,
  `every-listed-version`, `lint` on the PR.
