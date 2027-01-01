import std;
import huxerui.agentkit;

using namespace huxerui::agentkit;

int main() {
    static_assert(!std::is_convertible_v<MessageId, SessionId>);
    ModelRegistration model;
    if (model.allow_server_state || model.allow_persist_resume_state) return 1;
    const auto first = NewCommandId();
    const auto second = NewCommandId();
    return first.value.empty() || second.value.empty() || first == second ? 2 : 0;
}
