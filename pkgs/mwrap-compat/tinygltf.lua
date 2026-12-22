-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.tinygltf — syoyo/tinygltf v3 C11-first glTF 2.0 loader and writer.
-- Three-file archive root layout: tiny_gltf_v3.h, tiny_gltf_v3.c, and
-- tinygltf_json_c.h. `default` implies `fs` (defines TINYGLTF3_ENABLE_FS so
-- tg3_parse_file / tg3_write_to_file use stdio); consumers passing
-- `default-features = false` compile out stdio filesystem helpers.
--
-- All `mcpp` paths are GLOBS relative to the verdir; the leading `*/`
-- absorbs the GitHub tarball's `tinygltf-<ver>/` wrap layer.
-- Plain upstream URLs are used here because no local gitcode `mcpp-res`
-- credentials are available; CN mirrors can be added by maintainers later.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "tinygltf",
    description = "tinygltf v3 — C11-first glTF 2.0 loader and writer (POD API, arena allocator)",
    licenses    = {"MIT"},
    repo        = "https://github.com/syoyo/tinygltf",
    type        = "package",

    xpm = {
        linux = {
            ["3.0.1"] = {
                url    = {
                    GLOBAL = "https://github.com/syoyo/tinygltf/archive/refs/tags/v3.0.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/tinygltf/releases/download/3.0.1/tinygltf-3.0.1.tar.gz",
                },
                sha256 = "b7e953f13a30d7b6fd677e484de35febde954143a265da15dacd92ed171c73e6",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
            ["3.1.0"] = {
                url    = {
                    GLOBAL = "https://github.com/syoyo/tinygltf/archive/refs/tags/v3.1.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/tinygltf/releases/download/3.1.0/tinygltf-3.1.0.tar.gz",
                },
                sha256 = "6e3043d1353d31daa4a06b17606bc9f4c46bf8f047bddffe1a63a6a79446182e",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language      = "c++23",
        import_std    = false,
        c_standard    = "c11",
        license_files = { "*/LICENSE" },
        include_dirs  = { "*" },
        sources       = { "*/tiny_gltf_v3.c" },
        targets       = { ["tinygltf"] = { kind = "lib" } },
        deps          = {},

        features = {
            ["default"] = {
                implies = { "fs" },
            },
            ["fs"] = {
                defines = { "TINYGLTF3_ENABLE_FS" },
            },
        },

        windows = {
            cflags = { "-D_CRT_SECURE_NO_WARNINGS" },
        },
    },
}
