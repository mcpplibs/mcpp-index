# yhirose.httplib 0.72.0: cpp-httplib as the module `httplib`, with no compat package

## Shape

Shape C (a C++23 module), not shape B (header-only compat). cpp-httplib ships its own module support since the release this
adds: `generate_module.py` and `cmake/modules.cmake` (`HTTPLIB_BUILD_MODULES`) write `httplib.cppm` from `httplib.h`; the release
archive carries the header and the script, not the generated file. A module package is therefore the form upstream intends, and
this index does not add a `compat.httplib` for 0.72.0 (mcpp-index#1101 did; 0.53.1 to 0.64.0 stay as published).

The package is `yhirose.httplib`, `pkgs/y/yhirose.httplib.lua`, namespace of the upstream owner as `nlohmann.json` and
`fmtlib.fmt` are; the module is upstream's own name, `httplib` (`import httplib;`), and every name in it is upstream's
(`httplib::Server`, `httplib::Client`, `httplib::SSLServer`, ...).

## The module unit

`install()` runs upstream's generator, rewritten in Lua: the global module fragment is the part of `httplib.h` from the comment that
opens ` * Headers` to the one that opens ` * Declaration`, without the lines that contain `using`; then `export module httplib;` and
`export extern "C++" { #include "httplib.h" }`. Checked against upstream: the file it writes for 0.72.0 is the one `generate_module.py` writes (331 lines) except for one line
(330 lines; `diff`): `#define _SSIZE_T_DEFINED`. The script drops `using ssize_t = __int64;` (MSVC-ABI Windows: a `using` is a
declaration, which a global module fragment does not take) and keeps the define that guards it, so when the header is included again
in the module `#ifndef _SSIZE_T_DEFINED` is false and `ssize_t` is never declared; the first Windows run of this package failed on
exactly that (`use of undeclared identifier 'ssize_t'`). Linux and macOS never read that block. A release whose header drops the markers makes `install()` fail with a message that says
so, not build something else. Because the unit is derived from the release's own header, `extensions.autoupdate` applies (the
descriptor is the same for every version).

## Features

`tls`, `zlib`, `brotli`, `zstd` and `no-exceptions`, the five of compat.httplib 0.64.0, with the same dependencies and pins. The
difference is where the define acts: the header is compiled once, in the module's own translation unit, so a feature's define
reaches the one place that sees it and every importer gets the same build. A consumer that wants TLS depends on the package with the
feature; it cannot define the macro itself.

## Link flags

`-lpthread` is stated for `cfg(all(linux, not(env = "android")))` (mcpp-index#750: bionic has no libpthread, and `-pthread` in the
`linux` block would turn threads on in Emscripten). macOS: the three frameworks of compat.httplib. Windows: `ws2_32`, `crypt32`.

## Mirror

No CN mirror: there is no write access to `mcpp-res` here. The URL is the plain string; a maintainer adds the mirror (`revision = 1`).

## Verification

`mcpp test -p <member>` for the six members `httplib-module`, `-zlib`, `-brotli`, `-zstd`, `-tls`, `-no-exceptions` (mcpp 2026.12.13.2,
GCC 16.1.0, Linux): a server and a client over loopback in one process; the compression members check the encoding on the wire; the
TLS member serves HTTPS with a certificate the client trusts; `no-exceptions` checks that an invalid scheme is an invalid client and
not a throw. macOS and Windows come from the workspace CI.

## Cautions

- A consumer includes the standard headers it needs **before** `import httplib;`. The module includes them in its global module
  fragment, and GCC rejects the same header included textually after the import (`redefinition of 'std::__terminate'`). A consumer
  that uses `import std;` does not meet this.
- The import has to be in the consumer's own source: mcpp does not read an `import` in an included file (the compression members
  keep `import httplib;` in the test and share only the case).
