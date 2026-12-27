-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.glaze — Glaze 9.1.0, Stephen Berry's C++23 reflection, serialization and RPC library
-- (JSON, BEVE, BSON, CBOR, CSV, JSONB, MessagePack, TOML, YAML).
--
-- Header-only: consumers include `<glaze/glaze.hpp>`, `<glaze/json.hpp>`, `<glaze/beve.hpp>`, ...
-- via `include_dirs = { "*/include" }` (the leading `*` absorbs the archive's `glaze-<ver>/`
-- wrap layer). A trivial anchor C translation unit gives mcpp a buildable `lib` target.
--
-- Optional headers that require external dependencies (`glaze/ext/eigen.hpp` for Eigen,
-- `glaze/ext/glaze_asio.hpp` / `http_client.hpp` / `http_server.hpp` / `websocket_*.hpp` /
-- `ssl.hpp` for Asio and OpenSSL, `glaze/eetf.hpp` for Erlang) are not enabled by default.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "glaze",
    description = "Extremely fast, in-memory C++23 JSON, BEVE, BSON, CBOR, CSV, JSONB, MessagePack, TOML and YAML serialization, reflection and RPC library (header-only)",
    licenses    = {"MIT"},
    repo        = "https://github.com/stephenberry/glaze",
    type        = "package",

    xpm = {
        linux = {
            ["9.1.0"] = {
                url    = {
                    GLOBAL = "https://github.com/stephenberry/glaze/archive/refs/tags/v9.1.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/glaze/releases/download/9.1.0/glaze-9.1.0.tar.gz",
                },
                sha256 = "55f8a675397c505f9bee6c160e1c26b0085868f185d04d7a7727531fdbff4bd4",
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
        include_dirs = { "*/include" },
        generated_files = {
            ["mcpp_generated/glaze_anchor.c"] = "int mcpp_compat_glaze_anchor(void) { return 0; }\n",
        },
        sources      = { "mcpp_generated/glaze_anchor.c" },
        targets      = { ["glaze"] = { kind = "lib" } },
        deps         = {},
    },
}
