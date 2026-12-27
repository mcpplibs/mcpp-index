#if defined(__linux__)
#include <drogon/drogon.h>
#include <trantor/net/EventLoop.h>

#include <functional>
#include <iostream>

int main() {
    auto& app = drogon::app();
    drogon::HttpClientPtr client;
    bool success = false;
    int port = 0;

    app.registerHandler(
        "/healthz",
        [](const drogon::HttpRequestPtr&,
           std::function<void(const drogon::HttpResponsePtr&)>&& reply) {
            Json::Value result(Json::objectValue);
            result["ok"] = true;
            reply(drogon::HttpResponse::newHttpJsonResponse(result));
        },
        {drogon::Get});

    std::function<void(int)> send;
    send = [&](int attempts) {
        client = drogon::HttpClient::newHttpClient("127.0.0.1", port, false, app.getLoop());
        auto request = drogon::HttpRequest::newHttpRequest();
        request->setPath("/healthz");
        client->sendRequest(
            request,
            [&, attempts](drogon::ReqResult result, const drogon::HttpResponsePtr& reply) {
                if (result != drogon::ReqResult::Ok && attempts > 1) {
                    app.getLoop()->runAfter(0.05, [&, attempts] { send(attempts - 1); });
                    return;
                }
                if (result == drogon::ReqResult::Ok && reply &&
                    reply->getStatusCode() == drogon::k200OK) {
                    const auto json = reply->getJsonObject();
                    success = json && (*json)["ok"].isBool() && (*json)["ok"].asBool();
                }
                if (!success) {
                    std::cerr << "Drogon request failed: result=" << static_cast<int>(result);
                    if (reply) std::cerr << " status=" << reply->getStatusCode();
                    std::cerr << '\n';
                }
                app.quit();
            },
            0.5);
    };

    app.setThreadNum(1).addListener("127.0.0.1", 0);
    app.registerBeginningAdvice([&] {
        const auto listeners = app.getListeners();
        app.getLoop()->runAfter(5.0, [&] { app.quit(); });
        if (listeners.size() != 1 || listeners.front().toPort() == 0) {
            std::cerr << "Drogon did not allocate a loopback port\n";
            app.quit();
            return;
        }
        port = listeners.front().toPort();
        // Beginning advice runs before Drogon starts the listeners.
        app.getLoop()->runAfter(0.05, [&] { send(4); });
    });

    app.run();
    return success ? 0 : 1;
}
#else
int main() { return 0; }
#endif
