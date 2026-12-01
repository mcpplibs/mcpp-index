-- compat.nanobind — wjakob/nanobind, a small binding library for Python.
--
-- Shape B: the package installs upstream's `include/` and `src/`, but compiles
-- no C++ itself. The Python SDK must come from the consumer (xim:python, uv or
-- a host interpreter), because the runtime source embedded by
-- `src/nb_combined.cpp` has to be built with exactly that interpreter's ABI:
-- version, free-threaded configuration, Py_LIMITED_API and visibility flags.
-- This is the same rule compat.pybind11 follows: no Python.h here, ever.
--
-- WHAT THE CONSUMER DOES. A project that wants the nanobind runtime includes
-- the generated forwarder in exactly ONE translation unit:
--
--     #include <mcpp_nanobind_combined.hpp>
--
-- and compiles that TU with its own Python SDK on the include path. The
-- forwarder lives at `<install>/mcpp_generated/include/` and reaches the
-- runtime at `<install>/src/nb_combined.cpp` through `../../src/`
-- (`<install>/mcpp_generated/include/../../src` == `<install>/src`), the same
-- relative-layout pattern compat.quickjs-ng uses for its one header. This
-- package also exposes plain `<install>/include`, so bindings include
-- `<nanobind/nanobind.h>` and the `nanobind/stl/*.h` casters normally.
--
-- WHY install(). The release unpacks to `nanobind-<version>/`. Moving that
-- directory to be the install dir itself (the compat.quickjs-ng hook) leaves
-- no version in any path of the descriptor, so a new release needs no edit
-- here. The hook checks `include/nanobind/nanobind.h` and
-- `src/nb_combined.cpp` before declaring success.
--
-- C++ STANDARD. Upstream's `src/nb_combined.cpp` is documented for C++17 and
-- newer and builds unchanged as C++23: it includes the sibling `src/*.cpp`
-- files by quote and needs no extra source-version macro. Its own comment
-- recommends `-fno-strict-aliasing` for the libnanobind part and
-- `-fvisibility=hidden`; those belong to the consumer's compile line (the
-- consumer controls the Python ABI flags too), not to this header-only
-- package, whose only compiled TU is the C anchor below.
--
-- ROBIN-MAP. wjakob/nanobind keeps `ext/robin_map` as a git submodule, and the
-- GitHub release archive leaves that directory empty. compat.robin-map is a
-- first-class dependency instead, so `<tsl/robin_map.h>` reaches the consumer
-- through the normal dependency include path and install() never downloads
-- anything from the network.
--
-- NO CN MIRROR. The url is upstream's tag archive as a plain string, the
-- fallback docs/cn-mirror.md describes for a contributor without mcpp-res write
-- access. A maintainer can turn it into a GLOBAL/CN table later; the sha256
-- does not change.
--
-- LICENSES. BSD-3-Clause (LICENSE); the bundled ext/robin_map submodule would be
-- MIT, but release archives ship it empty and this package depends on
-- compat.robin-map (MIT) for those headers instead.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "nanobind",
    description = "Seamless operability between C++17 and Python (runtime source embedded by the consumer)",
    licenses    = {"BSD-3-Clause"},
    repo        = "https://github.com/wjakob/nanobind",
    type        = "package",

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/wjakob/nanobind/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["3.1.0"] = {
                url    = {
                    GLOBAL = "https://github.com/wjakob/nanobind/archive/refs/tags/v3.1.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/nanobind/releases/download/3.1.0/nanobind-3.1.0.tar.gz",
                },
                sha256 = "39659890a112e84e7263e4a263c71dd2621f866f7a4386ce95ef410e6c0e5c2f",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx = {
            ["3.1.0"] = {
                url    = {
                    GLOBAL = "https://github.com/wjakob/nanobind/archive/refs/tags/v3.1.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/nanobind/releases/download/3.1.0/nanobind-3.1.0.tar.gz",
                },
                sha256 = "39659890a112e84e7263e4a263c71dd2621f866f7a4386ce95ef410e6c0e5c2f",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        windows = {
            ["3.1.0"] = {
                url    = {
                    GLOBAL = "https://github.com/wjakob/nanobind/archive/refs/tags/v3.1.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/nanobind/releases/download/3.1.0/nanobind-3.1.0.tar.gz",
                },
                sha256 = "39659890a112e84e7263e4a263c71dd2621f866f7a4386ce95ef410e6c0e5c2f",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
    },

    mcpp = {
        language     = "c++23",
        import_std   = false,
        c_standard   = "c11",
        include_dirs = { "include", "mcpp_generated/include" },
        generated_files = {
            ["mcpp_generated/nanobind_anchor.c"] = [==[
int mcpp_nanobind_headers_anchor(void) { return 0; }
]==],
            -- Compiled by exactly one consumer TU per Python extension or
            -- embedding binary, with that consumer's Python SDK. The relative
            -- path is the install layout: <install>/mcpp_generated/include/
            -- -> <install>/src/.
            ["mcpp_generated/include/mcpp_nanobind_combined.hpp"] = [==[
#pragma once
// Compile this header in exactly ONE translation unit per Python extension
// or embedding binary, with <Python.h> on the include path.
#include "../../src/nb_combined.cpp"
]==],
        },
        sources = { "mcpp_generated/nanobind_anchor.c" },
        targets = { ["nanobind"] = { kind = "lib" } },
        deps    = { ["compat.robin-map"] = "1.4.1" },
    },
}

import("xim.libxpkg.pkginfo")
import("xim.libxpkg.log")

-- Once a descriptor defines install(), the archive is extracted to a sibling of
-- the install dir rather than into it; moving it is the descriptor's job.
-- The release unpacks to `nanobind-<version>/`. Moving that directory to be the
-- install dir itself leaves no version in any path of the descriptor, so a new
-- release needs no edit here.
function install()
    local v = pkginfo.version()
    local srcroot
    for _, name in ipairs({ "nanobind-" .. v, "nanobind-v" .. v }) do
        if os.isfile(path.join(name, "include", "nanobind", "nanobind.h"))
                and os.isfile(path.join(name, "src", "nb_combined.cpp")) then
            srcroot = name
            break
        end
    end
    if not srcroot then
        log.error("[nanobind] extracted tree not found (looked for nanobind-%s / nanobind-v%s)", v, v)
        return false
    end
    os.tryrm(pkginfo.install_dir())
    os.mv(srcroot, pkginfo.install_dir())
    local install_dir = pkginfo.install_dir()
    if not os.isfile(path.join(install_dir, "include", "nanobind", "nanobind.h")) then
        log.error("[nanobind] include/nanobind/nanobind.h missing after install")
        return false
    end
    if not os.isfile(path.join(install_dir, "src", "nb_combined.cpp")) then
        log.error("[nanobind] src/nb_combined.cpp missing after install")
        return false
    end
    return true
end
