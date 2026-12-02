-- Immutable upstream-aligned mwrap source release (nanobind-m mwrap-3.1.0).
-- The CN mirror is added by a maintainer with mcpp-res access; until then CN
-- users fall back to the GitHub release (docs/cn-mirror.md).
package = {
    spec = "1",
    namespace = "mcpplibs.mwrap",
    name = "nanobind",
    description = "nanobind-m: nanobind 3.1.0 (C++/Python bindings, STL casters, ndarray/DLPack, operators) as C++23 modules",
    licenses = { "Apache-2.0" },
    repo = "https://github.com/mcpplibs/nanobind-m",
    type = "package",
    extensions = {
        autoupdate = {
            tag = "mwrap-${version}",
            url = "https://github.com/mcpplibs/nanobind-m/releases/download/${tag}/nanobind-m-${version}.tar.gz",
        },
    },
    xpm = {
        linux = {
            ["3.1.0"] = {
                url = "https://github.com/mcpplibs/nanobind-m/releases/download/mwrap-3.1.0/nanobind-m-3.1.0.tar.gz",
                sha256 = "38d68f89744ce241197133a4cc07330e5e344e752d1b8a98826f140e8a05ef39",
            },
        },
        macosx = {
            ["3.1.0"] = {
                url = "https://github.com/mcpplibs/nanobind-m/releases/download/mwrap-3.1.0/nanobind-m-3.1.0.tar.gz",
                sha256 = "38d68f89744ce241197133a4cc07330e5e344e752d1b8a98826f140e8a05ef39",
            },
        },
        windows = {
            ["3.1.0"] = {
                url = "https://github.com/mcpplibs/nanobind-m/releases/download/mwrap-3.1.0/nanobind-m-3.1.0.tar.gz",
                sha256 = "38d68f89744ce241197133a4cc07330e5e344e752d1b8a98826f140e8a05ef39",
            },
        },
    },
}
