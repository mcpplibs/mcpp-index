-- Immutable upstream-aligned mwrap source release (boost-m mwrap-1.92.0.2).
-- GLOBAL only for 1.92.0.1 and 1.92.0.2: the CN mirror is a later step; the
-- plain string form is what the lint allows until then (docs/cn-mirror.md).
--
-- 1.92.0.2 (wrapper revision): adds 69 assignable Boost.Asio compile-time
-- `[defines.*]` macros, optional Linux `asio.io-uring` (`compat.liburing` 2.15)
-- and `asio.compilation` (header-only vs separate compilation) gated mutex
-- groups, inline version namespace export macros across Asio/Beast/MQTT5,
-- `[target.windows.runtime].libraries` propagation, and conditional export and
-- compatibility fixes across Asio/Beast/Cobalt/MQTT5/Process (requires
-- mcpp >= 2026.12.20.1). Upstream Boost stays at 1.92.0.
--
-- 1.92.0.1 (wrapper revision): drops the default feature set (every feature is
-- explicit), splits `numeric` into `numeric.{conversion,interval,odeint,ublas}`
-- (keeping `numeric` as a thin compatibility aggregate), adds gated backend
-- mutex groups for Asio/Regex/Log (requires mcpp >= 2026.12.18.1), adds native
-- MSVC 14.52 and Linux arm64 LLVM CI coverage, and fixes Boost.Math
-- cstdfloat_cmath.hpp under Clang + modern libstdc++. Upstream Boost stays at
-- 1.92.0.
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
            ["1.92.0.2"] = {
                url = "https://github.com/mcpplibs/boost-m/releases/download/mwrap-1.92.0.2/boost-m-1.92.0.2.tar.gz",
                sha256 = "10b35fd04627343166f6ef600b8020725a8e68b418ed18098b005646a03bd43a",
            },
            ["1.92.0.1"] = {
                url = "https://github.com/mcpplibs/boost-m/releases/download/mwrap-1.92.0.1/boost-m-1.92.0.1.tar.gz",
                sha256 = "88cf11602f73ae3b889cd949ba70951f852db38d215ff58bf50d561800c98b7f",
            },
            ["1.92.0"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/boost-m/releases/download/mwrap-1.92.0/boost-m-1.92.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mwrap-boost/releases/download/1.92.0/mwrap-boost-1.92.0.tar.gz",
                },
                sha256 = "02c09eff17ef18ad911194a305d19421c2795335c9333ed936233324a9a0f2d0",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },
}
