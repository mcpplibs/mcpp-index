# Add `compat.fcitx5` 5.1.12

## Shape

- Descriptor: `pkgs/compat/fcitx5.lua` (Form E/F source-built shared library, `libFcitx5Utils.so.2`).
- Upstream: `https://github.com/fcitx/fcitx5` tag `5.1.12` (`LGPL-2.1-or-later`).
- SHA-256: `04fabc12cb8702f06aeb1399f30d41dd9c17a997ccac9a53352ba21a8aef16e7` (verified across two independent downloads).
- Mirror: plain upstream GitHub URL (no `mcpp-res` write access).
- Autoupdate: `extensions.autoupdate` with `tag = "${version}"`.
- Platform: Linux-only (`xpm.linux`); consumer `tests/members/fcitx5` gates the dependency under `cfg(linux)` and compiles a no-op `main()` elsewhere.

## Build Notes

- `install()` moves the extracted tree into `pkginfo.install_dir()` (so source/include paths are `src/lib/...`) and patches `src/lib/fcitx-utils/log.cpp` to use `localtime_r()` under `#if FMT_VERSION >= 120000` (since `compat.fmt` `12.2.1` removed `fmt::localtime()`). It also inserts `#include <time.h>` into `eventloopinterface.h`, which names `clockid_t` without declaring it; libstdc++ leaks the typedef, libc++ does not.
- Generates `config.h`, `fcitx-utils/fcitxutils_export.h`, and `fcitx-config/fcitxconfig_export.h` under `mcpp_generated/include/`.
- Selects explicit non-DBus/non-libuv/non-systemd `fcitx-utils` sources (23 units, `event_none.cpp`).
- Dependency: `compat.fmt = "12.2.1"`.

## Feature Assessment

- `config` (off by default): adds the 5 non-DBus `fcitx-config` sources (`rawconfig.cpp`, `option.cpp`, `configuration.cpp`, `marshallfunction.cpp`, `iniparser.cpp`), bringing the target from 23 to 28 units.
- Negative verification confirmed: compiling a consumer referencing `fcitx::RawConfig` without `features = ["config"]` fails at link time with undefined references to `fcitx::RawConfig::*`.

## Verification

- Descriptor lints + `check_compat_layout.py` + `mcpp xpkg parse` passed (`mcpp 2026.12.22.3`).
- `tools/ci/install_every_version.py` installed `compat.fcitx5@5.1.12`.
- `tools/ci/run_members.sh fcitx5` passed on Linux gcc 16.2.0 and llvm 23.1.6 (`mcpp 2026.12.22.3`).

## Follow-up (mwrap wrapper)

A C++23 module wrapper (`fcitx5-m`, tag `mwrap-5.1.12`) is prepared locally; awaiting maintainer confirmation on whether to host it under `mcpplibs/fcitx5-m` (`mcpplibs.mwrap.fcitx5`) or as a personal wrapper (`Blazock/fcitx5-m`, `blazock.mwrap.fcitx5`).
