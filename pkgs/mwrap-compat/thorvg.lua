-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.thorvg — ThorVG 1.1.3 CPU rasterizer, Lottie loader and optional desktop OpenGL (static, MIT).
--
-- Form B source-built package targeting ThorVG's CPU engine + raw + Lottie
-- loader subset (40 translation units). Both `src/renderer/cpu_engine/tvgSwRasterSimd.cpp`
-- (architecture-specific AVX2/NEON intrinsics) and `src/loaders/lottie/jerryscript/**`
-- (optional JS expression engine) are explicitly excluded.
--
-- Configuration header (`mcpp_generated/config.h`) defines:
--   THORVG_VERSION_STRING "1.1.3"
--   THORVG_CPU_ENGINE_SUPPORT 1
--   THORVG_LOTTIE_LOADER_SUPPORT 1
-- The opengl feature adds the GPU common code and the desktop GL engine. ThorVG loads GL at run time.
--
-- `inc/thorvg.h` decorates public APIs with `__declspec(dllimport)` on Windows
-- unless `TVG_STATIC` is defined, so `TVG_STATIC` must reach both ThorVG's
-- own translation units and every consumer. Base-level `defines` is private
-- to the package's own units, whereas an active feature's `defines` reaches
-- both package units and downstream consumers; `default` implies `staticlib`
-- unconditionally (the `compat.curl` / `compat.xz` / `compat.fribidi` pattern).
--
-- Internal source directories and `mcpp_generated` are declared in BOTH
-- `include_dirs` and `private_include_dirs` inside each platform block
-- (`linux`, `macosx`, `windows`) because base-level `private_include_dirs` is
-- inert; consumers see only `*/inc` (`<thorvg.h>`).
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "thorvg",
    description = "ThorVG 1.1.3 — vector graphics and Lottie rendering engine (CPU, Lottie and optional OpenGL), MIT",
    licenses    = { "MIT" },
    repo        = "https://github.com/thorvg/thorvg",
    type        = "package",

    xpm = {
        linux = {
            ["1.1.3"] = {
                url    = {
                    GLOBAL = "https://github.com/thorvg/thorvg/archive/refs/tags/v1.1.3.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/thorvg/releases/download/1.1.3/thorvg-1.1.3.tar.gz",
                },
                sha256 = "ba9957aeeadb4151d4486f11c638ae118c00210fa4906daa7b30143aa341e690",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                -- 2: consumers get the public headers only (mcpp_generated/public), and RapidJSON has its own
                -- namespace.
                -- 3: optional desktop OpenGL renderer.
                revision = 3,
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language      = "c++23",
        import_std    = false,
        license_files = { "*/LICENSE" },
        -- thorvg.h and, as upstream installs it beside it, thorvg_lottie.h.
        include_dirs  = { "mcpp_generated/public", "*/inc" },
        features      = {
            ["default"]   = { implies = { "staticlib" } },
            ["staticlib"] = { defines = { "TVG_STATIC" } },
            ["opengl"] = {
                sources = {
                    "*/src/renderer/gpu_engine/tvgGpuCommon.cpp",
                    "*/src/renderer/gpu_engine/gl/*.cpp",
                },
            },
        },

        generated_files = {
            ["mcpp_generated/public/thorvg_lottie.h"] = "#pragma once\n#include \"../../thorvg-1.1.3/src/loaders/lottie/thorvg_lottie.h\"\n",
            ["mcpp_generated/config.h"] = [==[
#pragma once

#define THORVG_VERSION_STRING "1.1.3"
#define THORVG_CPU_ENGINE_SUPPORT 1
#define THORVG_LOTTIE_LOADER_SUPPORT 1
#ifdef MCPP_FEATURE_OPENGL
#define THORVG_GL_ENGINE_SUPPORT 1
#define THORVG_GL_TARGET_GL 1
#endif
]==],
        },

        sources = {
            -- src/common (3 TUs)
            "*/src/common/tvgCompressor.cpp",
            "*/src/common/tvgMath.cpp",
            "*/src/common/tvgStr.cpp",

            -- src/renderer (14 TUs)
            "*/src/renderer/tvgAccessor.cpp",
            "*/src/renderer/tvgAnimation.cpp",
            "*/src/renderer/tvgCanvas.cpp",
            "*/src/renderer/tvgFill.cpp",
            "*/src/renderer/tvgInitializer.cpp",
            "*/src/renderer/tvgLoaderMgr.cpp",
            "*/src/renderer/tvgPaint.cpp",
            "*/src/renderer/tvgPicture.cpp",
            "*/src/renderer/tvgRender.cpp",
            "*/src/renderer/tvgSaver.cpp",
            "*/src/renderer/tvgScene.cpp",
            "*/src/renderer/tvgShape.cpp",
            "*/src/renderer/tvgTaskScheduler.cpp",
            "*/src/renderer/tvgText.cpp",

            -- src/renderer/cpu_engine (12 TUs; excludes tvgSwRasterSimd.cpp)
            "*/src/renderer/cpu_engine/tvgSwBlendOp.cpp",
            "*/src/renderer/cpu_engine/tvgSwFill.cpp",
            "*/src/renderer/cpu_engine/tvgSwImage.cpp",
            "*/src/renderer/cpu_engine/tvgSwMemPool.cpp",
            "*/src/renderer/cpu_engine/tvgSwPostEffect.cpp",
            "*/src/renderer/cpu_engine/tvgSwRaster.cpp",
            "*/src/renderer/cpu_engine/tvgSwRasterCore.cpp",
            "*/src/renderer/cpu_engine/tvgSwRenderer.cpp",
            "*/src/renderer/cpu_engine/tvgSwRle.cpp",
            "*/src/renderer/cpu_engine/tvgSwShape.cpp",
            "*/src/renderer/cpu_engine/tvgSwStroke.cpp",
            "*/src/renderer/cpu_engine/tvgSwUtil.cpp",

            -- src/loaders/raw (1 TU)
            "*/src/loaders/raw/tvgRawLoader.cpp",

            -- src/loaders/lottie (10 TUs; excludes jerryscript/**)
            "*/src/loaders/lottie/tvgLottieAnimation.cpp",
            "*/src/loaders/lottie/tvgLottieBuilder.cpp",
            "*/src/loaders/lottie/tvgLottieExpressions.cpp",
            "*/src/loaders/lottie/tvgLottieInterpolator.cpp",
            "*/src/loaders/lottie/tvgLottieLoader.cpp",
            "*/src/loaders/lottie/tvgLottieModel.cpp",
            "*/src/loaders/lottie/tvgLottieModifier.cpp",
            "*/src/loaders/lottie/tvgLottieParser.cpp",
            "*/src/loaders/lottie/tvgLottieParserHandler.cpp",
            "*/src/loaders/lottie/tvgLottieProperty.cpp",
        },

        linux = {
            include_dirs = {
                "mcpp_generated",
                "*/src/common",
                "*/src/renderer",
                "*/src/renderer/cpu_engine",
                "*/src/renderer/gpu_engine",
                "*/src/renderer/gpu_engine/gl",
                "*/src/loaders/raw",
                "*/src/loaders/lottie",
            },
            private_include_dirs = {
                "mcpp_generated",
                "*/src/common",
                "*/src/renderer",
                "*/src/renderer/cpu_engine",
                "*/src/renderer/gpu_engine",
                "*/src/renderer/gpu_engine/gl",
                "*/src/loaders/raw",
                "*/src/loaders/lottie",
            },
            cxxflags = { "-fPIC", "-fvisibility=hidden", "-Drapidjson=tvg_rapidjson" },
            ldflags  = { "-lm", "-lpthread" },
        },
        macosx = {
            include_dirs = {
                "mcpp_generated",
                "*/src/common",
                "*/src/renderer",
                "*/src/renderer/cpu_engine",
                "*/src/renderer/gpu_engine",
                "*/src/renderer/gpu_engine/gl",
                "*/src/loaders/raw",
                "*/src/loaders/lottie",
            },
            private_include_dirs = {
                "mcpp_generated",
                "*/src/common",
                "*/src/renderer",
                "*/src/renderer/cpu_engine",
                "*/src/renderer/gpu_engine",
                "*/src/renderer/gpu_engine/gl",
                "*/src/loaders/raw",
                "*/src/loaders/lottie",
            },
            cxxflags = { "-fPIC", "-fvisibility=hidden", "-Drapidjson=tvg_rapidjson" },
            ldflags  = { "-lm" },
        },
        windows = {
            include_dirs = {
                "mcpp_generated",
                "*/src/common",
                "*/src/renderer",
                "*/src/renderer/cpu_engine",
                "*/src/renderer/gpu_engine",
                "*/src/renderer/gpu_engine/gl",
                "*/src/loaders/raw",
                "*/src/loaders/lottie",
            },
            private_include_dirs = {
                "mcpp_generated",
                "*/src/common",
                "*/src/renderer",
                "*/src/renderer/cpu_engine",
                "*/src/renderer/gpu_engine",
                "*/src/renderer/gpu_engine/gl",
                "*/src/loaders/raw",
                "*/src/loaders/lottie",
            },
            cxxflags = { "-DNOMINMAX", "-DWIN32_LEAN_AND_MEAN", "-Drapidjson=tvg_rapidjson" },
        },

        targets = { thorvg = { kind = "lib" } },
        deps    = {},
    },
}
