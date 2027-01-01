import std;
import huxerui.bluetooth;

using namespace huxerui::bluetooth;

int main() {
    const ScanOptions scan;
    if (!scan.advertised_services.empty() || scan.duration != std::chrono::seconds{10}) return 1;
    const GattCharacteristicProperties properties;
    if (properties.can_read || properties.can_notify || properties.can_indicate) return 2;
    return properties.can_write_with_response || properties.can_write_without_response ? 3 : 0;
}
