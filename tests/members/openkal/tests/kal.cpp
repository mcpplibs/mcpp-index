// The C surface of openkal through the implementation for this system.
//
// Observations of the declarations recent rounds added, in the terms a caller
// relies on: a context started with a least stack size is told at least that
// size and has the room; a closed directory's enumeration is refused; and
// (0.17) the system is named, this program names itself with the moment it
// started, and a rename that does not replace refuses a name that is taken;
// (0.17.1) a joined command line is refused where programs receive vectors;
// (0.18) a file is mapped, the region holds its bytes and zero after its end;
// (0.19) the cores are no more than the processors, and a started context
// lowers its claim on the processors where the implementation claims it;
// (0.20) a transfer at an offset neither uses nor moves the file's position,
// this program is told the memory it occupies and its peak, and a region is
// reserved, backed, written, its backing returned and backed again reading
// zero, and released; (0.21) where the implementation states it, part of an
// executable region is a file's bytes, read from where the file holds them;
// (0.22) the null device beside a stream at one position is refused, and is
// refused as unsupported where the implementation does not state it; (0.23) a
// region at an address, zero; a read-only attenuation; the machine's memory
// and the resource preference; (0.25) where the volume states it, a second name
// for a file reads as the first, and a name that is taken is refused; (0.27)
// a handle of every kind is released by kal_close and an interface's
// properties are kal_props', the converged surface; (0.27.6) a directory's
// names are committed, and a file is made read-only and writable again by its
// name, each where the volume states it and refused as unsupported elsewhere.
// The terminal is not observed here,
// because a test run has none; the implementations observe it on a terminal
// they make.
#include <openkal/env.h>
#include <openkal/exec.h>
#include <openkal/fs.h>
#include <openkal/map.h>
#include <openkal/memory.h>
#include <openkal/process.h>
#include <openkal/region.h>
#include <openkal/stream.h>
#include <openkal/task.h>
#include <openkal/version.h>

namespace {
int failures = 0;
void check(bool ok, const char* what) {
    if (ok) return;
    ++failures;
    kal_uintptr n = 0; while (what[n]) ++n;
    kal_stream_write(kal_stderr(), "FAIL: ", 6);
    kal_stream_write(kal_stderr(), what, n);
    kal_stream_write(kal_stderr(), "\n", 1);
}

long recurse(long n);
long (*volatile g_recurse)(long) = recurse;
long recurse(long n) { volatile char pad[1000]; pad[0] = static_cast<char>(n); return n ? g_recurse(n - 1) + pad[0] : 0; }

struct probe { kal_uintptr told; volatile int done; };

int g_claim = -1;
void lowers(void*) { g_claim = kal_task_set_priority(KAL_TASK_PRIORITY_BACKGROUND); }
void room(void* p) {
    auto* q = static_cast<probe*>(p);
    void* base = nullptr; kal_uintptr size = 0;
    if (kal_task_stack(&base, &size) == kal_ok) q->told = size;
    g_recurse(3 * 1024);
    q->done = 1;
}
}

int main() {
    check(KAL_VERSION_MINOR >= 17u || KAL_VERSION_MAJOR > 0u, "the declarations are openkal 0.17 or later");
    check(KAL_VERSION_MINOR > 17u || KAL_VERSION_PATCH >= 1u || KAL_VERSION_MAJOR > 0u, "and 0.17.1 or later");
    check(KAL_VERSION_MINOR >= 18u || KAL_VERSION_MAJOR > 0u, "and 0.18 or later");
    check(kal_version() >= KAL_VERSION, "the implementation is at least as new as the declarations");

    probe q{0, 0};
    kal_task t{};
    check(kal_task_start_sized(room, &q, 4u << 20, &t) == kal_ok, "a context with a least stack size starts");
    kal_task_join(t);
    check(q.told >= (4u << 20), "it is told at least the size asked for");
    check(q.done == 1, "it has the room");

    kal_dir root{};
    if (kal_fs_preopen_count() > 0 && kal_fs_preopen(0, &root, nullptr, 0, nullptr) == kal_ok) {
        kal_fs_mkdir(root, "okt.d", 5);
        kal_dir d{}; kal_uintptr it = 0;
        if (kal_fs_open_dir(root, "okt.d", 5, &d) == kal_ok && kal_fs_list_begin(d, &it) == kal_ok) {
            kal_close(kal_handle{KAL_KIND_DIR, d.h});
            char name[64]; kal_uintptr len = 0; int kind = 0;
            check(kal_fs_list_next(d, &it, name, sizeof name, &len, &kind) == kal_err_invalid,
                  "an enumeration of a closed directory is refused");
        }
        kal_fs_remove(root, "okt.d", 5);
    }

    {
        char system[32];
        const kal_intptr n = kal_env_system(system, sizeof system);
        check(n > 0, "the system this program runs upon is named");
    }
    {
        kal_process me{};
        kal_program_info info{};
        info.self_size = sizeof info;
        check(kal_process_self(&me) == kal_ok && kal_process_info(me, KAL_PINFO_ALL, &info) == kal_ok
                  && info.id != 0 && info.started_ns != 0 && info.ended == 0,
              "this program names itself, with the moment it started");
        if (me.h) kal_close(kal_handle{KAL_KIND_PROCESS, me.h});
    }
    if (root.h && (kal_fs_props(root) & KAL_FS_PROP_RENAME_NO_REPLACE) != 0) {
        kal_file f{};
        if (kal_fs_open(root, "okt.a", 5, KAL_OPEN_WRITE | KAL_OPEN_CREATE | KAL_OPEN_TRUNCATE, &f) == kal_ok) kal_close(kal_handle{KAL_KIND_FILE, f.h});
        if (kal_fs_open(root, "okt.b", 5, KAL_OPEN_WRITE | KAL_OPEN_CREATE | KAL_OPEN_TRUNCATE, &f) == kal_ok) kal_close(kal_handle{KAL_KIND_FILE, f.h});
        check(kal_fs_rename_flags(root, "okt.a", 5, root, "okt.b", 5, KAL_RENAME_NO_REPLACE) == kal_err_exists,
              "a rename that does not replace refuses a name that is taken");
        kal_fs_remove(root, "okt.a", 5);
        kal_fs_remove(root, "okt.b", 5);
    }
    if (root.h && (kal_fs_props(root) & KAL_FS_PROP_HARD_LINKS) != 0) {
        kal_file f{};
        if (kal_fs_open(root, "okt.h", 5, KAL_OPEN_WRITE | KAL_OPEN_CREATE | KAL_OPEN_TRUNCATE, &f) == kal_ok) {
            kal_stream_write(kal_stream_of(kal_handle{KAL_KIND_FILE, f.h}), "linked", 6);
            kal_close(kal_handle{KAL_KIND_FILE, f.h});
        }
        check(kal_fs_hard_link(root, "okt.h", 5, root, "okt.l", 5) == kal_ok, "a file is given a second name");
        char b[8] = {};
        kal_file g{};
        if (kal_fs_open(root, "okt.l", 5, KAL_OPEN_READ, &g) == kal_ok) {
            check(kal_stream_read(kal_stream_of(kal_handle{KAL_KIND_FILE, g.h}), b, sizeof b) == 6 && b[0] == 'l' && b[5] == 'd',
                  "and the second name reads as the first");
            kal_close(kal_handle{KAL_KIND_FILE, g.h});
        }
        check(kal_fs_hard_link(root, "okt.h", 5, root, "okt.l", 5) == kal_err_exists,
              "a second name that is taken is refused");
        kal_fs_remove(root, "okt.l", 5);
        kal_fs_remove(root, "okt.h", 5);
    }

    if ((kal_props(KAL_IFACE_PROCESS) & KAL_PROCESS_PROP_ONE_STRING) == 0 && root.h) {
        // Where a program receives a vector, a joined command line has no
        // meaning and the start is refused before anything runs.
        const char* argv[] = { "x" };
        const kal_uintptr lens[] = { 1 };
        const kal_spawn how{ root, root, nullptr, nullptr, 0, KAL_SPAWN_ONE_STRING };
        kal_process p{};
        check(kal_process_spawn(&how, "x", 1, argv, lens, 1, nullptr, nullptr, 0, nullptr, &p)
                  == kal_err_not_supported,
              "a joined command line is refused where programs receive vectors");
    }

    if (root.h) {
        const char* argv[] = { "x" };
        const kal_uintptr lens[] = { 1 };
        kal_process p{};
        if ((kal_props(KAL_IFACE_PROCESS) & KAL_PROCESS_PROP_NULL_STREAMS) == 0) {
            const kal_spawn how{ root, root, nullptr, nullptr, 0, KAL_SPAWN_NULL_OUT };
            check(kal_process_spawn(&how, "x", 1, argv, lens, 1, nullptr, nullptr, 0, nullptr, &p)
                      == kal_err_not_supported,
                  "the null device is refused where the implementation does not state it");
        } else if (kal_props(KAL_IFACE_PROCESS) & KAL_PROCESS_PROP_PIPE) {
            kal_stream mine{}, theirs{};
            if (kal_process_pipe(&mine, &theirs) == kal_ok) {
                const kal_spawn_streams placed{ kal_stream{0}, theirs, kal_stream{0} };
                const kal_spawn how{ root, root, nullptr, nullptr, 0, KAL_SPAWN_NULL_OUT };
                check(kal_process_spawn(&how, "x", 1, argv, lens, 1, nullptr, nullptr, 0, &placed, &p)
                          == kal_err_invalid,
                      "the null device beside a stream at one position is refused");
                kal_close(kal_handle{KAL_KIND_STREAM_OWNED, theirs.h});
                kal_close(kal_handle{KAL_KIND_STREAM_OWNED, mine.h});
            }
        }
    }

    if (root.h && (kal_interfaces() & KAL_IFACE_MAP) != 0) {
        kal_file f{};
        if (kal_fs_open(root, "okt.m", 5, KAL_OPEN_READ | KAL_OPEN_WRITE | KAL_OPEN_CREATE | KAL_OPEN_TRUNCATE, &f) == kal_ok) {
            kal_stream_write(kal_stream_of(kal_handle{KAL_KIND_FILE, f.h}), "mapped", 6);
            void* region = nullptr;
            check(kal_map_file(f, 0, 6, 0, &region) == kal_ok, "a file is mapped");
            if (region) {
                const volatile char* b = static_cast<const char*>(region);
                check(b[0] == 'm' && b[5] == 'd' && b[6] == 0, "the region holds the file's bytes and zero after its end");
                kal_map_release(region, 6);
            }
            kal_close(kal_handle{KAL_KIND_FILE, f.h});
        }
        kal_fs_remove(root, "okt.m", 5);
    }

    {
        const kal_uintptr cores = kal_task_cores(), processors = kal_task_parallelism();
        check(processors == 0 || cores <= processors, "the cores are no more than the processors");
        kal_task t{};
        if (kal_task_start(lowers, nullptr, &t) == kal_ok) {
            kal_task_join(t);
            const bool claims = (kal_props(KAL_IFACE_TASK) & KAL_TASK_PROP_PRIORITY) != 0;
            check(claims ? g_claim == kal_ok : g_claim == kal_err_not_supported,
                  "a started context lowers its claim to background, or is told the implementation has none");
        }
    }

    if (kal_fs_preopen_count() > 0 && kal_fs_preopen(0, &root, nullptr, 0, nullptr) == kal_ok) {
        kal_file f{};
        if (kal_fs_open(root, "okt.p", 5, KAL_OPEN_READ | KAL_OPEN_WRITE | KAL_OPEN_CREATE | KAL_OPEN_TRUNCATE, &f) == kal_ok) {
            kal_stream_write(kal_stream_of(kal_handle{KAL_KIND_FILE, f.h}), "abcdef", 6);
            check(kal_fs_write_at(f, "XY", 2, 1) == 2, "a write at an offset writes the whole buffer");
            kal_u64 at = 0;
            check(kal_fs_seek(f, 0, KAL_SEEK_CURRENT, &at) == kal_ok && at == 6,
                  "and leaves the position where it was");
            char b[8] = {};
            check(kal_fs_read_at(f, b, 6, 0) == 6 && b[0] == 'a' && b[1] == 'X' && b[2] == 'Y' && b[5] == 'f',
                  "a read at an offset reads what is there");
            check(kal_fs_read_at(f, b, 6, 6) == 0, "a read at the end reads nothing");
            kal_close(kal_handle{KAL_KIND_FILE, f.h});
        }
        kal_fs_remove(root, "okt.p", 5);
    }

    {
        kal_process me{};
        if (kal_process_self(&me) == kal_ok) {
            kal_program_info info{};
            info.self_size = sizeof info;
            if (kal_process_info(me, KAL_PINFO_MEMORY, &info) == kal_ok && (info.present & KAL_PINFO_MEMORY))
                check(info.memory_bytes > 0 && info.memory_peak_bytes >= info.memory_bytes,
                      "this program is told the memory it occupies, and a peak no smaller");
            kal_close(kal_handle{KAL_KIND_PROCESS, me.h});
        }
    }

    if (kal_interfaces() & KAL_IFACE_REGION) {
        const kal_uintptr g = kal_memory_granularity();
        auto* r = static_cast<unsigned char*>(kal_region_reserve(4 * g, g, 0));
        check(r != nullptr, "a region is reserved");
        if (r) {
            check(kal_region_commit(r, g) == kal_ok, "a part of it is backed");
            r[0] = 7; r[g - 1] = 9;
            check(kal_region_decommit(r, g) == kal_ok && kal_region_commit(r, g) == kal_ok,
                  "its backing is returned and it is backed again");
            check(r[0] == 0 && r[g - 1] == 0, "and it reads as zero");
            kal_region_release(r, 4 * g);
        }
    }

    if ((kal_interfaces() & KAL_IFACE_EXEC) && (kal_props(KAL_IFACE_EXEC) & KAL_EXEC_PROP_FILE)
        && kal_fs_preopen_count() > 0 && kal_fs_preopen(0, &root, nullptr, 0, nullptr) == kal_ok) {
        const kal_uintptr a = 65536;
        kal_file f{};
        if (kal_fs_open(root, "okt.x", 5, KAL_OPEN_READ | KAL_OPEN_WRITE | KAL_OPEN_CREATE | KAL_OPEN_TRUNCATE, &f) == kal_ok) {
            static unsigned char block[65536];
            for (kal_uintptr i = 0; i < a; ++i) block[i] = static_cast<unsigned char>(i * 7 + 1);
            kal_stream_write(kal_stream_of(kal_handle{KAL_KIND_FILE, f.h}), block, a);
            auto* r = static_cast<unsigned char*>(kal_exec_alloc(a));
            check(r != nullptr && kal_exec_map_part(r, 0, a, f, 0, 0) == kal_ok,
                  "part of an executable region is made a file's bytes");
            kal_close(kal_handle{KAL_KIND_FILE, f.h});
            if (r) {
                check(r[0] == 1 && r[a - 1] == static_cast<unsigned char>((a - 1) * 7 + 1),
                      "and holds them after the file's handle is closed");
                kal_exec_free(r, a);
            }
        }
        kal_fs_remove(root, "okt.x", 5);
    }

    // 0.23: a region at an address, and a region zero when returned; a
    // directory attenuated read-only refuses a creation beneath it; the
    // machine's memory and this program's resource preference are told.
    if ((kal_interfaces() & KAL_IFACE_EXEC) && (kal_props(KAL_IFACE_EXEC) & KAL_EXEC_PROP_PLACE)) {
        const kal_uintptr a = 65536;
        void* any = kal_exec_alloc(a);
        if (any) {
            kal_exec_free(any, a);
            auto* r = static_cast<unsigned char*>(kal_exec_alloc_at(any, a));
            check(r == any, "a region is reserved at the address asked for");
            check(r && r[0] == 0 && r[a - 1] == 0, "and is zero");
            if (r) {
                check(kal_exec_alloc_at(r, a) == nullptr, "an address already held is refused");
                kal_exec_free(r, a);
            }
        }
    }
    if (kal_fs_preopen_count() > 0 && kal_fs_preopen(0, &root, nullptr, 0, nullptr) == kal_ok
        && (kal_fs_props(root) & KAL_FS_PROP_ATTENUATE)) {
        kal_dir_rights rights{};
        rights.self_size = sizeof rights;
        rights.flags = KAL_DIR_READ_ONLY;
        kal_dir ro{};
        check(kal_fs_dir_attenuate(root, &rights, &ro) == kal_ok, "a directory is attenuated read-only");
        kal_file f{};
        check(kal_fs_open(ro, "okt.ro", 6, KAL_OPEN_WRITE | KAL_OPEN_CREATE, &f) != kal_ok,
              "and a creation beneath it is refused");
        kal_fs_remove(root, "okt.ro", 6);
        kal_close(kal_handle{KAL_KIND_DIR, ro.h});
    }
    {
        kal_memory_status m{};
        m.self_size = sizeof m;
        check(kal_memory_info(&m) != kal_ok || !(m.present & KAL_MSTATUS_TOTAL) || m.total_bytes > 0,
              "the machine's memory is told where it is stated");
        const int pref = kal_env_resources();
        check(pref == KAL_RESOURCES_BALANCED || pref == KAL_RESOURCES_PERFORMANCE || pref == KAL_RESOURCES_ECONOMY,
              "and the resource preference is one of three");
    }

    if (kal_fs_preopen_count() > 0 && kal_fs_preopen(0, &root, nullptr, 0, nullptr) == kal_ok) {
        kal_fs_mkdir(root, "okt.n", 5);
        kal_dir d{};
        if (kal_fs_open_dir(root, "okt.n", 5, &d) == kal_ok) {
            kal_file f{};
            if (kal_fs_open(d, "a", 1, KAL_OPEN_WRITE | KAL_OPEN_CREATE | KAL_OPEN_TRUNCATE, &f) == kal_ok) kal_close(kal_handle{KAL_KIND_FILE, f.h});
            const int flushed = kal_fs_flush_dir(d);
            check((kal_fs_props(d) & KAL_FS_PROP_DURABLE_NAMES) ? flushed == kal_ok : flushed == kal_ok || flushed == kal_err_not_supported,
                  "a directory's names are committed, or it is said that they cannot be");
            const bool writable = (kal_fs_props(d) & KAL_FS_PROP_WRITABLE) != 0;
            const int shut = kal_fs_set_writable_at(d, "a", 1, 0);
            check(writable ? shut == kal_ok : shut == kal_err_not_supported, "a file is made read-only by its name, where that is stated");
            if (writable) {
                check(kal_fs_set_writable_at(d, "a", 1, 1) == kal_ok, "and writable again");
                const int again = kal_fs_open(d, "a", 1, KAL_OPEN_WRITE, &f);
                check(again == kal_ok, "and opens for writing then");
                if (again == kal_ok) kal_close(kal_handle{KAL_KIND_FILE, f.h});
            }
            kal_fs_remove(d, "a", 1);
            kal_close(kal_handle{KAL_KIND_DIR, d.h});
        }
        kal_fs_remove(root, "okt.n", 5);
    }

    if (failures == 0) kal_stream_write(kal_stdout(), "openkal: held\n", 14);
    return failures == 0 ? 0 : 1;
}
