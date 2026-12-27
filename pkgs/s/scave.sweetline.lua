-- scave.sweetline — High-performance incremental syntax highlighting, indent
-- guide, and bracket pair engine for C++23 modules and traditional C/C++ headers.
--
-- Form A: the tag tarball carries the package's own `mcpp.toml` and `build.mcpp`
-- (`SweetLine-<version>/mcpp.toml`), exposing `[lib] path = "modules/sweetline.cppm"`
-- (`export module sweetline;`, consumers `import sweetline;`) and public headers
-- under `include/` (`#include "sweetline/sweetline.h"`, `"sweetline/c_sweetline.h"`).
-- Built-in grammar configs under `syntaxes/` (112 JSON files) are accessible to
-- consumers via `mcpp::dep_dir("sweetline")`.
-- Private dependencies (`compat.oniguruma`, `compat.nlohmann-json`, `compat.utfcpp`)
-- are declared in upstream `mcpp.toml`.
--
-- Upstream tags are bare semantic versions (`2.0.1`, no leading `v`).
--
-- No mcpp-res mirror is configured yet (no CN access): the plain-string GLOBAL
-- url is the documented fallback until a maintainer adds the GitCode mirror.
package = {
    spec        = "1",
    namespace   = "scave",
    name        = "sweetline",
    description = "High-performance incremental syntax highlighting, indent guide, and bracket pair engine",
    licenses    = {"MIT"},
    repo        = "https://github.com/FinalScave/SweetLine",
    type        = "package",
    maintainers = {"FinalScave"},

    extensions = {
        autoupdate = {
            tag = "${version}",
            url = "https://github.com/FinalScave/SweetLine/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["2.0.1"] = {
                url    = "https://github.com/FinalScave/SweetLine/archive/refs/tags/2.0.1.tar.gz",
                sha256 = "8496bc95cb09f26d5b145a5617aae9f4023a26831b95edb6b436e7bef740f1ca",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}
