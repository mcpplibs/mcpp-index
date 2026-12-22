#include <curl/curl.h>

#include <cstdio>

int main() {
    if (curl_global_init(CURL_GLOBAL_DEFAULT) != CURLE_OK) return 1;

    const auto* info = curl_version_info(CURLVERSION_NOW);
    const bool http2 = info && (info->features & CURL_VERSION_HTTP2) != 0;
    CURL* handle = curl_easy_init();
    const bool configured = handle &&
        curl_easy_setopt(handle, CURLOPT_HTTP_VERSION, CURL_HTTP_VERSION_2TLS) == CURLE_OK;
    if (handle) curl_easy_cleanup(handle);
    curl_global_cleanup();

    if (!http2 || !configured) {
        std::fprintf(stderr, "libcurl HTTP/2 support is unavailable\n");
        return 2;
    }
    std::puts("libcurl reports HTTP/2 and accepts CURL_HTTP_VERSION_2TLS");
    return 0;
}
