# pkgs/mwrap-compat (the notes are here, not in pkgs/: the site's build takes every file of pkgs/ for a package)

The `compat.*` packages that the mwrap collection needs. They are written in
[mcpplibs/mwrap](https://github.com/mcpplibs/mwrap) (`mcpp/index`) and copied to `pkgs/mwrap-compat/` by
`tools/compat_index.py sync` when a mwrap version is submitted: do not edit them there, and report problems or
send changes to mwrap. `SYNC.toml` (here) records the version and the hash of that directory, and
`LIBRARIES.toml` the libraries of the collection, which the site counts.
