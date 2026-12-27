-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- prometheus-cpp, the Prometheus client library for C++: core (metrics, registry, text format) and pull (the
-- Exposer, an HTTP server over compat.civetweb and compat.civetweb-cpp, with gzip by compat.zlib), from the source
-- lists of upstream's CMakeLists. The release asset with its submodules is fetched; the copies under 3rdparty/ are
-- not built. Consumers see <prometheus/...>.
--
--   push      the Gateway class (<prometheus/gateway.h>), which pushes to a Pushgateway with compat.curl.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "prometheus_cpp",
    description = "prometheus-cpp: Prometheus client library for C++ (static)",
    licenses    = { "MIT" },
    repo        = "https://github.com/jupp0r/prometheus-cpp",
    type        = "package",

    xpm = {
        linux = {
            ["1.3.0"] = {
                url = {
                    GLOBAL = "https://github.com/jupp0r/prometheus-cpp/releases/download/v1.3.0/prometheus-cpp-with-submodules.tar.gz",
                    CN = "https://gitcode.com/mcpp-res-1/prometheus_cpp/releases/download/1.3.0/prometheus_cpp-1.3.0.tar.gz",
                },
                sha256 = "62bc2cc9772db2314dbaae506ae2a75c8ee897dab053d8729e86a637b018fdb6",
                -- 1: added CN mirror (gitcode mcpp-res-1); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language             = "c++23",
        import_std           = false,
        license_files        = { "*/LICENSE" },
        generated_files      = {
            ["mcpp_generated/public/prometheus/detail/core_export.h"] = [==[
// What CMake's generate_export_header writes for a static library.
#ifndef PROMETHEUS_CPP_CORE_EXPORT_H
#define PROMETHEUS_CPP_CORE_EXPORT_H
#define PROMETHEUS_CPP_CORE_EXPORT
#endif
]==],
            ["mcpp_generated/public/prometheus/detail/pull_export.h"] = [==[
// What CMake's generate_export_header writes for a static library.
#ifndef PROMETHEUS_CPP_PULL_EXPORT_H
#define PROMETHEUS_CPP_PULL_EXPORT_H
#define PROMETHEUS_CPP_PULL_EXPORT
#endif
]==],
            ["mcpp_generated/public/prometheus/detail/push_export.h"] = [==[
// What CMake's generate_export_header writes for a static library.
#ifndef PROMETHEUS_CPP_PUSH_EXPORT_H
#define PROMETHEUS_CPP_PUSH_EXPORT_H
#define PROMETHEUS_CPP_PUSH_EXPORT
#endif
]==],
        },
        -- core/, pull/, push/ and util/include hold prometheus/ alone; util's holds detail/base64.h only.
        include_dirs         = { "mcpp_generated/public", "*/core/include", "*/pull/include", "*/push/include",
                                 "*/util/include" },
        private_include_dirs = { "*/util/include" },
        sources              = {
            "*/core/src/check_names.cc",
            "*/core/src/counter.cc",
            "*/core/src/detail/builder.cc",
            "*/core/src/detail/ckms_quantiles.cc",
            "*/core/src/detail/time_window_quantiles.cc",
            "*/core/src/detail/utils.cc",
            "*/core/src/family.cc",
            "*/core/src/gauge.cc",
            "*/core/src/histogram.cc",
            "*/core/src/info.cc",
            "*/core/src/registry.cc",
            "*/core/src/serializer.cc",
            "*/core/src/summary.cc",
            "*/core/src/text_serializer.cc",
            "*/pull/src/basic_auth.cc",
            "*/pull/src/endpoint.cc",
            "*/pull/src/exposer.cc",
            "*/pull/src/handler.cc",
            "*/pull/src/metrics_collector.cc",
        },
        cxxflags             = { "-DHAVE_ZLIB" },
        deps = { ["compat.civetweb"] = "1.16", ["compat.civetweb-cpp"] = "1.16", ["compat.zlib"] = "^1.3.2" },
        features = {
            ["push"] = {
                sources = {
                    "*/push/src/gateway.cc",
                    "*/push/src/detail/curl_wrapper.cc",
                    "*/push/src/detail/label_encoder.cc",
                },
                deps = { ["compat.curl"] = "8.21.0" },
            },
        },
        linux = {
            cxxflags = { "-pthread" },
            ldflags  = { "-pthread" },
        },
        windows = {
            cxxflags = { "-D_CRT_SECURE_NO_WARNINGS", "-DNOMINMAX" },
        },
    },
}
