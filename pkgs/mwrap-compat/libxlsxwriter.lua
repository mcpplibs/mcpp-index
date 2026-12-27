-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.libxlsxwriter -- libxlsxwriter 1.2.5, writing Excel .xlsx files (BSD-2-Clause).
--
-- upstream's src/ with USE_SYSTEM_MINIZIP: minizip is compat.minizip and zlib compat.zlib, not the copies under
-- third_party/. The two helpers upstream also bundles and that the collection has no package for are built here, with
-- their symbols renamed with an lxw_ prefix: Openwall's MD5 (public domain; MD5_Init is OpenSSL's name too) and
-- tmpfileplus (MPL-2.0). The dtoa library is not used, as by default.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "libxlsxwriter",
    description = "libxlsxwriter: write Excel 2007+ .xlsx files (static)",
    licenses    = { "BSD-2-Clause", "MPL-2.0" },
    repo        = "https://github.com/jmcnamara/libxlsxwriter",
    type        = "package",

    xpm = {
        linux = {
            ["1.2.5"] = {
                url = {
                    GLOBAL = "https://github.com/jmcnamara/libxlsxwriter/archive/refs/tags/v1.2.5.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/libxlsxwriter/releases/download/1.2.5/libxlsxwriter-1.2.5.tar.gz",
                },
                sha256 = "41b7d307d7b579dada6a007b97b0b74d2e3068e1cf3f8b4a7774421873477215",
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
        license_files = { "*/License.txt" },
        include_dirs  = { "*/include" },
        cflags        = {
            "-DUSE_SYSTEM_MINIZIP",
            "-DMD5_Init=lxw_MD5_Init", "-DMD5_Update=lxw_MD5_Update", "-DMD5_Final=lxw_MD5_Final",
            "-Dtmpfileplus=lxw_tmpfileplus", "-Dtmpfileplus_f=lxw_tmpfileplus_f",
            -- Two tables of the library with names that another library could define.
            "-Derror_strings=lxw_error_strings", "-Dtheme_strs=lxw_theme_strs",
        },
        sources       = {
            "*/src/app.c",
            "*/src/chart.c",
            "*/src/chartsheet.c",
            "*/src/comment.c",
            "*/src/content_types.c",
            "*/src/core.c",
            "*/src/custom.c",
            "*/src/drawing.c",
            "*/src/format.c",
            "*/src/hash_table.c",
            "*/src/metadata.c",
            "*/src/packager.c",
            "*/src/relationships.c",
            "*/src/rich_value.c",
            "*/src/rich_value_rel.c",
            "*/src/rich_value_structure.c",
            "*/src/rich_value_types.c",
            "*/src/shared_strings.c",
            "*/src/styles.c",
            "*/src/table.c",
            "*/src/theme.c",
            "*/src/utility.c",
            "*/src/vml.c",
            "*/src/workbook.c",
            "*/src/worksheet.c",
            "*/src/xmlwriter.c",
            "*/third_party/md5/md5.c",
            "*/third_party/tmpfileplus/tmpfileplus.c",
        },
        linux         = { cflags = { "-D_GNU_SOURCE" } },
        windows       = { cflags = { "-D_CRT_SECURE_NO_WARNINGS" } },
        target_cfg    = { ['cfg(compiler = "msvc")'] = { cflags = { "/std:c17" } } },
        targets       = { xlsxwriter = { kind = "lib" } },
        deps          = { ["compat.minizip"] = "^1.4", ["compat.zlib"] = "^1.3.2" },
    },
}
