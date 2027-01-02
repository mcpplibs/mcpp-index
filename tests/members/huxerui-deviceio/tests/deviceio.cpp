import std;
import huxerui.deviceio;

using namespace huxerui::deviceio;

int main() {
    const SerialSettings settings;
    if (settings.baud_rate != 115200 || settings.data_bits != 8) return 1;
    if (settings.parity != Parity::None || settings.stop_bits != StopBits::One) return 2;
    return UsbDeviceId{} == UsbDeviceId{1} ? 3 : 0;
}
