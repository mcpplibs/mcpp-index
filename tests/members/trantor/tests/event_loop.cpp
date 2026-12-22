#if defined(__linux__)
#include <trantor/net/EventLoop.h>

int main() {
    trantor::EventLoop loop;
    bool invoked = false;
    loop.runAfter(0.01, [&] {
        invoked = true;
        loop.quit();
    });
    loop.loop();
    return invoked ? 0 : 1;
}
#else
int main() { return 0; } // This recipe is Linux-only.
#endif
