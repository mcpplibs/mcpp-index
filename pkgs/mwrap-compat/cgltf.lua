-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.cgltf — cgltf, the single-file glTF 2.0 loader and writer for C, MIT.
--
-- SHAPE: two single-file headers, cgltf.h and cgltf_write.h; the implementation half is behind
-- CGLTF_IMPLEMENTATION / CGLTF_WRITE_IMPLEMENTATION. This package generates one implementation
-- TU and compiles it once; a consumer includes <cgltf.h> (or imports the module wrapper) and
-- must not define CGLTF_IMPLEMENTATION again.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "cgltf",
    description = "cgltf — single-file glTF 2.0 loader and writer for C",
    licenses    = {"MIT"},
    repo        = "https://github.com/jkuhlmann/cgltf",
    type        = "package",

    xpm = {
        linux = {
            ["1.15"] = {
                url = {
                    GLOBAL = "https://github.com/jkuhlmann/cgltf/archive/refs/tags/v1.15.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/cgltf/releases/download/1.15/cgltf-1.15.tar.gz",
                },
                sha256 = "84e352092e5cd6aab7f66de62ddb66beb5e6f18d412ca9d12950d7a55bfef25a",
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language     = "c++23",
        import_std   = false,
        c_standard   = "c99",
        include_dirs = { "*" },
        generated_files = {
            ["mcpp_generated/cgltf_impl.c"] = [==[
#define CGLTF_IMPLEMENTATION
#define CGLTF_WRITE_IMPLEMENTATION
#include <cgltf_write.h>
]==],
        },
        sources      = { "mcpp_generated/cgltf_impl.c" },
        targets      = { ["cgltf"] = { kind = "lib" } },
        deps         = { },
    },
}
