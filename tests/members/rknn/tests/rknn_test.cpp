#if defined(__linux__) && defined(__aarch64__)
#include <rknn_api.h>
#include <rknn_custom_op.h>
#include <rknn_matmul_api.h>
#include <Float16.h>
#include <cstdio>

int main() {
    static_assert(RKNN_QUERY_SDK_VERSION == 5, "RKNN API 2.3.2 query enum");
    static_assert(sizeof(rknpu2::float16) == 2, "Float16.h half type size");

    // No model is supplied: rknn_init must reject the call with an error code
    // (on a board without the RKNPU driver it also fails here) and must not
    // report success. This proves librknnrt.so is loaded and its C ABI works.
    rknn_context ctx = 0;
    int ret = rknn_init(&ctx, nullptr, 0, 0, nullptr);
    std::printf("rknn_init(no model) = %d\n", ret);
    if (ret == 0) {
        rknn_destroy(ctx);
        std::fprintf(stderr, "rknn_init unexpectedly succeeded without a model\n");
        return 1;
    }
    return 0;
}
#else
int main() { return 0; }
#endif
