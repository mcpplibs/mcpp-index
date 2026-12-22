-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.usearch — Header-only C++ approximate nearest-neighbor vector search library (Apache-2.0).
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "usearch",
    description = "Header-only C++ HNSW approximate nearest-neighbor vector search engine",
    licenses    = { "Apache-2.0" },
    repo        = "https://github.com/unum-cloud/USearch",
    type        = "package",

    xpm = {
        linux = {
            ["2.26.6"] = {
                url = {
                    GLOBAL = "https://github.com/unum-cloud/USearch/archive/refs/tags/v2.26.6.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/usearch/releases/download/2.26.6/usearch-2.26.6.tar.gz",
                },
                sha256 = "a92f5894c98564c04c9028fa9b2f29822e9ee5e94c3f16ad60937e92c77b2f62",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language        = "c++23",
        import_std      = false,
        license_files   = { "*/LICENSE" },
        include_dirs    = { "*/include" },
        generated_files = {
            ["mcpp_generated/usearch_anchor.c"] = "int mcpp_compat_usearch_anchor(void) { return 0; }\n",
        },
        sources         = { "mcpp_generated/usearch_anchor.c" },
        targets         = { usearch = { kind = "lib" } },
        deps            = {},
        target_cfg = { ["cfg(all(linux, not(env = \"android\")))"] = { ldflags = { "-lpthread" } } },
    },
}
