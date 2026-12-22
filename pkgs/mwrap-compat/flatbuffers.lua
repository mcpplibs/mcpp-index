-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.flatbuffers — Header-only C++ runtime for Google FlatBuffers (Apache-2.0).
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "flatbuffers",
    description = "Header-only C++ runtime for FlatBuffers zero-copy serialization (without flatc)",
    licenses    = { "Apache-2.0" },
    repo        = "https://github.com/google/flatbuffers",
    type        = "package",

    xpm = {
        linux = {
            ["26.12.11"] = {
                url = {
                    GLOBAL = "https://github.com/google/flatbuffers/archive/refs/tags/v26.12.11.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/flatbuffers/releases/download/26.12.11/flatbuffers-26.12.11.tar.gz",
                },
                sha256 = "e08a67d118193cde575ad720f8c153984cfa2309971343cf7196612e689cb301",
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
            ["mcpp_generated/flatbuffers_anchor.c"] = "int mcpp_compat_flatbuffers_anchor(void) { return 0; }\n",
        },
        sources         = { "mcpp_generated/flatbuffers_anchor.c" },
        targets         = { flatbuffers = { kind = "lib" } },
        deps            = {},
    },
}
