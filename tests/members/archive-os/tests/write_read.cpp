// A tar archive written to memory and read back, with libarchive built in a graph that has an
// openkal implementation (mcpplibs.os): the build is the check, the round trip that it works.
#include <archive.h>
#include <archive_entry.h>

#include <cstring>

int main() {
    static char buffer[16384];
    size_t used = 0;
    archive* writer = archive_write_new();
    if (!writer) return 1;
    if (archive_write_set_format_pax_restricted(writer) != ARCHIVE_OK) return 2;
    if (archive_write_open_memory(writer, buffer, sizeof buffer, &used) != ARCHIVE_OK) return 3;
    const char text[] = "hello";
    archive_entry* entry = archive_entry_new();
    archive_entry_set_pathname(entry, "hello.txt");
    archive_entry_set_size(entry, sizeof text - 1);
    archive_entry_set_filetype(entry, AE_IFREG);
    archive_entry_set_perm(entry, 0644);
    if (archive_write_header(writer, entry) != ARCHIVE_OK) return 4;
    if (archive_write_data(writer, text, sizeof text - 1) != static_cast<la_ssize_t>(sizeof text - 1)) return 5;
    archive_entry_free(entry);
    if (archive_write_free(writer) != ARCHIVE_OK) return 6;

    archive* reader = archive_read_new();
    archive_read_support_format_tar(reader);
    if (archive_read_open_memory(reader, buffer, used) != ARCHIVE_OK) return 7;
    archive_entry* read = nullptr;
    if (archive_read_next_header(reader, &read) != ARCHIVE_OK) return 8;
    if (std::strcmp(archive_entry_pathname(read), "hello.txt") != 0) return 9;
    char back[16] = {};
    if (archive_read_data(reader, back, sizeof back) != static_cast<la_ssize_t>(sizeof text - 1)) return 10;
    if (std::strcmp(back, text) != 0) return 11;
    archive_read_free(reader);
    return 0;
}
