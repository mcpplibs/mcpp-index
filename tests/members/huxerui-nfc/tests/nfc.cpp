import std;
import huxerui.nfc;

using namespace huxerui::nfc;

int main() {
    const auto record = MakeTextRecord("Status", "en");
    if (!record.Succeeded()) return 1;
    const auto decoded = DecodeTextRecord(record.Value());
    if (!decoded.Succeeded() || decoded->text != "Status" || decoded->language != "en") return 2;
    return MakeTextRecord("\xC0\x80", "en").Succeeded() ? 3 : 0;
}
