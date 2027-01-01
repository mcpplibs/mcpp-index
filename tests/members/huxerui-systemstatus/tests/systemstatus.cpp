import std;
import huxerui.systemstatus;

using namespace huxerui::systemstatus;

int main() {
    NetworkStatus status{.connectivity = NetworkConnectivity::LocalOnly, .transport = NetworkTransport::Wifi};
    if (status.IsOnline()) return 1;
    status.connectivity = NetworkConnectivity::Online;
    if (!status.IsOnline()) return 2;
    KeepAwakeGuard guard;
    guard.Release();
    return guard.IsActive() ? 3 : 0;
}
