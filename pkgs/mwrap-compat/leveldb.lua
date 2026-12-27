-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.leveldb — LevelDB 1.23 fast key-value storage library (BSD-3-Clause, no snappy/crc32c).
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "leveldb",
    description = "Fast key-value storage library providing an ordered mapping from string keys to string values",
    licenses    = { "BSD-3-Clause" },
    repo        = "https://github.com/google/leveldb",
    type        = "package",

    xpm = {
        linux = {
            ["1.23"] = {
                url = {
                    GLOBAL = "https://github.com/google/leveldb/archive/refs/tags/1.23.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/leveldb/releases/download/1.23/leveldb-1.23.tar.gz",
                },
                sha256 = "9a37f8a6174f09bd622bc723b55881dc541cd50747cbd08831c2a82d620f6d76",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language      = "c++23",
        import_std    = false,
        license_files = { "*/LICENSE" },
        -- The private directories are in each platform block: there they reach this package's own translation units only.
        include_dirs  = { "*/include" },

        generated_files = {
            ["mcpp_generated/port/port_config.h"] = [==[
#ifndef STORAGE_LEVELDB_PORT_PORT_CONFIG_H_
#define STORAGE_LEVELDB_PORT_PORT_CONFIG_H_

#if defined(__linux__)
#define HAVE_FDATASYNC 1
#else
#define HAVE_FDATASYNC 0
#endif

#if defined(__APPLE__)
#define HAVE_FULLFSYNC 1
#else
#define HAVE_FULLFSYNC 0
#endif

#if defined(_WIN32)
#define HAVE_O_CLOEXEC 0
#else
#define HAVE_O_CLOEXEC 1
#endif

#define HAVE_CRC32C 0
#define HAVE_SNAPPY 0

#endif  // STORAGE_LEVELDB_PORT_PORT_CONFIG_H_
]==],
        },

        sources = {
            "*/db/builder.cc",
            "*/db/c.cc",
            "*/db/db_impl.cc",
            "*/db/db_iter.cc",
            "*/db/dbformat.cc",
            "*/db/dumpfile.cc",
            "*/db/filename.cc",
            "*/db/log_reader.cc",
            "*/db/log_writer.cc",
            "*/db/memtable.cc",
            "*/db/repair.cc",
            "*/db/table_cache.cc",
            "*/db/version_edit.cc",
            "*/db/version_set.cc",
            "*/db/write_batch.cc",
            "*/table/block.cc",
            "*/table/block_builder.cc",
            "*/table/filter_block.cc",
            "*/table/format.cc",
            "*/table/iterator.cc",
            "*/table/merger.cc",
            "*/table/table.cc",
            "*/table/table_builder.cc",
            "*/table/two_level_iterator.cc",
            "*/util/arena.cc",
            "*/util/bloom.cc",
            "*/util/cache.cc",
            "*/util/coding.cc",
            "*/util/comparator.cc",
            "*/util/crc32c.cc",
            "*/util/env.cc",
            "*/util/filter_policy.cc",
            "*/util/hash.cc",
            "*/util/logging.cc",
            "*/util/options.cc",
            "*/util/status.cc",
            "*/helpers/memenv/memenv.cc",
        },

        cxxflags = { "-DLEVELDB_HAS_PORT_CONFIG_H=1", "-DLEVELDB_COMPILE_LIBRARY=1" },

        -- Android has no libpthread: its bionic libc carries them.
        target_cfg = { ["cfg(all(linux, not(env = \"android\")))"] = { ldflags = { "-lpthread" } } },
        linux = {
            include_dirs         = { "mcpp_generated", "*" },
            private_include_dirs = { "mcpp_generated", "*" },
            sources  = { "*/util/env_posix.cc" },
            cxxflags = { "-DLEVELDB_PLATFORM_POSIX=1", "-fPIC" },
        },
        macosx = {
            include_dirs         = { "mcpp_generated", "*" },
            private_include_dirs = { "mcpp_generated", "*" },
            sources  = { "*/util/env_posix.cc" },
            cxxflags = { "-DLEVELDB_PLATFORM_POSIX=1" },
            ldflags  = { "-lpthread" },
        },
        windows = {
            include_dirs         = { "mcpp_generated", "*" },
            private_include_dirs = { "mcpp_generated", "*" },
            sources  = { "*/util/env_windows.cc" },
            cxxflags = { "-DLEVELDB_PLATFORM_WINDOWS=1", "-DUNICODE", "-D_UNICODE", "-DWIN32_LEAN_AND_MEAN", "-DNOMINMAX" },
        },

        targets = { leveldb = { kind = "lib" } },
        deps    = {},
    },
}

import("xim.libxpkg.pkginfo")
import("xim.libxpkg.log")

-- LevelDB 1.23 spells `std::memory_order_relaxed` as `std::memory_order::memory_order_relaxed`
-- in util/env_posix.cc and util/env_windows.cc, which fails under C++20/23 where
-- `std::memory_order` is a scoped enum. Rewrite all 4 occurrences before moving the tree.
function install()
    local wrap = "leveldb-" .. pkginfo.version()
    for _, rel in ipairs({ "util/env_posix.cc", "util/env_windows.cc" }) do
        local source = path.join(wrap, rel)
        local content = io.readfile(source)
        if not content then
            log.error("compat.leveldb: cannot read %s", source)
            return false
        end
        local before = "std::memory_order::memory_order_relaxed"
        local patched, count = content:gsub(before:gsub("(%W)", "%%%1"), "std::memory_order_relaxed")
        if count ~= 2 then
            log.error("compat.leveldb: expected 2 matches in %s, found %d", source, count)
            return false
        end
        io.writefile(source, patched)
    end

    local prefix = pkginfo.install_dir()
    os.tryrm(prefix)
    os.mkdir(prefix)
    os.mv(wrap, path.join(prefix, wrap))
    return true
end
