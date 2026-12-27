-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.openblas — OpenBLAS built from source as a portable, BLAS-only static
-- library that satisfies the `blas` capability for consumers (e.g. Eigen's
-- `use_blas` feature, which defines EIGEN_USE_BLAS and links the Fortran-ABI
-- BLAS symbols sgemm_/dgemm_/ddot_/…) AND is usable standalone via <cblas.h>.
--
-- OpenBLAS builds through its own GNU Make system (getarch config generation +
-- per-arch kernels), which does not fit mcpp's "list the .c files" model. The
-- xpkg install() hook runs that Make build (build-dep `xim:make` on Linux) and lays the
-- lib + headers under the install dir. Built BLAS-ONLY (NO_LAPACK — LAPACK
-- needs Fortran) with TARGET=GENERIC (portable C kernels), static (NO_SHARED).
--
-- How mcpp is made to run install(): mcpp runs an xpkg's install() hook when its
-- build needs a source that install() PRODUCES (the same way compat.xcb's
-- c_client.py generates xproto.c, which mcpp then compiles). So instead of a
-- mcpp `generated_files` anchor (which would make mcpp self-sufficient and skip
-- install()), install() WRITES the anchor TU itself. mcpp extracts the tarball,
-- finds the anchor missing, runs install() — which builds the lib, writes the
-- headers, and emits the anchor — then compiles the anchor and links the lib
-- (`-Llib -lopenblas`, with `-Llib` rewritten to <verdir>/lib).
--
-- Platforms:
--   * linux/macosx — build a fully static libopenblas.a from source via Make
--     (no runtime artifact; install() emits the anchor → triggers the build).
--   * windows — no upstream Make path with the MSVC-ABI Clang mcpp links with, so
--     use OpenBLAS's prebuilt x64 build: link the MSVC import lib (lib/libopenblas.lib)
--     and ship the runtime DLL (bin/libopenblas.dll) beside the consumer's .exe.
--     Those are binaries, so they are `xim:openblas`'s: this package's Windows
--     download is the license, and install() places the payload here.
--     mcpp >= 0.0.73 deploys a dependency's [runtime] library_dirs *.dll next to
--     the executable (PE has no RPATH); see
--     mcpp/.agents/docs/2026-06-29-windows-runtime-dll-deployment-and-openblas.md.
--     The Windows anchor is a generated_files TU (no Make build). The asymmetry
--     is intentional: only Windows declares a [runtime] library_dir because only
--     Windows ships a runtime DLL.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "openblas",
    description = "OpenBLAS — optimized BLAS, built from source (BLAS-only, no Fortran/LAPACK)",
    licenses    = {"BSD-3-Clause"},
    repo        = "https://github.com/OpenMathLib/OpenBLAS",
    type        = "package",

    xpm = {
        linux = {
            deps = { "xim:make@latest" },
            ["0.3.33"] = {
                url = {
                    GLOBAL = "https://github.com/OpenMathLib/OpenBLAS/releases/download/v0.3.33/OpenBLAS-0.3.33.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openblas/releases/download/0.3.33/OpenBLAS-0.3.33.tar.gz",
                },
                sha256 = "6761af1d9f5d353ab4f0b7497be2643313b36c8f31caec0144bfef198e71e6ab",
            },
        },
        -- macOS uses the host's make (Command Line Tools): xim:make has no macOS build.
        macosx = {
            ["0.3.33"] = {
                url = {
                    GLOBAL = "https://github.com/OpenMathLib/OpenBLAS/releases/download/v0.3.33/OpenBLAS-0.3.33.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openblas/releases/download/0.3.33/OpenBLAS-0.3.33.tar.gz",
                },
                sha256 = "6761af1d9f5d353ab4f0b7497be2643313b36c8f31caec0144bfef198e71e6ab",
            },
        },
        windows = {
            -- The library is xim:openblas (bin/ lib/ include/); the download is its license.
            deps = { "xim:openblas@0.3.33" },
            ["0.3.33"] = {
                url = {
                    GLOBAL = "https://raw.githubusercontent.com/OpenMathLib/OpenBLAS/v0.3.33/LICENSE",
                    CN     = "https://gitcode.com/mcpp-res/openblas/releases/download/0.3.33/OpenBLAS-0.3.33-LICENSE",
                },
                sha256 = "190b5a9c8d9723fe958ad33916bd7346d96fab3c5ea90832bb02d854f620fcff",
                -- 1: the binaries moved to xim:openblas@0.3.33; this package binds it and downloads the license.
                revision = 1,
            },
        },
    },

    mcpp = {
        language     = "c++23",
        import_std   = false,
        c_standard   = "c11",
        -- On linux/macosx the anchor is NOT a generated_files entry: it is emitted
        -- by install() so mcpp must run install() (which also builds the lib)
        -- before it can compile this source. include/ + lib/ are produced by
        -- `make install`. On windows there is no Make build, so the anchor is a
        -- generated_files TU (see the windows block) and install() is a no-op.
        sources      = { "mcpp_openblas_anchor.c" },
        targets      = { ["openblas"] = { kind = "lib" } },
        include_dirs = { "include" },
        provides     = { "blas" },
        deps         = { },

        -- ldflags are per-OS: the synthesized-manifest parser APPENDS ldflags, so
        -- a global `-lopenblas` would also reach the Windows link (wrong: there
        -- the lib is the import lib libopenblas.lib). linux/macosx link the static
        -- archive; the per-OS merge picks exactly one of these blocks by host.
        linux  = { ldflags = { "-Llib", "-lopenblas" } },
        macosx = { ldflags = { "-Llib", "-lopenblas" } },
        windows = {
            -- Link the MSVC import lib lib/libopenblas.lib, by its bare name: mcpp writes it for the clang driver
            -- and for link.exe.
            -- bin/libopenblas.dll is staged beside the consumer .exe by mcpp's
            -- runtime-DLL deployment (mcpp >= 0.0.73). On non-Windows the *.dll
            -- filter makes this declaration inert.
            runtime = { link_library_dirs = { "lib" }, libraries = { "libopenblas" }, library_dirs = { "bin" } },
            -- No Make build on Windows: provide the anchor TU directly so mcpp is
            -- self-sufficient and never triggers install() here. (linux/macosx get
            -- their anchor from install(), which is what triggers the Make build.)
            generated_files = {
                ["mcpp_openblas_anchor.c"] = "int mcpp_compat_openblas_anchor(void) { return 0; }\n",
            },
        },
    },
}

import("xim.libxpkg.pkginfo")
import("xim.libxpkg.log")

local function sh_quote(value)
    return "'" .. tostring(value):gsub("'", "'\\''") .. "'"
end

local function resolve_make()
    local mk = pkginfo.build_dep("xim:make") or pkginfo.build_dep("make")
    if mk and mk.bin then
        local cand = path.join(mk.bin, "make")
        if os.isfile(cand) then return cand end
    end
    return "make"
end

-- The Make build runs inside the install dir and writes a log there (xim's
-- interface mode suppresses subprocess stdout, so an on-disk log is the only way
-- to inspect a failed compile after the fact).
local function _install_impl()
    -- The fetched tarball unpacks to OpenBLAS-<ver>/ beside the archive.
    local ifile   = pkginfo.install_file()
    local srcroot = ifile and tostring(ifile):replace(".tar.gz", "")
                            or ("OpenBLAS-" .. pkginfo.version())
    if not os.isdir(srcroot) then
        srcroot = "OpenBLAS-" .. pkginfo.version()
    end

    -- Move the unpacked source into the install dir and build in place (the
    -- compat.xcb pattern — the extracted srcroot is transient). `os.cd` is the
    -- only directory primitive xim's restricted Lua exposes here (no os.curdir
    -- / os.files / os.trymkdir), so paths are formed explicitly via path.join.
    local prefix = pkginfo.install_dir()
    os.tryrm(prefix)
    os.mv(srcroot, prefix)
    os.cd(prefix)

    -- BLAS-only, portable C kernels, static, single-threaded — no Fortran/LAPACK
    -- (those need a Fortran compiler). CC is pinned to gcc for a stable C ABI
    -- with the consumer's toolchain. On Linux the build-dep `xim:make` provides a
    -- musl-static GNU Make; macOS, and an unresolved build-dep, use PATH `make`.
    local make  = resolve_make()
    local jobs  = (os.default_njob and os.default_njob()) or 4
    local flags = "TARGET=GENERIC NO_FORTRAN=1 NO_LAPACK=1 NO_SHARED=1 "
               .. "USE_THREAD=0 USE_OPENMP=0 CC=gcc"
    local logf  = path.join(prefix, "mcpp_openblas_build.log")
    os.exec(string.format("bash -c %s", sh_quote(string.format(
        "cd %s && %s -j%d %s libs > %s 2>&1",
        sh_quote(prefix), make, jobs, flags, sh_quote(logf)))))
    os.exec(string.format("bash -c %s", sh_quote(string.format(
        "cd %s && %s %s PREFIX=%s install >> %s 2>&1",
        sh_quote(prefix), make, flags, sh_quote(prefix), sh_quote(logf)))))

    -- Materialise lib/libopenblas.a. `make install` lays a versioned archive +
    -- a `libopenblas.a` symlink under lib/; if the symlink is absent, copy the
    -- (root- or lib-) built archive there. xim's Lua has no os.files glob, so
    -- the candidate names are enumerated explicitly.
    local libdir   = path.join(prefix, "lib")
    local target_a = path.join(libdir, "libopenblas.a")
    if not os.isfile(target_a) then
        local versioned = "libopenblas_generic-r" .. pkginfo.version() .. ".a"
        local candidates = {
            path.join(prefix, "libopenblas.a"),
            path.join(libdir, versioned),
            path.join(prefix, versioned),
        }
        local picked
        for _, c in ipairs(candidates) do
            if os.isfile(c) then picked = c; break end
        end
        if not picked then
            -- The end of the log goes into the message: on a CI runner the file is gone with the job.
            local text = os.isfile(logf) and io.readfile(logf) or ""
            log.error("compat.openblas: build produced no libopenblas archive "
                   .. "(see %s)\n%s", logf, text:sub(-4000))
            return false
        end
        os.cp(picked, target_a)
    end

    -- Emit the anchor TU mcpp compiles. Its absence after extraction is what
    -- makes mcpp run this install() before the build (same trigger as
    -- compat.xcb's generated xproto.c); building it here also produces the lib.
    io.writefile(path.join(prefix, "mcpp_openblas_anchor.c"),
                 "int mcpp_compat_openblas_anchor(void) { return 0; }\n")
    return true
end

-- Windows: nothing to build. The import library, the DLL and the headers are
-- xim:openblas's; the anchor TU comes from mcpp `generated_files`.
local function _install_windows()
    local sdk = pkginfo.dep_install_dir("xim:openblas", "0.3.33")
    if not sdk or not os.isfile(path.join(sdk, "lib", "libopenblas.lib")) then
        log.error("compat.openblas: the declared xim:openblas@0.3.33 is not installed (%s)", tostring(sdk))
        return false
    end
    local prefix = pkginfo.install_dir()
    os.mkdir(prefix)
    for _, name in ipairs({ "include", "lib", "bin" }) do
        os.tryrm(path.join(prefix, name))
        os.cp(path.join(sdk, name), path.join(prefix, name))
    end
    return os.isfile(path.join(prefix, "bin", "libopenblas.dll"))
end

function install()
    if os.host() == "windows" then
        return _install_windows()
    end
    local ok, err = pcall(_install_impl)
    if not ok then
        log.error("compat.openblas install() failed: %s", tostring(err))
        return false
    end
    return true
end
