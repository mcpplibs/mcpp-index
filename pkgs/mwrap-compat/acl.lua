-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.acl — Animation Compression Library (ACL), header-only C++, MIT.
--
-- Shape B (header-only): the headers are exposed and a trivial anchor TU gives the package a library;
-- ACL 2.1.0 pins RTM 2.2.0, taken from compat.rtm. The default feature defines ACL_NO_INTRINSICS and
-- RTM_NO_INTRINSICS so every translation unit that includes the headers agrees on the scalar path.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "acl",
    description = "Animation Compression Library (ACL) — animation clip compression and decompression",
    licenses    = {"MIT"},
    repo        = "https://github.com/nfrechette/acl",
    type        = "package",

    xpm = {
        linux = {
            ["2.1.0"] = {
                url = {
                    GLOBAL = "https://github.com/nfrechette/acl/archive/refs/tags/v2.1.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/acl/releases/download/2.1.0/acl-2.1.0.tar.gz",
                },
                sha256 = "0ac8473cd30eb768bae1ef58558e3088242d6fef81f727ce7b5ff5af9be74fce",
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language     = "c++23",
        import_std   = false,
        include_dirs = { "*/includes" },
        generated_files = {
            ["mcpp_generated/acl_anchor.c"] = "int mcpp_compat_acl_anchor(void) { return 0; }\n",
        },
        sources      = { "mcpp_generated/acl_anchor.c" },
        targets      = { ["acl"] = { kind = "lib" } },
        deps         = { ["compat.rtm"] = "2.2.0" },
        features     = {
            ["default"]      = { implies = { "no-intrinsics" } },
            ["no-intrinsics"] = { defines = { "ACL_NO_INTRINSICS", "RTM_NO_INTRINSICS" } },
        },
    },
}
