import std;
import mcpplibs.tinyhttps;

int main() {
    using namespace mcpplibs::tinyhttps;
    // 0.3.6: Winsock is started at the first socket, wherever that is, so
    // the first request on Windows no longer fails with nothing saying why.
    // Read before any request runs (the sends below start it too): the flag
    // is false, then true after the call, which is idempotent.
    const bool notStarted = !Socket::platform_started();
    Socket::ensure_platform_started();
    Socket::ensure_platform_started();
    const bool started = Socket::platform_started();

    const auto request = HttpRequest::post("https://example.invalid/data", "{\"ok\":true}");
    const auto proxy = parse_proxy_url("http://127.0.0.1:8088/path");
    const auto chunk = parse_chunk_size_line("1a");
    const auto invalid_chunk = parse_chunk_size_line("1x");

    // 0.3.0: a status line must be one. The rejected string is the exact input
    // from mcpplibs/tinyhttps#15, where leftover body bytes were mined for
    // digits and reported as an ordinary 999.
    const auto status = parse_status_line("HTTP/1.1 200 OK");
    const auto not_a_status = parse_status_line("BBBB 999 XHTTP/1.1 200 OK");

    // 0.3.0: adding fields to this aggregate left four-initialiser
    // brace-initialisation working, which is the whole compatibility claim.
    HttpResponse response{204, "No Content", {}, {}};

    // 0.3.4: a stop token on all three entry points. One stopped before the
    // call ends it before anything is sent, so this needs no network and no
    // listener; the result says why without anyone matching text.
    std::stop_source stopped;
    stopped.request_stop();
    HttpClient client;
    HttpRequest get;
    get.url = "https://example.invalid/";
    const auto cancelled = client.send(get, stopped.get_token());
    const auto cancelledDownload = client.download_to_file(
        "https://example.invalid/file", "tinyhttps-unused", nullptr, nullptr,
        stopped.get_token());
    // 0.3.5: roots added to the default store, empty unless set, and a TLS
    // handshake that has a time limit. The pointer names the new parameter,
    // which is the one source change the release asks of anyone.
    HttpClientConfig extra;
    const bool extraUnset = extra.extraCaFile.empty();
    extra.extraCaFile = "/etc/corp/root-ca.pem";
    HttpClient withExtra(extra);
    bool (TlsSocket::*connectOver)(Socket&&, const char*, bool, int) = &TlsSocket::connect_over;
    // 0.3.7: a request body streamed from a source of known length, read by
    // offset; one that is set beside `body` is refused before anything is sent,
    // so this needs no network either. The idle bound is the socket's own.
    BodySource source;
    source.size = 3;
    source.read = [](std::int64_t offset, std::span<char> out) -> std::int64_t {
        const std::string_view bytes = "abc";
        const auto n = std::min<std::int64_t>(static_cast<std::int64_t>(bytes.size()) - offset, static_cast<std::int64_t>(out.size()));
        std::copy_n(bytes.data() + offset, n, out.data());
        return n;
    };
    HttpRequest both;
    both.method = Method::PUT;
    both.url = "https://example.invalid/upload";
    both.body = "inline";
    both.bodySource = source;
    const auto refused = client.send(both);
    const bool noFile = !BodySource::file("tinyhttps-no-such-file").has_value();
    Socket idle;
    idle.set_idle_timeout(500);
    const bool ok = request.method == Method::POST
                 && request.url == "https://example.invalid/data"
                 && request.body == "{\"ok\":true}"
                 && request.headers.at("Content-Type") == "application/json"
                 && proxy.host == "127.0.0.1"
                 && proxy.port == 8088
                 && chunk == 26
                 && !invalid_chunk.has_value()
                 && status.has_value()
                 && status->code == 200
                 && status->text == "OK"
                 && !not_a_status.has_value()
                 && response.bodyComplete          // 0.3.0, defaults to true
                 && response.bodyError.empty()
                 && response.ok()
                 && !response.cancelled            // 0.3.4, defaults to false
                 && cancelled.cancelled
                 && cancelled.statusCode == 0
                 && !cancelled.ok()
                 && cancelledDownload.cancelled
                 && !cancelledDownload.ok()
                 && extraUnset                     // 0.3.5
                 && extra.extraCaFile == "/etc/corp/root-ca.pem"
                 && connectOver != nullptr
                 && notStarted                      // 0.3.6
                 && started
                 && refused.statusCode == 0         // 0.3.7
                 && refused.statusText == "A request has a body or a body source, not both"
                 && noFile
                 && !idle.idle_timeout_hit()
                 && std::ranges::contains(ca_bundle_paths(""), "/etc/ssl/ca-bundle.pem");   // 0.3.8: openSUSE
    return ok ? 0 : 1;
}
