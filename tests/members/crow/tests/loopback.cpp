#include <crow.h>

#include <chrono>
#include <iostream>
#include <string>

namespace {

struct MarkResponse {
    struct context {};

    void before_handle(crow::request&, crow::response&, context&) {}

    void after_handle(crow::request&, crow::response& res, context&) {
        res.set_header("X-Crow-Test", "middleware");
    }
};

std::string get_health(unsigned short port) {
    namespace asio = boost::asio;
    asio::io_context io;
    asio::ip::tcp::socket socket(io);
    socket.connect({asio::ip::address_v4::loopback(), port});

    const std::string request =
        "GET /api/health/42 HTTP/1.1\r\nHost: localhost\r\nConnection: close\r\n\r\n";
    asio::write(socket, asio::buffer(request));

    std::string response;
    boost::system::error_code ec;
    char buf[1024];
    for (;;) {
        const auto size = socket.read_some(asio::buffer(buf), ec);
        response.append(buf, size);
        if (ec == asio::error::eof) return response;
        if (ec) throw boost::system::system_error(ec);
    }
}

}  // namespace

int main() {
    using namespace std::chrono_literals;
    crow::Blueprint api("api");
    crow::App<MarkResponse> app;
    CROW_BP_ROUTE(api, "/health/<int>")([](int id) {
        crow::json::wvalue json;
        json["id"] = id;
        return json;
    });
    app.register_blueprint(api);
    auto server = app.bindaddr("127.0.0.1").port(0).concurrency(2).signal_clear().run_async();

    bool ok = false;
    try {
        if (app.wait_for_server_start(5s) == std::cv_status::no_timeout && app.port() != 0) {
            const auto response = get_health(app.port());
            const auto body = response.find("\r\n\r\n");
            const auto json = body == std::string::npos ? crow::json::rvalue{} :
                                                          crow::json::load(response.substr(body + 4));
            ok = response.starts_with("HTTP/1.1 200 ") &&
                 response.find("X-Crow-Test: middleware") != std::string::npos &&
                 json && json.has("id") && json["id"].i() == 42;
            if (!ok) std::cerr << "Unexpected Crow response:\n" << response << '\n';
        } else {
            std::cerr << "Crow did not start on an ephemeral loopback port\n";
        }
    } catch (const std::exception& e) {
        std::cerr << "Crow loopback failed: " << e.what() << '\n';
    }

    app.stop();
    server.get();
    return ok ? 0 : 1;
}
