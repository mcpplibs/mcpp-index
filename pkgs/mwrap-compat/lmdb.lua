-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.lmdb — Symas Lightning Memory-Mapped Database (OLDAP-2.8).
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "lmdb",
    description = "Lightning Memory-Mapped Database (LMDB) embedded transactional key-value store",
    licenses    = { "OLDAP-2.8" },
    repo        = "https://github.com/LMDB/lmdb",
    type        = "package",

    xpm = {
        linux = {
            ["1.0.2"] = {
                url = {
                    GLOBAL = "https://github.com/LMDB/lmdb/archive/refs/tags/LMDB_1.0.2.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/lmdb/releases/download/1.0.2/lmdb-1.0.2.tar.gz",
                },
                sha256 = "17e4cb8e80874fccc1ff6f7d5fdb62f029624967d001ff40c47c0fb7a5b42d7d",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language      = "c++23",
        import_std    = false,
        c_standard    = "c11",
        license_files = { "*/libraries/liblmdb/LICENSE", "*/libraries/liblmdb/COPYRIGHT" },
        include_dirs  = { "*/libraries/liblmdb" },
        sources       = {
            "*/libraries/liblmdb/mdb.c",
            "*/libraries/liblmdb/midl.c",
            "*/libraries/liblmdb/module.c",
        },
        targets       = { lmdb = { kind = "lib" } },
        deps          = {},
        linux = {
            ldflags = { "-ldl" },
        },
        -- Not in the linux block: an Android row reads it and bionic has no libpthread.
        target_cfg = {
            ["cfg(all(linux, not(env = \"android\")))"] = { ldflags = { "-lpthread" } },
        },
        macosx = {
            ldflags = { "-lpthread" },
        },
        windows = {
            cflags  = { "-D_CRT_SECURE_NO_WARNINGS" },
            runtime = { libraries = { "advapi32" } },
        },
    },
}
