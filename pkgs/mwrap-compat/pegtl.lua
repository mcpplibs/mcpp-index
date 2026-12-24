-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- compat.pegtl -- PEGTL 4.0.2, parsing expression grammars as C++ class templates (BSL-1.0).
--
-- SHAPE: header only, upstream's include/tao; the anchor is the library's one object.
--
-- Upstream's headers as they are. 4.0.2 does not compile with libc++ 23 (internal/resize_uninitialized.hpp names a
-- private member of std::vector that it no longer has): the pegtl feature of mcpplibs.mwrap patches that on its own
-- dependency edge (modules/pegtl/patches), which a user of this package alone does not see.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "pegtl",
    description = "PEGTL -- header-only C++ parsing expression grammar library",
    licenses    = { "BSL-1.0" },
    repo        = "https://github.com/taocpp/PEGTL",
    type        = "package",

    xpm = {
        linux = {
            ["4.0.2"] = {
                url    = "https://github.com/taocpp/PEGTL/archive/refs/tags/4.0.2.tar.gz",
                sha256 = "0fe55b672cbeaa4dc047b7658f0a5d6aae0d94a5ee25727d25df43f148fc8709",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language        = "c++23",
        import_std      = false,
        license_files   = { "*/LICENSE_1_0.txt" },
        include_dirs    = { "*/include" },
        sources         = { "mcpp_generated/compat_pegtl_anchor.cpp" },
        generated_files = {
            ["mcpp_generated/compat_pegtl_anchor.cpp"] = "int mcpp_compat_pegtl_anchor() { return 0; }\n",
        },
        targets         = { pegtl = { kind = "lib" } },
        deps            = {},
    },
}
