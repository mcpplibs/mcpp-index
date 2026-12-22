#include <SKL/HALO/CABI/Halo.h>

#define VIEW(text) ((halo_string_view){(text), sizeof(text) - 1U})

int main() {
    if (halo_abi_version() != HALO_CAPI_ABI_VERSION) return 1;
    if (halo_error_domain() != HALO_ERROR_DOMAIN_ID) return 2;

    halo_config config{};
    config.abi_version = HALO_CAPI_ABI_VERSION;
    config.struct_size = sizeof(config);
    config.emergency_enabled = 0;

    halo_runtime *runtime = nullptr;
    if (!halo_status_ok(halo_runtime_create(&config, &runtime)) || runtime == nullptr) return 3;
    if (!halo_status_ok(halo_runtime_start(runtime))) return 4;

    halo_sink_desc sink{};
    sink.abi_version = HALO_CAPI_ABI_VERSION;
    sink.struct_size = sizeof(sink);
    sink.kind = HALO_SINK_NULL;
    sink.name = VIEW("null");
    sink.min_level = HALO_LEVEL_TRACE;
    halo_sink_id sink_id = 0;
    if (!halo_status_ok(halo_register_sink(runtime, &sink, &sink_id))) return 5;

    halo_string_view names[] = {VIEW("null")};
    halo_logger_desc logger{};
    logger.abi_version = HALO_CAPI_ABI_VERSION;
    logger.struct_size = sizeof(logger);
    logger.name = VIEW("halo.capi.consumer");
    logger.sink_names = names;
    logger.sink_count = 1;
    logger.level = HALO_LEVEL_TRACE;
    halo_logger_id logger_id = 0;
    if (!halo_status_ok(halo_register_logger(runtime, &logger, &logger_id))) return 6;

    halo_arg args[1]{};
    args[0].kind = HALO_ARG_INT64;
    args[0].value.int64_value = 42;
    if (!halo_status_ok(halo_log(runtime, logger_id, HALO_LEVEL_INFO, VIEW("test"),
                                VIEW("value {}"), args, 1))) {
        return 7;
    }
    if (!halo_status_ok(halo_runtime_flush_all(runtime, 2000))) return 8;
    if (!halo_status_ok(halo_runtime_shutdown(runtime, 2000))) return 9;
    halo_runtime_destroy(runtime);
    return 0;
}
