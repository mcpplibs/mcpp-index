import std;
import huxerui.speech;

using namespace huxerui::speech;

int main() {
    RecognitionAccess access;
    if (access.Ready()) return 1;
    access.microphone = SpeechAccess::Granted;
    access.speech_recognition = SpeechAccess::NotRequired;
    if (!access.Ready()) return 2;
    access.microphone = SpeechAccess::Denied;
    if (access.Ready()) return 3;
    access.microphone = SpeechAccess::Granted;
    access.speech_recognition = SpeechAccess::Restricted;
    return access.Ready() ? 4 : 0;
}
