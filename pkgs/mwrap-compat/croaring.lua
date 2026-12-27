-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- CRoaring, compressed bitmaps in C with C++ classes over them, built as upstream's CMakeLists builds it: every
-- source of src/, no configuration header. The library picks its x86 kernels (AVX2, AVX-512) at run time; other
-- processors take the portable ones. `*/cpp` holds roaring/roaring.hh, roaring64.hh and roaring64map.hh, which are
-- headers only.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "croaring",
    description = "CRoaring compressed bitmaps (static), with the C++ headers",
    licenses    = { "Apache-2.0", "MIT" },
    repo        = "https://github.com/RoaringBitmap/CRoaring",
    type        = "package",

    xpm = {
        linux = {
            ["5.7.1"] = {
                url = {
                    GLOBAL = "https://github.com/RoaringBitmap/CRoaring/archive/refs/tags/v5.7.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/croaring/releases/download/5.7.1/croaring-5.7.1.tar.gz",
                },
                sha256 = "3444171b1e924703074c86b2ff7de7f49ef9b860aca1b87b849d80bcf19d9468",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language      = "c++23",
        import_std    = false,
        c_standard    = "c11",
        license_files = { "*/LICENSE" },
        include_dirs  = { "*/include", "*/cpp" },
        sources       = {
            "*/src/*.c",
            "*/src/art/*.c",
            "*/src/containers/*.c",
        },
        linux         = {
            cflags = { "-D_GNU_SOURCE" },
        },
        target_cfg    = {
            ['cfg(compiler = "msvc")'] = { cflags = { "/std:c17" } },
        },
        targets       = { roaring = { kind = "lib" } },
        deps          = {},
    },
}
