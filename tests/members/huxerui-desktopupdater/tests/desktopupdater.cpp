import std;
import huxerui.desktopupdater;

using namespace huxerui::desktopupdater;

int main() {
    const auto preview = SemVer::Parse("v1.2.3-rc.2+build.5");
    const auto stable = SemVer::Parse("1.2.3");
    if (!preview || !stable || !preview->IsPrerelease() || *preview >= *stable) return 1;
    if (preview->ToString() != "1.2.3-rc.2+build.5") return 2;
    return SemVer::Parse("1.02.3") ? 3 : 0;
}
