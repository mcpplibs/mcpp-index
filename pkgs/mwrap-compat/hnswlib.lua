-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.hnswlib — Header-only C++ HNSW approximate nearest-neighbor vector search library (Apache-2.0).
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "hnswlib",
    description = "Header-only C++ library for fast approximate nearest neighbor search using HNSW",
    licenses    = { "Apache-2.0" },
    repo        = "https://github.com/nmslib/hnswlib",
    type        = "package",

    xpm = {
        linux = {
            ["0.9.0"] = {
                url = {
                    GLOBAL = "https://github.com/nmslib/hnswlib/archive/refs/tags/v0.9.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/hnswlib/releases/download/0.9.0/hnswlib-0.9.0.tar.gz",
                },
                sha256 = "65dfb6639cb7d1acbdaeec1429b978fb657a9bf368ebb8353109167394537823",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language        = "c++23",
        import_std      = false,
        license_files   = { "*/LICENSE" },
        include_dirs    = { "*" },
        generated_files = {
            ["mcpp_generated/hnswlib_anchor.c"] = "int mcpp_compat_hnswlib_anchor(void) { return 0; }\n",
        },
        sources         = { "mcpp_generated/hnswlib_anchor.c" },
        targets         = { hnswlib = { kind = "lib" } },
        deps            = {},
        target_cfg = { ["cfg(all(linux, not(env = \"android\")))"] = { ldflags = { "-lpthread" } } },
    },
}
