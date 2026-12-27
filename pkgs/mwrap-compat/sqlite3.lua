-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- Form B inline descriptor for SQLite — the most widely deployed database
-- engine in the world, distributed as a single C amalgamation. Pure-C source
-- build (same shape as compat.cjson / compat.zlib): compile sqlite3.c into a
-- lib, expose sqlite3.h / sqlite3ext.h via include_dirs. shell.c (the
-- interactive CLI) stays out — it pulls in editline/readline dependencies.
-- The amalgamation builds out of the box with no defines.
--
-- VERSION. 3.45.3 is the FINAL maintenance release of the 3.45.x series, the
-- most widely deployed SQLite line: Ubuntu 24.04 LTS ships 3.45.1 and CPython
-- 3.11/3.12/3.13 official installers ship 3.45.1/3.45.3/3.45.3. Pinning this
-- mature baseline rather than the newest release keeps consumers
-- API-compatible with the largest installed base; newer series can be added
-- later as extra xpm rows (the mcpp block never changes).
--
-- No CN mirror: sqlite.org is the authoritative source for the amalgamation
-- (the GitHub sqlite/sqlite mirror does NOT carry the generated sqlite3.c),
-- and plain-string url is the documented fallback without mcpp-res write
-- access (docs/cn-mirror.md; precedent: compat.hiredis / compat.spdlog).
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "sqlite3",
    description = "SQLite — self-contained SQL database engine (C amalgamation)",
    licenses    = {"LicenseRef-Public-Domain"},
    repo        = "https://sqlite.org/",
    type        = "package",

    xpm = {
        linux = {
            ["3.45.3"] = {
                mcpp_prebuilt = "xim:sqlite-dev@3.45.3",
                url    = {
                    GLOBAL = "https://sqlite.org/2024/sqlite-amalgamation-3450300.zip",
                    CN = "https://gitcode.com/mcpp-res/sqlite3/releases/download/3.45.3/sqlite3-3.45.3.zip",
                },
                sha256 = "ea170e73e447703e8359308ca2e4366a3ae0c4304a8665896f068c736781c651",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language     = "c++23",
        import_std   = false,
        c_standard   = "c11",
        -- Tarball root: exposes sqlite3.h and sqlite3ext.h to consumers
        -- writing `#include <sqlite3.h>`.
        include_dirs = { "*" },
        sources      = { "*/sqlite3.c" },
        targets      = { ["sqlite3"] = { kind = "lib" } },
        deps         = { },
        -- An ok image. `metadata.interface` is for the program that makes, when the library is packed as images, the
        -- interface through which programs of Linux, macOS and Windows use it: the header they include, how many
        -- words follow the fixed parameters of the variadic calls, and the names the header declares and this build
        -- does not define (they need a compile option upstream). Nothing else reads it.
        openkal = {
            metadata = { interface = {
                headers = { "sqlite3.h" },
                words   = { sqlite3_config = 3, sqlite3_db_config = 3, sqlite3_vtab_config = 1, sqlite3_test_control = 4 },
                absent  = { "sqlite3_column_*_name*", "sqlite3_win32_*", "sqlite3_snapshot_*", "sqlite3_stmt_scanstatus*",
                            "sqlite3_rtree_*", "sqlite3_unlock_notify" },
            } },
        },
    },
}
