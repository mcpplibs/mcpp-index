# Add `skl.ljson` to the index

Date: 2026-12-13

## Shape

Form A (external module repository). The release asset is the package archive
produced by `mcpp publish --workspace`: its root is the `packages/ljson` member's
manifest, `mcpp.toml`, and the descriptor points mcpp at it with:

```lua
mcpp = "*/mcpp.toml",
```

The archive carries the vendored LJSON C sources, the generated C interface,
the hand-written C++ API, the public headers, tests, template and the agent
sheet. It has no dependency on another mcpp package.

## Identity

`namespace = "skl"`, `name = "ljson"`.

- The public modules are `skl.ljson` (C++ API), `skl.mwrap.ljson` (C interface)
  and `skl.mwrap.ljson.macros` (constants), so the import prefix is `skl`.
- `name` is the project name as one atomic segment; the repository is
  `Sukanle/LJSON`.
- The package manifest states the same identity, so Form A's manifest lookup
  agrees with the dependency key.

One entry, not several: `skl.ljson` re-exports `skl.mwrap.ljson`, which
re-exports the macros module, so every public API is reachable from one
dependency.

## Version and release asset

`5.0.6` is the LJSON version. The release asset is
`skl.ljson-5.0.6.tar.gz` at tag `v5.0.6`; its SHA-256 is
`a082fb604e51ed38cf8057d7915ee3fee2a0cc0a9450b6eee6ecc095e0ee9ee9`.
The tag and asset are new; no prior tag or asset is moved.

## Autoupdate

```lua
tag = "v${version}"
url = "https://github.com/Sukanle/LJSON/releases/download/${tag}/skl.ljson-${version}.tar.gz"
```

Every version is a GitHub release asset whose name repeats the package, so the
template names both the tag and the asset.

## Consumer member

`tests/examples/ljson-module` depends on `skl.ljson = "5.0.6"` with
`[indices] skl = { path = "../../.." }`, imports only `skl.ljson`, and asserts:

- the C++ `Document`/`Value` DOM API and typed getters;
- that the re-exported C interface works with its global `json_*` names;
- `ParseErrorKind::InvalidJson` and `ParseErrorKind::IoError`;
- printing and the `jnum` helpers;
- the `JSON_VERSION`/`JSON_SAX_APIS_SUPPORT` constants.

No header is included, so the member also proves that the module's adapted C
names are usable directly.

## Local validation

With the index's pinned mcpp 2026.12.12.1:

- `mcpp xpkg parse pkgs/s/skl.ljson.lua --all-os` — parse OK;
- `lua tests/check_package_name.lua`, `check_mirror_urls.lua`,
  `check_xpm_form.lua`, `check_reserved_namespace.lua` — all passed;
- `bash tests/run_members.sh ljson-module` — `ljson ... ok`;
- `PYTHONPATH=<updater>/src python3 tests/autoupdate/ci.py audit --base
  origin/main --output ...` — all updateable GitHub-direct descriptors
  declared;
- `check_package` for `skl:ljson` — `status: up-to-date`, discovery:
  `releases`.
