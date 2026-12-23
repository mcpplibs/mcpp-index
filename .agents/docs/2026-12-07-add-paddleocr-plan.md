# Add PaddleOCR (`mcpplibs.mwrap.paddleocr`) and Foundation Compat Packages

## Scope & Architecture (Approach A)

Upstream `PaddlePaddle/PaddleOCR` (`v3.8.0`) ships its C++ inference pipeline under `deploy/cpp_infer/` (`src/{api,base,common,modules,pipelines,utils}`), which depends on:
- **Paddle Inference C++ SDK** (not previously in `mcpp-index`) -> added as `compat.paddle-inference@3.3.1` (`pkgs/compat/paddle-inference.lua`)
- **Clipper / polyclipping 6.4.2** (not previously in `mcpp-index`) -> added as `compat.polyclipping@6.4.2` (`pkgs/compat/polyclipping.lua`)
- Existing index packages: `mcpplibs.mwrap.opencv@5.0.0.1`, `compat.abseil@20250512.1`, `nlohmann.json@3.12.0`

## Key Engineering Decisions

1. **Eliminating `yaml-cpp` symbol duplication**: `libpaddle_inference.so` already exports `YAML::` symbols. `compat.paddle-inference` exposes `paddle_inference/third_party/install/yaml-cpp/include` and `paddleocr-m` omits `compat.yaml-cpp`, eliminating 371 duplicate `YAML::` symbols at link time.
2. **Linux `RUNPATH` & `runtime closure`**: `compat.paddle-inference` consolidates `mklml`, `onednn`, `openvino`, and `tbb` shared libraries into `paddle_inference/paddle/lib/`, adds `libdnnl.so -> libdnnl.so.3`, and links `-ldnnl -liomp5 -lopenvino -lopenvino_paddle_frontend -ltbb` in `runtime.libraries` so consumer executables carry direct `NEEDED` + `RPATH` entries.
3. **GCC 16 C++23 compatibility**: `compat.paddle-inference` inserts `#include <cstdint>` in `paddle_api.h` during `install()`. `paddleocr-m` records `patches/0001-gcc16-headers.patch` (`<cstdint>` in `ilogger.h`, `<set>` in `utility.h`) and forwards `<opencv2/opencv.hpp>` (`core`, `geometry`, `imgproc`, `imgcodecs`), `polyclipping/clipper.hpp`, and `third_party/nlohmann/json.hpp` in `port/include/`.
4. **Module & Template**: `mcpplibs.mwrap.paddleocr` (`src/paddleocr.cppm`) exports `PaddleOCR`, `PaddleOCRParams`, `OCRPipelineParams`, `TextDetection*`, `TextRecognition*`, `DocPreprocessor*`, `DocImgOrientationClassification*`, `TextLineOrientationClassification*`, `TextImageUnwarping*`, `BaseCVResult`, `BasePipeline`, `BasePredictor`, and `Utility`. `templates/default/` provides a weight-free starter project with `cxx_runtime = "toolchain-coupled"`.

## Local Verification (`mcpp 2026.12.13.2`)

- `mcpp xpkg parse pkgs/compat/polyclipping.lua` -> `parse OK`
- `bash tools/ci/run_members.sh polyclipping` -> `test result ok. 1 passed; 0 failed`
- `mcpp xpkg parse pkgs/compat/paddle-inference.lua` -> `parse OK`
- `bash tools/ci/run_members.sh paddle-inference` -> `test result ok. 1 passed; 0 failed` (`Paddle Inference version: version: 3.3.1`)
- `compat.paddle-inference` lands Linux-only with `platform_versions_diverge = true`; the consumer member gates the dependency with `[target.'cfg(linux)'.dependencies.compat]`.
- The official Linux SDK is gcc/libstdc++. `compat.paddle-inference` declares `linux.requires = { "mcpp:c++-abi=libstdc++" }`; the `paddle-inference` member pins `[toolchain] linux = "gcc@16.1.0"` so the LLVM CI leg still builds it.

## Handoff Steps for Maintainers

1. Review and merge `compat.polyclipping` and `compat.paddle-inference` (add Windows/macOS entries or `platform_versions_diverge = true` if Linux-only initially).
2. Create `https://github.com/mcpplibs/paddleocr-m` from the `paddleocr-m/` prototype and publish tag `mwrap-3.8.0` with `paddleocr-m-3.8.0.tar.gz`.
3. Add `pkgs/mwrap/paddleocr.lua` (referencing the `mwrap-3.8.0` tarball + `sha256`) and register `tests/members/mwrap/paddleocr-cpu` in `mcpp.toml`.
