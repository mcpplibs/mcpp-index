# JsonCpp static compat package

Add the three translation units from the upstream JsonCpp 1.9.8 library as a static source package. Keep the public headers and original license file; upstream provides an MIT licensing option. There are no optional features in this initial recipe. The archive tag has no leading v. Use the canonical GitHub archive and a single checksum until a byte-identical CN mirror is available.

The consumer round-trips typed JSON and rejects invalid input. Verified with GCC 14/C++23 against the checksum-verified upstream source; verify the equivalent package consumer with the CI-pinned mcpp and the native platform matrix before marking ready. This is a prerequisite for Drogon, not a Drogon package.
