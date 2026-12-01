-- compat.robin-map — Tessil/robin-map, a header-only hash map and hash set
-- (`tsl::robin_map`, `tsl::robin_set`).
--
-- Shape B: the public payload is `include/tsl/*.h`, so the package installs
-- the release tree and exposes `*/include` (the version directory is still in
-- the path before install, exactly like compat.pybind11). Its own build is a
-- one-line C anchor: mcpp needs at least one source to make the `robin-map`
-- library target, and a header-only library would otherwise have nothing to
-- compile. The anchor is never linked by a consumer that only wants headers.
--
-- WHY THIS IS ITS OWN PACKAGE. wjakob/nanobind carries `ext/robin_map` as a
-- git submodule, and GitHub's release tarballs leave that directory empty.
-- compat.nanobind therefore declares this package as a dependency instead of
-- downloading a submodule from inside install(), which specs forbid. A
-- consumer that uses nanobind's headers on their own gets the same headers
-- through the normal dependency graph.
--
-- NO CN MIRROR. The url is upstream's tag archive as a plain string, the
-- fallback docs/cn-mirror.md describes for a contributor without mcpp-res write
-- access. A maintainer can turn it into a GLOBAL/CN table later; the sha256
-- does not change.
--
-- LICENSES. MIT (LICENSE).
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "robin-map",
    description = "A C++ implementation of a fast hash map and hash set using robin hood hashing",
    licenses    = {"MIT"},
    repo        = "https://github.com/Tessil/robin-map",
    type        = "package",

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/Tessil/robin-map/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["1.4.1"] = {
                url    = {
                    GLOBAL = "https://github.com/Tessil/robin-map/archive/refs/tags/v1.4.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/robin-map/releases/download/1.4.1/robin-map-1.4.1.tar.gz",
                },
                sha256 = "0e3f53a377fdcdc5f9fed7a4c0d4f99e82bbb64175233bd13427fef9a771f4a1",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx = {
            ["1.4.1"] = {
                url    = {
                    GLOBAL = "https://github.com/Tessil/robin-map/archive/refs/tags/v1.4.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/robin-map/releases/download/1.4.1/robin-map-1.4.1.tar.gz",
                },
                sha256 = "0e3f53a377fdcdc5f9fed7a4c0d4f99e82bbb64175233bd13427fef9a771f4a1",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        windows = {
            ["1.4.1"] = {
                url    = {
                    GLOBAL = "https://github.com/Tessil/robin-map/archive/refs/tags/v1.4.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/robin-map/releases/download/1.4.1/robin-map-1.4.1.tar.gz",
                },
                sha256 = "0e3f53a377fdcdc5f9fed7a4c0d4f99e82bbb64175233bd13427fef9a771f4a1",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
    },

    mcpp = {
        language     = "c++23",
        import_std   = false,
        c_standard   = "c11",
        include_dirs = { "*/include" },
        generated_files = {
            ["mcpp_generated/robin_map_anchor.c"] = [==[
int mcpp_robin_map_headers_anchor(void) { return 0; }
]==],
        },
        sources = { "mcpp_generated/robin_map_anchor.c" },
        targets = { ["robin-map"] = { kind = "lib" } },
        deps    = {},
    },
}
