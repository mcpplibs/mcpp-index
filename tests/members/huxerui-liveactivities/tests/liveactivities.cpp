import std;
import huxerui.liveactivities;

using namespace huxerui::liveactivities;

int main() {
    const ActivityContent content;
    if (content.progress_percent || content.estimated_completion || content.stale_at) return 1;
    const SubmissionResult result;
    return result.status == Status::Unavailable && !result.requested_presentation ? 0 : 2;
}
