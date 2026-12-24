-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- compat.xtensor -- xtensor 0.28.0, multidimensional arrays with NumPy-style broadcasting and lazy expressions
-- (BSD-3-Clause).
--
-- SHAPE: header only, over compat.xtl. include/ holds nothing but xtensor/; the anchor is the library's one object.
-- The JSON headers (io/xjson.hpp, io/xmime.hpp, misc/xexpression_holder.hpp) need nlohmann/json, which this package
-- does not depend on; the xsimd, TBB and OpenMP back ends are off unless a program defines their macros and supplies
-- them. The source is the archive of the tag's commit: a tag archive would be named 0.28.0.tar.gz, and xlings keys
-- downloads by that name.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "xtensor",
    description = "xtensor -- header-only C++ multidimensional arrays with NumPy-style broadcasting",
    licenses    = { "BSD-3-Clause" },
    repo        = "https://github.com/xtensor-stack/xtensor",
    type        = "package",

    xpm = {
        linux = {
            ["0.28.0"] = {
                url    = "https://github.com/xtensor-stack/xtensor/archive/062ac7c496afb4a7f5bf976b797b7b9ff6fe23d5.tar.gz",
                sha256 = "660d49374e6e3ee5e491d8dcd5646957fbf63ab57440fd37c7729ec6f247b783",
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
        sources         = { "mcpp_generated/compat_xtensor_anchor.cpp" },
        generated_files = {
            ["mcpp_generated/compat_xtensor_anchor.cpp"] = "int mcpp_compat_xtensor_anchor() { return 0; }\n",
        },
        targets         = { xtensor = { kind = "lib" } },
        deps            = { ["compat.xtl"] = "^0.8.2" },
    },
}
