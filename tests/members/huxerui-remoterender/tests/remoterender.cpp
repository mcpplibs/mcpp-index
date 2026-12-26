import std;
import huxerui.remoterender;

using namespace huxerui::remote_render;

int main() {
    RenderSession session;
    if (session.IsOpen() || session.LatestFrame()) return 1;
    auto copy = session;
    copy.Close();
    if (session != copy || copy.IsOpen()) return 2;
    if (copy.SendKeyEvent(1, {}) != 0) return 3;
    Viewport viewport{.size = {480.0F, 320.0F}, .pixel_scale = 2.0F};
    session.SetViewport(viewport);
    viewport.pixel_scale = 0.0F;
    try {
        session.SetViewport(viewport);
    } catch (const std::invalid_argument&) {
        return 0;
    }
    return 4;
}
