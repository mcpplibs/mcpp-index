-- Immutable upstream-aligned mwrap source release; GLOBAL and CN bytes are identical.
--
-- 3.2.1.2 (wrapper revision): libspng's code is compat.libspng's and no longer the in-tree
-- spng.c, so a program that also uses compat.libspng links one copy. The sources of
-- libjpeg-turbo, the modules and the API are those of 3.2.1.
--
-- 3.2.1.1 (wrapper revision): compat.zlib is a range (^1.3.2), so a program with zlib 1.4
-- resolves; the sources, modules and API are those of 3.2.1. macOS is not verified for this
-- revision (no runner was assigned); its sources there are unchanged.
--
-- The wrapper is Apache-2.0; the library it vendors and links statically,
-- libjpeg-turbo 3.2.1, is under the IJG License and the Modified (3-clause)
-- BSD License (libspng, whose header it vendors, BSD 2-Clause): the package
-- deploys upstream's README, LICENSE.md, README.ijg and libspng's license files
-- beside programs (runtime.deploy). It depends on compat.zlib and, since
-- 3.2.1.2, on compat.libspng.
package = {
    spec = "1",
    namespace = "mcpplibs.mwrap",
    name = "libjpeg_turbo",
    description = "libjpeg-turbo-m: libjpeg-turbo 3.2.1 (the TurboJPEG API: JPEG compression, decompression, lossless transforms) as a C++23 module",
    licenses = { "Apache-2.0" },
    repo = "https://github.com/mcpplibs/libjpeg-turbo-m",
    type = "package",
    extensions = {
        autoupdate = {
            tag = "mwrap-${version}",
            url = "https://github.com/mcpplibs/libjpeg-turbo-m/releases/download/${tag}/libjpeg-turbo-m-${version}.tar.gz",
        },
    },
    xpm = {
        linux = {
            ["3.2.1.2"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/libjpeg-turbo-m/releases/download/mwrap-3.2.1.2/libjpeg-turbo-m-3.2.1.2.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mwrap-libjpeg-turbo/releases/download/3.2.1.2/libjpeg-turbo-m-3.2.1.2.tar.gz",
                },
                sha256 = "aa741397628b65e3b5abc1348c48775e2904ab37b513024ae277063c06b68219",
            },
            ["3.2.1.1"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/libjpeg-turbo-m/releases/download/mwrap-3.2.1.1/libjpeg-turbo-m-3.2.1.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mwrap-libjpeg-turbo/releases/download/3.2.1.1/libjpeg-turbo-m-3.2.1.1.tar.gz",
                },
                sha256 = "9f49f2febc7bf497204f1285b6cc40f153ea185b59f1bcdf0b3a31e7d31dda90",
            },
            ["3.2.1"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/libjpeg-turbo-m/releases/download/mwrap-3.2.1/libjpeg-turbo-m-3.2.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mwrap-libjpeg-turbo/releases/download/3.2.1/libjpeg-turbo-m-3.2.1.tar.gz",
                },
                sha256 = "83cfc60fea1c309506e4994361c06f0f4f62dd297fc9a5dea50bb2c644c4e8ca",
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },
}
