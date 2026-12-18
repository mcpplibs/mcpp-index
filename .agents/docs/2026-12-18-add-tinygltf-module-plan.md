# TinyGLTF 3.1.0 as a direct dependency

A consumer can use the import name as its dependency key.

```toml
[dependencies]
mcpplibs.mwrap.tinygltf = "3.1.0"
```

The inline descriptor forwards the default feature to the collection's
`tinygltf`. The collection provides the module and selects
`compat.tinygltf` with file access off. Requesting `features = ["fs"]`
enables `tinygltf-fs`. The generated translation unit imports the umbrella
so the descriptor has a source without defining another module.

The GitHub archive and GitCode mirror reuse the indexed 2026.12.18.2 release.
The dependency range starts with the first collection release containing
TinyGLTF and ends at the newest verified release. Review the upstream pin
before extending the range. A collection date cannot drive an automatic
update of the TinyGLTF library version.

Run `bash tests/run_members.sh tinygltf-parse` to check in-memory parsing,
the exported constants and default file access. The same consumer ran on
macOS and Linux arm64 with mcpp 2026.12.13.2. Additional macOS consumers
exercised file I/O and combined the direct key with Recast and Protobuf,
including a graph that already requested the collection feature at 2026.12.17.1.
