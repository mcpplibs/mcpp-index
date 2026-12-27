// The compiled client of one compat.websocket version, run with that version.
#include <ixwebsocket/IXNetSystem.h>
#include <ixwebsocket/IXUserAgent.h>
#include <ixwebsocket/IXWebSocket.h>
#include <ixwebsocket/IXWebSocketVersion.h>

#include <cstdio>
#include <string>

int main() {
    ix::initNetSystem();
    ix::WebSocket socket;
    socket.setUrl("ws://127.0.0.1:1");
    const std::string agent = ix::userAgent();
    const bool url = socket.getUrl() == "ws://127.0.0.1:1";
    ix::uninitNetSystem();
    // The library's version is the headers'. It is not compared with the index
    // version: upstream's 12.0.1 header says 11.4.6.
    if (agent.rfind("ixwebsocket/" IX_WEBSOCKET_VERSION " ", 0) != 0) {
        std::printf("unexpected user agent: %s\n", agent.c_str());
        return 2;
    }
    if (!url) return 3;
    std::puts("ok");
    return 0;
}
