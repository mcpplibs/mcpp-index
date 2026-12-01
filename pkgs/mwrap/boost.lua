-- Immutable upstream-aligned mwrap source release (boost-m mwrap-1.92.0).
-- GLOBAL only: the CN mirror is a later step; the plain string form is what the
-- lint allows until then (docs/cn-mirror.md).
--
-- The wrapper is Apache-2.0; the Boost 1.92.0 tree it vendors is under BSL-1.0
-- and compiled into the consumer: the package deploys the notices of both, and
-- of the wrapper it continues (ZheFeng7110.boost), beside programs
-- (runtime.deploy). That earlier identity stays as published.
package = {
    spec = "1",
    namespace = "mcpplibs.mwrap",
    name = "boost",
    description = "boost-m: Boost 1.92.0 as C++23 named modules (import mcpplibs.mwrap.boost.<lib>), API spelling unchanged",
    licenses = { "Apache-2.0" },
    repo = "https://github.com/mcpplibs/boost-m",
    type = "package",
    extensions = {
        autoupdate = {
            tag = "mwrap-${version}",
            url = "https://github.com/mcpplibs/boost-m/releases/download/${tag}/boost-m-${version}.tar.gz",
        },
    },
    xpm = {
        linux = {
            ["1.92.0"] = {
                url = "https://github.com/mcpplibs/boost-m/releases/download/mwrap-1.92.0/boost-m-1.92.0.tar.gz",
                sha256 = "02c09eff17ef18ad911194a305d19421c2795335c9333ed936233324a9a0f2d0",
            },
        },
        macosx = {
            ["1.92.0"] = {
                url = "https://github.com/mcpplibs/boost-m/releases/download/mwrap-1.92.0/boost-m-1.92.0.tar.gz",
                sha256 = "02c09eff17ef18ad911194a305d19421c2795335c9333ed936233324a9a0f2d0",
            },
        },
        windows = {
            ["1.92.0"] = {
                url = "https://github.com/mcpplibs/boost-m/releases/download/mwrap-1.92.0/boost-m-1.92.0.tar.gz",
                sha256 = "02c09eff17ef18ad911194a305d19421c2795335c9333ed936233324a9a0f2d0",
            },
        },
    },
}
