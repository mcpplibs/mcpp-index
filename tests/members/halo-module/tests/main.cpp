import std.compat;
import skl.halo;
import skl.halo.host;

int main() {
    using namespace skl::halo;
    static_assert(HALO_MODULE_ID == 0X004);
    static_assert(static_cast<std::uint8_t>(Level::critical) == 5);

    Config config;
    config.backend_thread_name = "HALO_TEST";
    config.emergency_enabled = false;
    auto created = Runtime::create(std::move(config));
    if (!created) return 1;
    auto runtime = std::move(created).value();
    if (!runtime->start().ok()) return 2;

    SinkDesc sink_desc;
    sink_desc.name = "null";
    sink_desc.kind = SinkDesc::Kind::null_sink;
    sink_desc.min_level = Level::trace;
    if (!runtime->create_sink(std::move(sink_desc))) return 3;

    LoggerDesc logger_desc;
    logger_desc.name = "halo.consumer";
    logger_desc.level = Level::trace;
    logger_desc.sink_names = {"null"};
    auto logger = runtime->create_logger(std::move(logger_desc));
    if (!logger) return 4;

    if (!host::log_info(logger.value(), "test", "value {}", 42)) return 5;
    if (!runtime->flush(FlushScope::all(), std::chrono::milliseconds{2000}).ok()) return 6;
    if (!runtime->is_running()) return 7;
    if (!runtime->shutdown(std::chrono::milliseconds{2000}).ok()) return 8;
    return 0;
}
