-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- compat.lvgl -- LVGL 9.6.1, the embedded graphics library, built as a static library with one fixed configuration.
--
-- The configuration is the lv_conf.h this package exports: upstream's defaults, except that memory comes from the C
-- library (LV_STDLIB_CLIB) instead of the built-in 64 KiB pool. So: 16-bit default color format (a display's can be
-- changed with lv_display_set_color_format), software rendering without assembly, no operating system (one thread
-- drives the library), the Montserrat 14 font, and no display or input drivers: a program gives lv_display_create a
-- buffer and a flush callback.
--
-- No third-party code from src/libs is compiled: the image decoders, ThorVG, glTF and the others are off by default,
-- and src/**/*.cpp (all of it such code) is left out. A program has one lodepng and one LZ4: the collection's.
--
-- License: MIT (LICENCE.txt).
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "lvgl",
    description = "LVGL: graphics library for embedded and small displays (static)",
    licenses    = { "MIT" },
    repo        = "https://github.com/lvgl/lvgl",
    type        = "package",

    xpm = {
        linux = {
            ["9.6.1"] = {
                url = {
                    GLOBAL = "https://github.com/lvgl/lvgl/archive/refs/tags/v9.6.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/lvgl/releases/download/9.6.1/lvgl-9.6.1.tar.gz",
                },
                sha256 = "5ceff62b9d773b9c7b6e4f5ff062433c38283a5cc902ebff31dcc8ff19d9d7b8",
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
        license_files = { "*/LICENCE.txt" },
        generated_files = {
            ["mcpp_generated/public/lv_conf.h"] =
[==[
/* The configuration compat.lvgl is built with; every unit that includes <lvgl/lvgl.h> must see the same one.
 * What is not set here keeps upstream's default (include/lvgl/config/lv_conf_internal.h). */
#ifndef LV_CONF_H
#define LV_CONF_H
#define LV_USE_STDLIB_MALLOC LV_STDLIB_CLIB
#endif
]==],
            ["mcpp_generated/public/lvgl.h"] = '#include "lvgl/lvgl.h"\n',
        },
        include_dirs  = { "mcpp_generated/public", "*/include" },
        -- frogfs is off too, but one of its files defines a table outside its switch. load_kern is the one global of
        -- the library without its prefix.
        sources       = { "*/src/**/*.c", "!*/src/libs/frogfs/**" },
        cflags        = { "-Dload_kern=lv_binfont_load_kern" },
        targets       = { lvgl = { kind = "lib" } },
        deps          = {},

        linux = {
            ldflags = { "-lm" },
        },

        target_cfg = {
            ['cfg(compiler = "msvc")'] = { cflags = { "/std:c17" } },
        },
    },
}
