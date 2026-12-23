-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.lcms2 — Little CMS 2.20, ICC colour management (MIT). The sources of upstream's library
-- (src/meson.build); no generated header. The plug-ins of plugins/ (fast_float, threaded), which are GPL, are
-- not built. CMS_DLL is not defined, so <lcms2.h> declares plain symbols on Windows.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "lcms2",
    description = "Little CMS, an ICC colour management engine (static)",
    licenses    = { "MIT" },
    repo        = "https://github.com/mm2/Little-CMS",
    type        = "package",

    xpm = {
        linux = {
            ["2.20"] = {
                url    = {
                    GLOBAL = "https://github.com/mm2/Little-CMS/releases/download/lcms2.20/lcms2-2.20.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/lcms2/releases/download/2.20/lcms2-2.20.tar.gz",
                },
                sha256 = "18ff5504fa9cc8a2b1f3591180d90ead16c8a2ea78e530523b46eab70e1ca6b9",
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
        c_standard    = "c99",
        license_files = { "*/LICENSE" },
        include_dirs  = { "*/include" },
        sources       = {
            "*/src/cmsalpha.c",
            "*/src/cmscam02.c",
            "*/src/cmscgats.c",
            "*/src/cmscnvrt.c",
            "*/src/cmserr.c",
            "*/src/cmsgamma.c",
            "*/src/cmsgmt.c",
            "*/src/cmshalf.c",
            "*/src/cmsintrp.c",
            "*/src/cmsio0.c",
            "*/src/cmsio1.c",
            "*/src/cmslut.c",
            "*/src/cmsmd5.c",
            "*/src/cmsmtrx.c",
            "*/src/cmsnamed.c",
            "*/src/cmsopt.c",
            "*/src/cmspack.c",
            "*/src/cmspcs.c",
            "*/src/cmsplugin.c",
            "*/src/cmsps2.c",
            "*/src/cmssamp.c",
            "*/src/cmssm.c",
            "*/src/cmstypes.c",
            "*/src/cmsvirt.c",
            "*/src/cmswtpnt.c",
            "*/src/cmsxform.c",
        },
        linux         = {
            cflags  = { "-D_DEFAULT_SOURCE", "-DHAVE_GMTIME_R=1" },
            ldflags = { "-lm", "-lpthread" },
        },
        macosx        = {
            cflags = { "-DHAVE_GMTIME_R=1" },
        },
        windows       = {
            cflags = { "-DHAVE_GMTIME_S=1", "-D_CRT_SECURE_NO_WARNINGS" },
        },
        targets       = { lcms2 = { kind = "lib" } },
        deps          = {},
        -- mcpp does not pass c_standard to cl.exe.
        target_cfg    = { ["cfg(compiler = \"msvc\")"] = { cflags = { "/std:c17" } } },
    },
}
