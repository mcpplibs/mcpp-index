import std;
import huxerui.systemcontacts;

using namespace huxerui::systemcontacts;

int main() {
    ContactQuery query;
    if (!query.fields.Has(ContactField::Phones) || !query.fields.Has(ContactField::Emails)) return 1;
    if (query.fields.Has(ContactField::Note) || query.fields.Has(ContactField::Thumbnail)) return 2;
    query.fields = ContactFields::Basic | ContactField::Note;
    if (!query.fields.Has(ContactField::DisplayName) || !query.fields.Has(ContactField::Note)) return 3;
    return query.fields.Has(ContactField::Phones) ? 4 : 0;
}
