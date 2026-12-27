-- Linux static HTTP core; ordinary JSON and compression, no TLS/DB/optional backends.
package = {
    spec = "1",
    namespace = "compat",
    name = "drogon",
    description = "Drogon asynchronous HTTP server and client (Linux static core)",
    licenses = { "MIT" },
    repo = "https://github.com/drogonframework/drogon",
    type = "package",
    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/drogonframework/drogon/archive/refs/tags/${tag}.tar.gz",
        },
    },
    xpm = { linux = { ["1.9.14"] = {
        url = {
            GLOBAL = "https://github.com/drogonframework/drogon/archive/refs/tags/v1.9.14.tar.gz",
            CN = "https://gitcode.com/mcpp-res/drogon/releases/download/1.9.14/drogon-1.9.14.tar.gz",
        },
        sha256 = "3831bfae74eb6b47965a424e5c9d593d5efa31e9f7e6a5e02d4754039facff5e",
        -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
        revision = 1,
    } } },
    mcpp = {
        language = "c++23",
        import_std = false,
        license_files = { "*/LICENSE" },
        include_dirs = { "*/lib/inc", "*/orm_lib/inc", "*/nosql_lib/redis/inc", "mcpp_generated/include" },
        sources = {
            "*/lib/src/AOPAdvice.cc",
            "*/lib/src/AccessLogger.cc",
            "*/lib/src/CacheFile.cc",
            "*/lib/src/ConfigAdapterManager.cc",
            "*/lib/src/ConfigLoader.cc",
            "*/lib/src/Cookie.cc",
            "*/lib/src/DrClassMap.cc",
            "*/lib/src/DrTemplateBase.cc",
            "*/lib/src/MiddlewaresFunction.cc",
            "*/lib/src/FixedWindowRateLimiter.cc",
            "*/lib/src/GlobalFilters.cc",
            "*/lib/src/Histogram.cc",
            "*/lib/src/Hodor.cc",
            "*/lib/src/HttpAppFrameworkImpl.cc",
            "*/lib/src/HttpBinder.cc",
            "*/lib/src/HttpClientImpl.cc",
            "*/lib/src/HttpConnectionLimit.cc",
            "*/lib/src/HttpControllerBinder.cc",
            "*/lib/src/HttpControllersRouter.cc",
            "*/lib/src/HttpFileImpl.cc",
            "*/lib/src/HttpFileUploadRequest.cc",
            "*/lib/src/HttpRequestImpl.cc",
            "*/lib/src/HttpRequestParser.cc",
            "*/lib/src/RequestStream.cc",
            "*/lib/src/HttpResponseImpl.cc",
            "*/lib/src/HttpResponseParser.cc",
            "*/lib/src/HttpServer.cc",
            "*/lib/src/HttpUtils.cc",
            "*/lib/src/HttpViewData.cc",
            "*/lib/src/IntranetIpFilter.cc",
            "*/lib/src/JsonConfigAdapter.cc",
            "*/lib/src/ListenerManager.cc",
            "*/lib/src/LocalHostFilter.cc",
            "*/lib/src/MultiPart.cc",
            "*/lib/src/MultipartStreamParser.cc",
            "*/lib/src/NotFound.cc",
            "*/lib/src/PluginsManager.cc",
            "*/lib/src/PromExporter.cc",
            "*/lib/src/RangeParser.cc",
            "*/lib/src/RateLimiter.cc",
            "*/lib/src/RealIpResolver.cc",
            "*/lib/src/SecureSSLRedirector.cc",
            "*/lib/src/Redirector.cc",
            "*/lib/src/SessionManager.cc",
            "*/lib/src/SlashRemover.cc",
            "*/lib/src/SlidingWindowRateLimiter.cc",
            "*/lib/src/StaticFileRouter.cc",
            "*/lib/src/TaskTimeoutFlag.cc",
            "*/lib/src/TokenBucketRateLimiter.cc",
            "*/lib/src/Utilities.cc",
            "*/lib/src/WebSocketClientImpl.cc",
            "*/lib/src/WebSocketConnectionImpl.cc",
            "*/lib/src/YamlConfigAdapter.cc",
            "*/lib/src/drogon_test.cc",
            "*/lib/src/SharedLibManager.cc",
            "*/lib/src/RedisClientSkipped.cc",
            "*/lib/src/RedisResultSkipped.cc",
            "*/lib/src/RedisClientManagerSkipped.cc",
            "*/lib/src/DbClientManagerSkipped.cc",
            "*/orm_lib/src/ArrayParser.cc",
            "*/orm_lib/src/Criteria.cc",
            "*/orm_lib/src/DbClient.cc",
            "*/orm_lib/src/DbClientImpl.cc",
            "*/orm_lib/src/DbClientLockFree.cc",
            "*/orm_lib/src/DbConnection.cc",
            "*/orm_lib/src/DbListener.cc",
            "*/orm_lib/src/Exception.cc",
            "*/orm_lib/src/Field.cc",
            "*/orm_lib/src/Result.cc",
            "*/orm_lib/src/Row.cc",
            "*/orm_lib/src/SqlBinder.cc",
            "*/orm_lib/src/TransactionImpl.cc",
            "*/orm_lib/src/RestfulController.cc",
        },
        cxxflags = { "-DUSE_BOOST_UUID=1", "-pthread" },
        ldflags = { "-ldl", "-pthread" },
        targets = { drogon = { kind = "lib" } },
        deps = {
            ["compat.jsoncpp"] = "1.9.8",
            ["compat.trantor"] = "1.5.29",
            ["compat.zlib"] = "^1.3.2",
            ["compat.boost-uuid"] = "1.92.0",
        },
        generated_files = {
            ["mcpp_generated/include/drogon/exports.h"] = [==[
#pragma once
#define DROGON_EXPORT
#define DROGON_NO_EXPORT
#define DROGON_DEPRECATED __attribute__((__deprecated__))
#define DROGON_DEPRECATED_EXPORT DROGON_DEPRECATED
#define DROGON_DEPRECATED_NO_EXPORT DROGON_DEPRECATED
]==],
            ["mcpp_generated/include/drogon/version.h"] = [==[
#pragma once
#define MAJOR 1
#define MINOR 9
#define PATCH 14
#define DROGON_VERSION "1.9.14"
#define DROGON_VERSION_SHA1 ""
]==],
            ["mcpp_generated/include/drogon/config.h"] = [==[
#pragma once
#define USE_POSTGRESQL 0
#define LIBPQ_SUPPORTS_BATCH_MODE 0
#define USE_MYSQL 0
#define USE_SQLITE3 0
#define HAS_STD_FILESYSTEM_PATH 1
#define COMPILATION_FLAGS "-std=c++23"
#define COMPILER_COMMAND "c++"
#if defined(__clang__)
#define COMPILER_ID "Clang"
#else
#define COMPILER_ID "GNU"
#endif
#define INCLUDING_DIRS ""
]==],
        },
    },
}
