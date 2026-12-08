# Add `zhefeng7110.mwrap.mpaland_printf` (`4.2.2`)

## Summary

- **Package**: `zhefeng7110.mwrap.mpaland_printf` (`4.2.2`)
- **Descriptor**: `pkgs/mwrap/zhefeng7110.mpaland_printf.lua`
- **Form**: Personal mwrap source release (Form A `mcpp.toml` package hosted at `https://github.com/ZheFeng7110/mpaland_printf-m`, tag `mwrap-4.2.2`)
- **Mirror**: GLOBAL only (`url = "https://github.com/ZheFeng7110/mpaland_printf-m/releases/download/mwrap-4.2.2/mpaland_printf-m-4.2.2.tar.gz"`); CN mirror deferred to maintainer `mcpp-res`
- **Features**: None (`mpaland/printf` 4.2.2 has no optional backend/feature toggles)
- **Autoupdate**: `tag = "mwrap-${version}"`, `url = "https://github.com/ZheFeng7110/mpaland_printf-m/releases/download/${tag}/mpaland_printf-m-${version}.tar.gz"`

## Verification

- `lua5.4 tests/check_mwrap_repo_identity.lua pkgs/mwrap/zhefeng7110.mpaland_printf.lua`
- `mcpp xpkg parse pkgs/mwrap/zhefeng7110.mpaland_printf.lua`
- `bash tests/run_members.sh mpaland-printf-format`
