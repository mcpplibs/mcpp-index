# Oat++ 1.3.1 compat package

Build the 125 Oat++ core translation units and the consumer in C++23. The pinned mcpp toolchain uses the consumer graph's C++ standard for ordinary dependencies, even when a dependency declares C++20. The source archive and checksum remain upstream's. Swagger, TLS and database adapters are outside this package.

C++23 deletes the std::string constructor from nullptr. On 1.3.1 only, the install hook replaces the four invalid integer conversion fallbacks in ConversionUtils.cpp with empty strings. It checks the match count and preserves the separate nullable oatpp::String conversions. Revision 1 invalidates the old installed source.

The consumer checks signed and unsigned 32-bit and 64-bit conversions, then exercises a GET route and JSON mapping over the virtual transport. Run `bash tests/run_members.sh oatpp` with the CI-pinned toolchain. macOS and Windows still need native verification.
