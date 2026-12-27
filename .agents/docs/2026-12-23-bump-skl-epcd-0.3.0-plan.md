# Bump `skl.epcd.*` to 0.3.0

## Summary

EPCD 0.3.0 opens owner values 2..15 to user-defined namespaces. EPCD now fixes
only owner 0 (EPCD) and owner 1 (SKL); it classifies the remaining owners but
does not assign or authenticate them.

- Tag: `v0.3.0`
- Commit: `bd77c7ba2c1e1fde429d1b57858896881c2b8a6d`
- Archive: `https://github.com/Sukanle/EPCD/archive/refs/tags/v0.3.0.tar.gz`
- SHA256: `4c9003d4e2c9de0009e8c4e6fb8e895855d108212cd688a8cb6a03a336f9a5f7`
- 4 Form A descriptors under `pkgs/s/skl.epcd*.lua`

## What changed upstream

- `DomainDescriptor` validation and provider registration accept user owners
  2..15. EPCD-owned identities remain built in and are not registrable.
- `make_user_domain(owner, module_id, local_id)` rejects owners outside 2..15;
  `owner_usr`, `owner_reserved`, usr/reserved masks and the old constructors and
  predicates are removed.
- Provider registration now applies the allocatable-domain check to static and
  dynamic registration alike, so an EPCD-owned static domain is rejected.
- Binary layouts are unchanged; `DomainDescriptor` remains 24 bytes and its
  protocol version remains 1.
- Internal EPCD members use relative path dependencies again. mcpp 2026.12.20.1
  resolves Form A archive paths through one unpack root (#1098), so this is
  valid while keeping the workspace buildable before 0.3.0 is indexed. The
  upstream README and CI now require mcpp 2026.12.20.1 or newer; CI pins
  2026.12.22.2.

## Descriptor and workspace changes

- `pkgs/s/skl.epcd*.lua`: append `0.3.0` to `xpm.linux`; preserve `0.2.0` and
  `0.2.1`. Extend the comment with the owner change and the mcpp minimum for
  archive path dependencies.
- Consumer members `epcd-module`, `epcd-interface-module`, `epcd-capi` and
  `epcd-interface-capi` move to `0.3.0`.
- `epcd-module` now builds an owner-3 static domain and checks the user
  classification, allocatability and invalid-owner factory rejection.
- `epcd-interface-module` exercises owner 15 through binding and static
  registration. The two C ABI members keep their raw owner-2 descriptors.

## Verification

- `mcpp xpkg parse pkgs/s/skl.epcd*.lua --all-os` — all four parse OK and list
  `0.2.0, 0.2.1, 0.3.0` on Linux, macOS and Windows.
- `lua tests/check_package_name.lua`, `check_mirror_urls.lua`,
  `check_xpm_form.lua`, `check_reserved_namespace.lua`,
  `check_cross_package_refs.lua`, `check_platform_version_parity.lua` and
  `check_duplicate_versions.lua` on all four descriptors — pass.
- `bash tests/run_members.sh epcd-module epcd-interface-module epcd-capi
  epcd-interface-capi` — all four pass, with no dependency source-override
  warnings. The first parallel run had transient download failures; rerunning
  each member passed.
