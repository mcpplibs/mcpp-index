# Add twelve HuxerUI service libraries

## Packages

Each library has an independent 0.1.0 release in the `huxerui` namespace.
All twelve use the published HuxerUI SDK 0.9.7. None depends on another
new entry in this change.

| Package | Consumer behavior |
| --- | --- |
| inapppurchase | Query a mock catalog for a known product and a missing product |
| location | Reject a missing callback and a negative watch interval |
| push | Complete an incoming message exactly once when no host is attached |
| remoterender | Exercise a closed session and reject an invalid viewport scale |
| sensors | Reject invalid accelerometer and heading subscriptions |
| speech | Check readiness under different combinations of access grants |
| systemcalendar | Export a leap day with an exclusive end date and an escaped title |
| systemcontacts | Check default field projection and opt into notes |
| systemshare | Preserve an in-memory attachment's filename and MIME type |
| systemstatus | Distinguish local connectivity from internet access and release an empty guard |
| webauth | Decode a successful callback and a provider error |
| websocket | Preserve text and binary payloads, including embedded zero bytes |

## Packaging and dependencies

The upstream repositories provide native mcpp libraries (Form A), with
`mcpp.toml`, `build.mcpp` and a C++23 module interface in each tag archive.
The descriptors point at `*/mcpp.toml`. Platform source selection and
link flags remain in the upstream packages. The libraries expose no optional
mcpp features. WebSocket selects `compat.mbedtls` 3.6.8 on Linux and Android.
Location, Sensors and SystemStatus use the SDK's GLib package on Linux.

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
