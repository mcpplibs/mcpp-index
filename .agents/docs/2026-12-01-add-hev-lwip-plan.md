# Package Hev's lwIP 2.2.1.12 fork

## Source and build

`compat.hev-lwip` builds the BSD-3-Clause C core from upstream tag
`2.2.1.12` (commit `8115cd6150ab32500db3d4d8bd8ad7ec6648534c`).
The inline descriptor exports the lwIP headers and the matching fork-specific
port headers, including `lwipopts.h`. The upstream configuration defines the
IPv4, IPv6, TCP and UDP options. The package adds no feature switches.
Linux and macOS select the Unix system port. Windows selects the Win32 port
and links Advapi32 and Winsock. The package requires no capture device.

## Archive and updates

All three entries use the upstream GitHub tag archive directly. Two downloads
produced SHA-256 `6b6f44cc2a0d01832352bfcd66b007a220d7e5440eb2f18ba86db532a74d3a01`.
The pinned updater recognized the numeric tag declaration and reported
`up-to-date` for `compat:hev-lwip`. A CN mirror has not been verified.

## Verification

The consumer injects IPv4 UDP datagrams for two remote endpoints from the
same client port and checks the two replies in reverse order, including
both IP addresses, both ports and the payload. It uses an in-memory netif.

On Linux x86_64, the CI-pinned mcpp 2026.11.23.1 parsed the descriptor.
A fresh test home with GCC 16.2.0 and the package cache disabled passed
`bash tests/run_members.sh --cache off hev-lwip` (one test).
Descriptor lint and cross-package reference checks passed. macOS and Windows
execution remain for native CI.
