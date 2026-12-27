// Feature `zlib`: a response the client asked to receive as gzip is gzip on the wire. The module is built once, with the
// feature's define, so what this proves is that the define reached the module's own translation unit.
#include <atomic>
#include <charconv>
#include <cstddef>
#include <string>
#include <thread>

// After the includes: a standard header included after an import of a module that includes it clashes (GCC).
import httplib;

#define MCPP_HTTPLIB_FEATURE_NAME "zlib"
#define MCPP_HTTPLIB_ENCODING "gzip"
#include "../../../fixtures/httplib_module_compression_case.hpp"
