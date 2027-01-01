import std;
import huxerui.systemcalendar;

using namespace huxerui::systemcalendar;

int main() {
    using namespace std::chrono;
    EventDraft draft;
    draft.title = "Review, planning";
    draft.schedule = AllDaySchedule::SingleDay(year{2028} / February / 29);
    const auto ics = ExportICalendar(draft);
    if (!ics.Succeeded() || !ics->contains("DTSTART;VALUE=DATE:20280229\r\n")) return 1;
    if (!ics->contains("DTEND;VALUE=DATE:20280301\r\n")) return 2;
    return ics->contains("SUMMARY:Review\\, planning\r\n") ? 0 : 3;
}
