# `llvm.dev` and `llvm.libclang` on macOS arm64

Date: 2026-12-18
Scope: `pkgs/l/llvm.dev.lua`, `pkgs/l/llvm.libclang.lua`, `docs/llvm-dev.md`,
`docs/zh/llvm-dev.md`, and the members `tests/examples/llvm-dev/`,
`tests/examples/llvm-libclang/`, `tests/examples/llvm-libclang-cmake/`.
Follows `2026-12-16-add-llvm-dev-support-packages.md`. Windows is not in this
change: the Windows kit is not published, and the descriptors carry no Windows
entry.

## What changed

- **Descriptors.** `xpm.macosx = { ref = "linux" }` in both: the version
  (`23.1.3`, `latest`), the anchor and the build-only `xim:llvm-dev@23.1.3`
  are the same on both platforms, so `tests/check_xpm_form.lua` rule 2 asks for
  a reference. xim resolves the macOS arm64 payload of `xim:llvm-dev@23.1.3`
  (published by xim-pkgindex with the macOS kit: shared `libLLVM.23.1.dylib`,
  `libclang-cpp.23.1.dylib`, `libclang.dylib`, install names `@rpath/<name>`,
  tools with `@loader_path/../lib`, Apple Clang and Xcode's libc++, deployment
  target 14.0, RTTI on, plugins on, targets X86;AMDGPU;SPIRV).
- **Hooks.** One contract table per platform (`CONTRACT`): the files the xim kit
  must hold, the library names the farm takes from `lib/`, the library the farm
  must hold afterwards, and the `requires` line. The platform is
  `pkginfo.platform()` with `os.host()` as the fallback; any other platform
  (Windows) stops with a message naming it. The farm is made with libxpkg
  `fs.list` / `fs.symlink` / `fs.mkdir`: no `ln`, no `find`, no `io.popen`.
  On Linux the farm is the same set of symlinks to the same targets as before
  (the old `find -name 'libLLVM.so*'` / `'libLLVM-*.so*'` / `'libclang-cpp.so*'`
  / `'libclang.so*'` become the same name tests in Lua), and the generated
  `mcpp.toml` differs in no byte: only the `requires` value comes from the
  table.
- **macOS manifest.** `requires = ["mcpp:c++-abi=libc++", "mcpp:c-abi=libSystem"]`;
  the same `-L<farm>/lib -lLLVM` / `-lclang-cpp` link flags, the same
  `runtime_search_dirs` and `link_library_dirs` at the farm lib, the same
  `mcpp = ">=2026.12.6.1"` floor (no key is new).
- **Sheets and docs.** The skill sheets, the descriptor headers and
  `docs/llvm-dev.md` / `docs/zh/llvm-dev.md` state Linux x86_64/aarch64 and
  macOS arm64, the per-platform ABI table, the library names of each platform,
  and that a Windows kit is not published. The `llvm.dev` / `llvm.libclang`
  decision sheet is unchanged.
- **Members.** `[toolchain] macos = "llvm@23.1.3"`; the dependency and the
  plugin target are on `cfg(any(os = "linux", os = "macos"))`. `clang_api.cpp`
  finds the loaded `libclang-cpp` by `dladdr` on Linux and by the dyld image
  list on macOS, the executable by `/proc/self/exe` or `_NSGetExecutablePath`,
  and the plugin beside it by its suffix (`.so` or `.dylib`); `llvm_api.cpp`,
  the plugin source and `cmake_probe.cpp` compile on both. `build.mcpp` of the
  CMake lane runs on `linux` and `macos`.

## Verification

- Linux x86_64, isolated `MCPP_HOME`: the three members, the descriptor lints
  of `validate.yml` (`check_xpm_form`, `check_mirror_urls`,
  `check_package_name`, `check_reserved_namespace`, `check_mplugin_layout`,
  `check_cross_package_refs`, `check_platform_version_parity`,
  `check_duplicate_versions`, `check_mwrap_repo_identity`,
  `check_capability_providers`, `tools/platform_rows.py check`) and
  `mcpp xpkg parse --all-os`.
- macOS: not run on a machine of ours. The `workspace (macos ...)` legs of
  `validate.yml` are the first run of the macOS install hook, the three members
  and the Mach-O plugin load; the xim index those legs read must already carry
  the macOS asset of `xim:llvm-dev@23.1.3`.

## Open

- The Windows kit and its entries come with a later change.
- Whether `deps-cmake` keeps the CMake subproject on mcpp's `llvm@23.1.3`
  toolset on macOS is measured by the macOS leg, not assumed.
