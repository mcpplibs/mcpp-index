import std;
import huxerui.richeditor;

using namespace huxerui::richeditor;

int main() {
    const auto result = MarkdownCodec().Import("# Release\n\nRead [notes](https://example.org/notes).");
    if (!result.document || !result.issues.empty()) return 1;
    const auto blocks = result.document->Blocks();
    if (blocks.size() != 2 || blocks[0].Data().heading_level != 1) return 2;
    return blocks[1].Data().links.size() == 1 ? 0 : 3;
}
