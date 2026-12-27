-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.vorbis — libvorbis 1.3.7, the Vorbis audio codec of Xiph.Org (BSD-3-Clause): upstream's three
-- libraries (vorbis, vorbisenc, vorbisfile; lib/Makefile.am) as one, over compat.ogg. No configuration header:
-- lib/os.h needs only to be told that <alloca.h> exists.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "vorbis",
    description = "libvorbis, the Ogg Vorbis audio codec with vorbisenc and vorbisfile (static)",
    licenses    = { "BSD-3-Clause" },
    repo        = "https://github.com/xiph/vorbis",
    type        = "package",

    xpm = {
        linux = {
            ["1.3.7"] = {
                url    = {
                    GLOBAL = "https://github.com/xiph/vorbis/releases/download/v1.3.7/libvorbis-1.3.7.tar.xz",
                    CN     = "https://gitcode.com/mcpp-res/vorbis/releases/download/1.3.7/vorbis-1.3.7.tar.xz",
                },
                sha256 = "b33cc4934322bcbf6efcbacf49e3ca01aadbea4114ec9589d1b1e9d20f72954b",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language             = "c++23",
        import_std           = false,
        c_standard           = "c99",
        license_files        = { "*/COPYING" },
        -- lib/modes/ includes "books/..." from lib/.
        include_dirs         = { "*/include", "*/lib" },
        private_include_dirs = { "*/lib" },
        sources              = {
            "*/lib/analysis.c",
            "*/lib/bitrate.c",
            "*/lib/block.c",
            "*/lib/codebook.c",
            "*/lib/envelope.c",
            "*/lib/floor0.c",
            "*/lib/floor1.c",
            "*/lib/info.c",
            "*/lib/lookup.c",
            "*/lib/lpc.c",
            "*/lib/lsp.c",
            "*/lib/mapping0.c",
            "*/lib/mdct.c",
            "*/lib/psy.c",
            "*/lib/registry.c",
            "*/lib/res0.c",
            "*/lib/sharedbook.c",
            "*/lib/smallft.c",
            "*/lib/synthesis.c",
            "*/lib/vorbisenc.c",
            "*/lib/vorbisfile.c",
            "*/lib/window.c",
        },
        linux                = {
            cflags  = { "-DHAVE_ALLOCA_H=1" },
            ldflags = { "-lm" },
        },
        macosx               = {
            cflags = { "-DHAVE_ALLOCA_H=1" },
        },
        windows              = {
            cflags = { "-D_CRT_SECURE_NO_WARNINGS", "-D_CRT_NONSTDC_NO_DEPRECATE" },
        },
        targets              = { vorbis = { kind = "lib" } },
        deps                 = { ["compat.ogg"] = "^1.3.6" },
    },
}
