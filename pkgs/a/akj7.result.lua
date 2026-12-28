-- akj7.result — Rust's Result<T, E> for C++20: every method of
-- std::result::Result, plus std::expected interop and a portable ? operator.
--
-- Form A: the tag tarball carries the package's own `mcpp.toml` at its root
-- (`result-<version>/mcpp.toml`), and that manifest is the build: the lib root
-- `modules/result.cppm` is the module `result` (consumers `import result;`),
-- and `include_dirs = ["include"]` exports the headers, so a consumer can
-- `#include <result/macros.hpp>` for the macros a module cannot export.
-- Header-only: no features and no dependencies (GoogleTest is a
-- dev-dependency of the upstream's own tests only).
--
-- Upstream tags carry a leading `v` (`v1.5.0`); the xpm key is the bare
-- version and autoupdate's tag pattern is `v${version}`.
--
-- No mcpp-res mirror is configured yet (no CN access): the plain-string GLOBAL
-- url is the documented fallback for CN consumers until a maintainer creates
-- the mirror.
package = {
    spec        = "1",
    namespace   = "akj7",
    name        = "result",
    description = "Rust's Result<T, E> for C++20: every method of std::result::Result, plus std::expected interop and a portable ? operator",
    licenses    = {"MIT"},
    repo        = "https://github.com/AKJ7/result",
    type        = "package",
    maintainers = {"AKJ7"},

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/AKJ7/result/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["1.5.0"] = {
                url    = "https://github.com/AKJ7/result/archive/refs/tags/v1.5.0.tar.gz",
                sha256 = "21b1da29bf547a9cfbc755d86db6f833042ef8c20cb0f580569c690d839bc037",
            },
            ["1.6.0"] = {
                url = "https://github.com/AKJ7/result/archive/refs/tags/v1.6.0.tar.gz",
                sha256 = "0c508507df2202a8c1eb4b32b92cb2992d49e54abda880795491a8e9fc9e3c03",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}
