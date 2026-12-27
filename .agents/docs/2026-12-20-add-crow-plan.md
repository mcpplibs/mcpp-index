# Index Crow 1.3.5

- Package identity: `compat.crow`, a Form B header-only adapter preserving
  `#include <crow.h>` and the upstream route API. No new module facade.
- The release's `include/` tree supports the upstream `CROW_USE_BOOST` path.
  Reuse the indexed Boost.Asio 1.92.0 headers instead of asking Crow to consume
  the module-only `chriskohlhoff.asio` package. The default feature exports the
  backend selection and the same Asio configuration already propagated by
  the Boost.Asio/Beast recipes.
- Pin the official GitHub tag archive. Two downloads produce SHA-256
  `4783bb3522b1de2e6300efd337ac2e234fa8f7fe9853131ee53ee47bf90cf03f`.
  No independent byte-identical CN artifact was published; use the plain
  upstream URL until a maintainer adds a mirror.
- Initial scope: default HTTP/WebSocket headers. No TLS or compression backend
  claims in this package revision. Add either as a separately tested feature.
- Workspace consumer: `mcpp test -p crow` on mcpp 2026.12.13.2. It starts a
  server on an ephemeral loopback port and checks a blueprint route, typed
  path value, JSON body and response middleware. Native macOS and Windows
  results should come from workspace CI.
