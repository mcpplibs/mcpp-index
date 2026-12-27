#ifdef __linux__
#include <paddle_inference_api.h>
#include <cstdio>
#include <string>

int main() {
    std::string ver = paddle_infer::GetVersion();
    std::printf("Paddle Inference version: %s\n", ver.c_str());
    if (ver.find("3.3.1") == std::string::npos) {
        std::fprintf(stderr, "unexpected version: %s\n", ver.c_str());
        return 1;
    }
    paddle_infer::Config config;
    config.DisableGpu();
    config.SetCpuMathLibraryNumThreads(1);
    if (config.use_gpu()) {
        std::fprintf(stderr, "expected GPU disabled\n");
        return 1;
    }
    return 0;
}
#else
int main() { return 0; }
#endif
