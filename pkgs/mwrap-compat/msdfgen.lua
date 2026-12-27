-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.msdfgen — multi-channel signed distance field generator, core + the
-- FreeType font importer.
--
-- Shape A (C-source compat, C++ flavour) plus generated forwarding headers.
--
-- WHAT A CONSUMER SEES.
-- Upstream installs msdfgen.h, msdfgen-ext.h, core/, ext/ and
-- msdfgen/msdfgen-config.h into include/msdfgen, and msdfgen.h and
-- msdfgen-ext.h again one level up. The repository root holds more than that
-- (main.cpp, include/resource.h), so it is not on the include path:
-- `mcpp_generated/public` holds one forwarding header for each public one.
-- Both `#include <msdfgen.h>` and `#include <msdfgen/msdfgen.h>` work.
--
-- WHICH SOURCES, AND WHY NOT ALL OF ext/.
-- `core/` is dependency-free and always built. Of the four ext/ units only
-- `import-font.cpp` is here, because the other three each drag in a library
-- that is not in this index:
--
--   ext/resolve-shape-geometry.cpp   Skia
--   ext/import-svg.cpp               TinyXML2
--   ext/save-png.cpp                 libpng or LodePNG
--
-- Their HEADERS are still reachable through msdfgen-ext.h -- upstream gates
-- each behind its own macro, so the generated shim sets MSDFGEN_DISABLE_SVG
-- and MSDFGEN_DISABLE_PNG and the declarations simply are not there. Skia
-- needs no macro: its block is `#ifdef MSDFGEN_USE_SKIA`, off by default.
--
-- MSDFGEN_USE_CPP11 IS DELIBERATELY NOT SET.
-- It is not a build-only switch: it adds move constructors to `Bitmap`
-- (core/Bitmap.h:19), so it changes the layout and ABI of a type that crosses
-- the library boundary. A package cannot guarantee every consumer defines it
-- identically -- and a consumer that includes `<msdfgen.h>` directly would not
-- see a shim's definition at all -- so the two sides would silently disagree.
-- Leaving it off costs some moves and keeps one ABI.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "msdfgen",
    description = "msdfgen — multi-channel signed distance field generator (core + FreeType import)",
    licenses    = {"MIT"},
    repo        = "https://github.com/Chlumsky/msdfgen",
    type        = "package",

    xpm = {
        linux = {
            ["1.13"] = {
                url = {
                    GLOBAL = "https://github.com/Chlumsky/msdfgen/archive/refs/tags/v1.13.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/msdfgen/releases/download/1.13/msdfgen-1.13.tar.gz",
                },
                sha256 = "93cd1ad8918c1a78c5c96e82d4f4c77f0eb86c2e7e8579a0967e54196c4b7167",
                -- 1: consumers get the public headers only (mcpp_generated/public).
                revision = 1,
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language     = "c++23",
        import_std   = false,
        include_dirs = { "mcpp_generated/public" },
        -- Shape E as well as A: msdfgen reaches its OWN config header through
        -- the same prefix (`core/base.h:7` does
        -- `#include <msdfgen/msdfgen-config.h>`), and CMake generates that file
        -- from `cmake/msdfgen-config.h.in`. Without it nothing compiles at all,
        -- not even core/.
        --
        -- Generating it here rather than passing -D flags is what makes the
        -- library and its consumers agree BY CONSTRUCTION: base.h is reached
        -- from every public header, so whatever this file says is what both
        -- sides see. Flags on the package's own compile line could not do
        -- that -- they are private to this build, and a consumer including
        -- <msdfgen/msdfgen-ext.h> would disagree about which declarations
        -- exist.
        --
        -- Values follow CMakeLists.txt:233-265 for a static build with
        -- MSDFGEN_USE_SKIA=OFF, MSDFGEN_DISABLE_SVG=ON, MSDFGEN_DISABLE_PNG=ON,
        -- MSDFGEN_USE_CPP11=OFF; version from vcpkg.json (1.13.0).
        --
        -- Long-bracket strings, not `..` concatenation: the descriptor reader
        -- is a lightweight Lua parser, not an evaluator, and reads a `..`
        -- expression's continuation lines as new keys
        -- ("malformed mcpp segment near key 'ifndef'").
        generated_files = {
            ["mcpp_generated/public/msdfgen/msdfgen-config.h"] = [==[
#pragma once

#define MSDFGEN_PUBLIC
#define MSDFGEN_EXT_PUBLIC

#define MSDFGEN_VERSION 1.13.0
#define MSDFGEN_VERSION_MAJOR 1
#define MSDFGEN_VERSION_MINOR 13
#define MSDFGEN_VERSION_REVISION 0
#define MSDFGEN_COPYRIGHT_YEAR 2025

#define MSDFGEN_EXTENSIONS
#define MSDFGEN_DISABLE_SVG
#define MSDFGEN_DISABLE_PNG
]==],
            ["mcpp_generated/public/msdfgen.h"] = "#pragma once\n#include \"../../msdfgen-1.13/msdfgen.h\"\n",
            ["mcpp_generated/public/msdfgen-ext.h"] = "#pragma once\n#include \"../../msdfgen-1.13/msdfgen-ext.h\"\n",
            ["mcpp_generated/public/core/Bitmap.h"] = "#pragma once\n#include \"../../../msdfgen-1.13/core/Bitmap.h\"\n",
            ["mcpp_generated/public/core/Bitmap.hpp"] = "#pragma once\n#include \"../../../msdfgen-1.13/core/Bitmap.hpp\"\n",
            ["mcpp_generated/public/core/BitmapRef.hpp"] = "#pragma once\n#include \"../../../msdfgen-1.13/core/BitmapRef.hpp\"\n",
            ["mcpp_generated/public/core/Contour.h"] = "#pragma once\n#include \"../../../msdfgen-1.13/core/Contour.h\"\n",
            ["mcpp_generated/public/core/DistanceMapping.h"] = "#pragma once\n#include \"../../../msdfgen-1.13/core/DistanceMapping.h\"\n",
            ["mcpp_generated/public/core/EdgeColor.h"] = "#pragma once\n#include \"../../../msdfgen-1.13/core/EdgeColor.h\"\n",
            ["mcpp_generated/public/core/EdgeHolder.h"] = "#pragma once\n#include \"../../../msdfgen-1.13/core/EdgeHolder.h\"\n",
            ["mcpp_generated/public/core/MSDFErrorCorrection.h"] = "#pragma once\n#include \"../../../msdfgen-1.13/core/MSDFErrorCorrection.h\"\n",
            ["mcpp_generated/public/core/Projection.h"] = "#pragma once\n#include \"../../../msdfgen-1.13/core/Projection.h\"\n",
            ["mcpp_generated/public/core/Range.hpp"] = "#pragma once\n#include \"../../../msdfgen-1.13/core/Range.hpp\"\n",
            ["mcpp_generated/public/core/SDFTransformation.h"] = "#pragma once\n#include \"../../../msdfgen-1.13/core/SDFTransformation.h\"\n",
            ["mcpp_generated/public/core/Scanline.h"] = "#pragma once\n#include \"../../../msdfgen-1.13/core/Scanline.h\"\n",
            ["mcpp_generated/public/core/Shape.h"] = "#pragma once\n#include \"../../../msdfgen-1.13/core/Shape.h\"\n",
            ["mcpp_generated/public/core/ShapeDistanceFinder.h"] = "#pragma once\n#include \"../../../msdfgen-1.13/core/ShapeDistanceFinder.h\"\n",
            ["mcpp_generated/public/core/ShapeDistanceFinder.hpp"] = "#pragma once\n#include \"../../../msdfgen-1.13/core/ShapeDistanceFinder.hpp\"\n",
            ["mcpp_generated/public/core/SignedDistance.hpp"] = "#pragma once\n#include \"../../../msdfgen-1.13/core/SignedDistance.hpp\"\n",
            ["mcpp_generated/public/core/Vector2.hpp"] = "#pragma once\n#include \"../../../msdfgen-1.13/core/Vector2.hpp\"\n",
            ["mcpp_generated/public/core/YAxisOrientation.h"] = "#pragma once\n#include \"../../../msdfgen-1.13/core/YAxisOrientation.h\"\n",
            ["mcpp_generated/public/core/arithmetics.hpp"] = "#pragma once\n#include \"../../../msdfgen-1.13/core/arithmetics.hpp\"\n",
            ["mcpp_generated/public/core/base.h"] = "#pragma once\n#include \"../../../msdfgen-1.13/core/base.h\"\n",
            ["mcpp_generated/public/core/bitmap-interpolation.hpp"] = "#pragma once\n#include \"../../../msdfgen-1.13/core/bitmap-interpolation.hpp\"\n",
            ["mcpp_generated/public/core/contour-combiners.h"] = "#pragma once\n#include \"../../../msdfgen-1.13/core/contour-combiners.h\"\n",
            ["mcpp_generated/public/core/convergent-curve-ordering.h"] = "#pragma once\n#include \"../../../msdfgen-1.13/core/convergent-curve-ordering.h\"\n",
            ["mcpp_generated/public/core/edge-coloring.h"] = "#pragma once\n#include \"../../../msdfgen-1.13/core/edge-coloring.h\"\n",
            ["mcpp_generated/public/core/edge-segments.h"] = "#pragma once\n#include \"../../../msdfgen-1.13/core/edge-segments.h\"\n",
            ["mcpp_generated/public/core/edge-selectors.h"] = "#pragma once\n#include \"../../../msdfgen-1.13/core/edge-selectors.h\"\n",
            ["mcpp_generated/public/core/equation-solver.h"] = "#pragma once\n#include \"../../../msdfgen-1.13/core/equation-solver.h\"\n",
            ["mcpp_generated/public/core/export-svg.h"] = "#pragma once\n#include \"../../../msdfgen-1.13/core/export-svg.h\"\n",
            ["mcpp_generated/public/core/generator-config.h"] = "#pragma once\n#include \"../../../msdfgen-1.13/core/generator-config.h\"\n",
            ["mcpp_generated/public/core/msdf-error-correction.h"] = "#pragma once\n#include \"../../../msdfgen-1.13/core/msdf-error-correction.h\"\n",
            ["mcpp_generated/public/core/pixel-conversion.hpp"] = "#pragma once\n#include \"../../../msdfgen-1.13/core/pixel-conversion.hpp\"\n",
            ["mcpp_generated/public/core/rasterization.h"] = "#pragma once\n#include \"../../../msdfgen-1.13/core/rasterization.h\"\n",
            ["mcpp_generated/public/core/render-sdf.h"] = "#pragma once\n#include \"../../../msdfgen-1.13/core/render-sdf.h\"\n",
            ["mcpp_generated/public/core/save-bmp.h"] = "#pragma once\n#include \"../../../msdfgen-1.13/core/save-bmp.h\"\n",
            ["mcpp_generated/public/core/save-fl32.h"] = "#pragma once\n#include \"../../../msdfgen-1.13/core/save-fl32.h\"\n",
            ["mcpp_generated/public/core/save-rgba.h"] = "#pragma once\n#include \"../../../msdfgen-1.13/core/save-rgba.h\"\n",
            ["mcpp_generated/public/core/save-tiff.h"] = "#pragma once\n#include \"../../../msdfgen-1.13/core/save-tiff.h\"\n",
            ["mcpp_generated/public/core/sdf-error-estimation.h"] = "#pragma once\n#include \"../../../msdfgen-1.13/core/sdf-error-estimation.h\"\n",
            ["mcpp_generated/public/core/shape-description.h"] = "#pragma once\n#include \"../../../msdfgen-1.13/core/shape-description.h\"\n",
            ["mcpp_generated/public/ext/import-font.h"] = "#pragma once\n#include \"../../../msdfgen-1.13/ext/import-font.h\"\n",
            ["mcpp_generated/public/ext/import-svg.h"] = "#pragma once\n#include \"../../../msdfgen-1.13/ext/import-svg.h\"\n",
            ["mcpp_generated/public/ext/resolve-shape-geometry.h"] = "#pragma once\n#include \"../../../msdfgen-1.13/ext/resolve-shape-geometry.h\"\n",
            ["mcpp_generated/public/ext/save-png.h"] = "#pragma once\n#include \"../../../msdfgen-1.13/ext/save-png.h\"\n",
            ["mcpp_generated/public/msdfgen/msdfgen.h"] = "#pragma once\n#include \"../../../msdfgen-1.13/msdfgen.h\"\n",
            ["mcpp_generated/public/msdfgen/msdfgen-ext.h"] = "#pragma once\n#include \"../../../msdfgen-1.13/msdfgen-ext.h\"\n",
        },
        sources = {
            "*/core/*.cpp",
            "*/ext/import-font.cpp",
        },
        targets  = { ["msdfgen"] = { kind = "lib" } },
        deps     = { ["compat.freetype"] = "2.13.3" },
    },
}
