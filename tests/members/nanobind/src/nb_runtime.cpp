// compat.nanobind — the runtime half of the test, in its own translation unit.
// The forwarder must be compiled exactly once per extension or embedding
// binary; tests/embed_module.cpp includes only the public nanobind headers.
#include <mcpp_nanobind_combined.hpp>
