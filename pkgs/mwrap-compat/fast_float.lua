-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.fast_float — Header-only C++ fast exact floating-point parsing (Apache-2.0 / MIT / BSL-1.0).
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "fast_float",
    description = "Fast and exact C++ implementation of from_chars for float and double (header-only)",
    licenses    = { "Apache-2.0" },
    repo        = "https://github.com/fastfloat/fast_float",
    type        = "package",

    xpm = {
        linux = {
            ["9.0.1"] = {
                url = {
                    GLOBAL = "https://github.com/fastfloat/fast_float/archive/refs/tags/v9.0.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/fast_float/releases/download/9.0.1/fast_float-9.0.1.tar.gz",
                },
                sha256 = "d17f29096a4a05562eff5f9480deac1173ba860c39c44e46e974de7536a5ae8c",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language        = "c++23",
        import_std      = false,
        license_files   = { "*/LICENSE-APACHE" },
        include_dirs    = { "*/include" },
        generated_files = {
            ["mcpp_generated/fast_float_anchor.c"] = "int mcpp_compat_fast_float_anchor(void) { return 0; }\n",
        },
        sources         = { "mcpp_generated/fast_float_anchor.c" },
        targets         = { fast_float = { kind = "lib" } },
        deps            = {},
    },
}
