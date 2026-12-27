-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- Howard Hinnant's date: the calendar headers and the time-zone library (src/tz.cpp). Nothing is downloaded at run
-- time (HAS_REMOTE_API=0, no libcurl). Linux and macOS read the operating system's zoneinfo (USE_OS_TZDB=1).
-- Windows has none: the library reads IANA's text files and CLDR's windowsZones.xml from the directory that
-- date::set_install names (USE_OS_TZDB=0), which the program provides.
package = {
    spec = "1",
    namespace = "compat",
    name = "date",
    description = "Howard Hinnant's date and time-zone library (static; no run-time download)",
    licenses = { "MIT" },
    repo = "https://github.com/HowardHinnant/date",
    type = "package",

    xpm = {
        linux = {
            ["3.0.6"] = {
                url = "https://github.com/HowardHinnant/date/archive/refs/tags/v3.0.6.tar.gz",
                sha256 = "19f393877190e346ecbded5df4bbbb9bbfcc5aa57008becafeaacf5ea32d210b",
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language = "c++23",
        import_std = false,
        license_files = { "*/LICENSE.txt" },
        -- Consumers get upstream's public headers and no internal one (tz_private.h), each through a header in
        -- mcpp_generated/public. date/tz.h and date/ptz.h there first choose the settings the library was built
        -- with. ptz.h is not in upstream's install list; its own text addresses users, so it is given too.
        include_dirs = { "mcpp_generated/public", "*/include" },
        private_include_dirs = { "*/include" },
        sources = { "*/src/tz.cpp" },
        targets = { ["date"] = { kind = "lib" } },
        deps = {},
        linux = {
            cxxflags = { "-DUSE_OS_TZDB=1", "-DHAS_REMOTE_API=0", "-pthread" },
            ldflags  = { "-pthread" },
        },
        macosx = {
            cxxflags = { "-DUSE_OS_TZDB=1", "-DHAS_REMOTE_API=0" },
        },
        windows = {
            cxxflags = { "-DUSE_OS_TZDB=0", "-DHAS_REMOTE_API=0", "-D_CRT_SECURE_NO_WARNINGS" },
            runtime = { libraries = { "ole32", "shell32", "advapi32" } },
        },
        generated_files = {
            ["mcpp_generated/public/date/date.h"] = '#include "../../../date-3.0.6/include/date/date.h"\n',
            ["mcpp_generated/public/date/islamic.h"] = '#include "../../../date-3.0.6/include/date/islamic.h"\n',
            ["mcpp_generated/public/date/iso_week.h"] = '#include "../../../date-3.0.6/include/date/iso_week.h"\n',
            ["mcpp_generated/public/date/julian.h"] = '#include "../../../date-3.0.6/include/date/julian.h"\n',
            ["mcpp_generated/public/date/solar_hijri.h"] = '#include "../../../date-3.0.6/include/date/solar_hijri.h"\n',
            ["mcpp_generated/public/date/tz.h"] = [==[
// mcpp/index: the time zone database this build of compat.date uses, then upstream's <date/tz.h>.
#pragma once
#ifndef USE_OS_TZDB
#ifdef _WIN32
#define USE_OS_TZDB 0
#else
#define USE_OS_TZDB 1
#endif
#endif
#ifndef HAS_REMOTE_API
#define HAS_REMOTE_API 0
#endif
#include "../../../date-3.0.6/include/date/tz.h"
]==],
            ["mcpp_generated/public/date/ptz.h"] = [==[
// mcpp/index: Posix::time_zone over date's types (not std::chrono's), as tz.cpp is built, then upstream's <date/ptz.h>.
#pragma once
#ifndef HAS_CHRONO_20
#define HAS_CHRONO_20 0
#endif
#include "../../../date-3.0.6/include/date/ptz.h"
]==],
        },
    },
}
