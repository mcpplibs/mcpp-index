import std;
import huxerui.systemshare;

using namespace huxerui::systemshare;

int main() {
    if (ShareAttachment{}.HasValue()) return 1;
    const auto file = ShareAttachment::FromBytes(
        huxerui::Bytes{std::byte{'o'}, std::byte{'k'}}, "report.txt", "text/plain");
    ShareContent content{.attachments = {file}};
    const auto& copy = content.attachments.front();
    if (!copy.HasValue() || copy.SuggestedFileName() != "report.txt") return 2;
    return copy.SuggestedMimeType() == "text/plain" ? 0 : 3;
}
