# Add HuxerUI service libraries

## Packages

Each library has an independent 0.1.0 release in the `huxerui` namespace.
All use the published HuxerUI SDK 0.9.7. None depends on another
new entry in this change.

| Package | Consumer behavior |
| --- | --- |
| inapppurchase | Query a mock catalog for a known product and a missing product |
| push | Complete an incoming message exactly once when no host is attached |
| remoterender | Exercise a closed session and reject an invalid viewport scale |
| speech | Check readiness under different combinations of access grants |
| webauth | Decode a successful callback and a provider error |
| websocket | Preserve text and binary payloads, including embedded zero bytes |

## Held back

Six of the twelve planned libraries are not registered: their 0.1.0 releases do not
build on every platform their descriptor would declare. A published version is not
withdrawn, so each comes with its next release.

| Package | Fails on | First error in CI |
|---|---|---|
| location | Linux (gcc), macOS | `conflicting declaration 'enum std::errc'` in `build.mcpp`; `duplicate case value` in `location_macos.mm` |
| sensors | Linux (gcc) | `build.mcpp` does not compile |
| systemstatus | Linux (gcc, llvm) | `gio/gio.h` not found |
| systemcalendar | macOS | undeclared `EKErrorRecurrenceIntervalGreaterThanZero` |
| systemcontacts | macOS | `no template named 'id'` |
| systemshare | macOS | no matching constructor for `CallbackCompletion` |

## Packaging and dependencies

The upstream repositories provide native mcpp libraries (Form A), with
`mcpp.toml`, `build.mcpp` and a C++23 module interface in each tag archive.
The descriptors point at `*/mcpp.toml`. Platform source selection and
link flags remain in the upstream packages. The libraries expose no optional
mcpp features. WebSocket selects `compat.mbedtls` 3.6.8 on Linux and Android.

## Archives and updates

All desktop targets share the same GitHub archive. Automatic updates track
`v${version}` tags. These releases use plain upstream URLs because no
GitCode mirrors are available. A future mirror must preserve the original
archive bytes. Verify the SHA-256 with two downloads and compare the archive
contents against the tagged commit before publishing.

## Verification

The workspace members resolve their dependencies through the checkout.
Run them with the CI version of mcpp (2026.12.24.1) and the GLOBAL mirror.
The checks run without UI, store credentials, live network connections or
device permissions. They exercise the public modules and do not test
platform permission dialogs, hardware, or live provider integration.
