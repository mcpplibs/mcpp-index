# Oat++ 1.3.1 compat package

Build the stable Oat++ core source as a C++20 static library. Upstream 1.3.1 uses null-pointer returns in std::string conversion fallback paths; these are rejected in C++23. Keep the library in its compatible language mode rather than patching upstream implementation, and exercise it from a C++23 consumer. The recipe matches the 125 core translation units listed upstream; no Swagger, TLS or database adapters are added here. Clients include the upstream C++ headers; this is not a module wrapper. Keep the canonical archive and checksum; no separate CN mirror is advertised.

The consumer exercises a GET route, object mapping and an HTTP response over the upstream virtual transport. The platform-specific link configuration still needs the native CI legs, and the package is not ready to merge without passing the mcpp consumer test.
