-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- GeographicLib, geodesics and map projections: the static library of src/*.cpp, as upstream's CMakeLists builds
-- it at its default precision (double). Config.h is written here with the values cmake would give. The geoid,
-- gravity and magnetic models are data files that are not part of the package; the library looks for them under
-- GEOGRAPHICLIB_DATA, as upstream's default installation does.
package = {
    spec = "1",
    namespace = "compat",
    name = "geographiclib",
    description = "GeographicLib: geodesics, map projections and earth models (static)",
    licenses = { "MIT" },
    repo = "https://github.com/geographiclib/geographiclib",
    type = "package",

    xpm = {
        linux = {
            ["2.8"] = {
                url = "https://github.com/geographiclib/geographiclib/archive/refs/tags/r2.8.tar.gz",
                sha256 = "e80ecbc81e5f1b131501c85083ecad60e0bf214069846bb0922d29036a2a405a",
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language = "c++23",
        import_std = false,
        license_files = { "*/LICENSE.txt" },
        -- The generated directory comes first: its Trigfun.hpp stands in front of the archive's.
        include_dirs = { "mcpp_generated/include", "*/include" },
        sources = { "*/src/*.cpp" },
        targets = { ["geographiclib"] = { kind = "lib" } },
        deps = {},
        generated_files = {
            ["mcpp_generated/include/GeographicLib/Trigfun.hpp"] = [==[
// mcpp/index: upstream's header uses std::vector without including <vector>, which libc++ does not bring in by
// itself (the library's own Trigfun.cpp does not compile there).
#include <vector>
#include "../../../geographiclib-r2.8/include/GeographicLib/Trigfun.hpp"
]==],
            ["mcpp_generated/include/GeographicLib/Config.h"] = [==[
#define GEOGRAPHICLIB_VERSION_STRING "2.8"
#define GEOGRAPHICLIB_VERSION_MAJOR 2
#define GEOGRAPHICLIB_VERSION_MINOR 8
#define GEOGRAPHICLIB_VERSION_PATCH 0
#ifdef _WIN32
#define GEOGRAPHICLIB_DATA "C:/ProgramData/GeographicLib"
#else
#define GEOGRAPHICLIB_DATA "/usr/local/share/GeographicLib"
#endif

/* cmake asks whether long double is wider than double: it is not with cl.exe nor on Apple's arm64. */
#if defined(__SIZEOF_LONG_DOUBLE__) && __SIZEOF_LONG_DOUBLE__ > 8
#define GEOGRAPHICLIB_HAVE_LONG_DOUBLE 1
#else
#define GEOGRAPHICLIB_HAVE_LONG_DOUBLE 0
#endif
#if defined(__BYTE_ORDER__) && __BYTE_ORDER__ == __ORDER_BIG_ENDIAN__
#define GEOGRAPHICLIB_WORDS_BIGENDIAN 1
#else
#define GEOGRAPHICLIB_WORDS_BIGENDIAN 0
#endif
#define GEOGRAPHICLIB_PRECISION 2

#if !defined(GEOGRAPHICLIB_SHARED_LIB)
#define GEOGRAPHICLIB_SHARED_LIB 0
#endif
]==],
        },
    },
}
