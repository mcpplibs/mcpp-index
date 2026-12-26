import std;
import huxerui.codeeditor;

using namespace huxerui::codeeditor;

int main() {
    const auto diff = ComputeDiff("alpha\nbeta\ngamma", "alpha\ndelta\ngamma");
    if (diff.hunks.size() != 1 || diff.original_line_count != 3 || diff.modified_line_count != 3) return 1;
    if (!diff.FindHunkAtModifiedLine(1)) return 2;
    return ComputeDiff("unchanged", "unchanged").IsEmpty() ? 0 : 3;
}
