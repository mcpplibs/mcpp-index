-- compat.sycl-runtime -- put the SYCL runtime on an mcpp binary's runtime
-- search path.
--
-- WHAT IT FIXES. An mcpp-built program runs under mcpp's OWN loader, so a
-- soname that is not in its RPATH is not found at all: the host's /usr/lib is
-- never consulted. A program whose device half was compiled by the dpcpp
-- payload links `-lsycl`, which the rule package satisfies at LINK time from
-- the payload's own directory, and then fails the runtime closure check:
--
--   libsycl.so.9 not found on the search path this artifact will actually use.
--   Its PT_INTERP is a private loader, so the host's /usr/lib is NOT consulted
--
-- `runtime.library_dirs` below puts a package-owned directory on that path --
-- the same mechanism compat.cuda-runtime and compat.vulkan-runtime use for the
-- same reason, and for the same class of library: one a program reaches
-- through the loader rather than through a header.
--
-- WHY EVERY VERSIONED SONAME AND NOT JUST libsycl.
--
-- SYCL's device support is a chain of dlopens: `libsycl.so.9` loads
-- `libur_loader.so.0`, which loads one `libur_adapter_*.so.0` per back end,
-- and those need `libumf.so.1`. The loader finds an adapter by looking beside
-- ITSELF, and `$ORIGIN` resolves to the directory of the symlink rather than
-- of its target -- so a farm holding `libsycl.so.9` alone would load, then
-- enumerate no devices, which is the failure that looks like "this machine has
-- no GPU". Every versioned soname in the payload is linked, so the whole chain
-- resolves inside one directory.
--
-- ONLY VERSIONED SONAMES. mcpp puts `runtime.library_dirs` on the LINK line as
-- well as the runtime path, so an unversioned `libsycl.so` here would be found
-- by `-lsycl` and would bind the build to this farm instead of to the payload
-- the project declared. A versioned soname is invisible to the linker and is
-- exactly what dlopen asks for -- the reasoning compat.cuda-runtime records
-- for `libcuda.so.1`.
--
-- THE PROBE IS NOT REPEATED HERE. Where the SYCL runtime is, is a question the
-- `xim:dpcpp` payload already answers by existing; this package declares the
-- edge and reads the directory back. `xpm.<platform>.deps` rather than the
-- package's own `[xlings]`, because mcpp materialises `[xlings] deps` for the
-- ROOT project only and this must resolve when the package itself installs.
--
-- NOTHING IS REQUIRED. A machine with no GPU is a legitimate configuration --
-- every runner in this repository is one. The SYCL runtime still loads, still
-- enumerates whatever it finds, and a program that needs a device says so
-- itself.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "sycl-runtime",
    description = "SYCL runtime adapter for mcpp Linux applications (Intel DPC++ payload)",
    licenses    = {"Apache-2.0"},  -- the recipe; the payload is Apache-2.0 WITH LLVM-exception
    repo        = "https://github.com/mcpp-community/mcpp-index",
    type        = "package",

    xpm = {
        linux = {
            -- The install-time edge. Materialised when THIS package installs,
            -- which is what makes the payload's directory exist by the time
            -- install() below reads it.
            -- `xim:zlib` is not decoration. `libur_loader.so.0` needs
            -- `libz.so.1`, which the payload does not carry, and the farm's
            -- RUNPATH is the only place the loader looks for it. On a
            -- developer machine that had zlib installed for other reasons the
            -- omission was invisible; a fresh runner reported
            -- `FAIL libsycl.so.9: libz.so.1: cannot open shared object file`.
            --
            -- `xim:libcuda-host-link` is the third, and it is the one the
            -- 2026.09.06 version was missing. `libur_adapter_cuda.so.0` needs
            -- `libcuda.so.1`, and until the dpcpp payload gained a search path
            -- of its own that adapter had none -- so it inherited the
            -- ARTIFACT's DT_RPATH, which `compat.cuda-runtime` had already put
            -- the driver on. The moment the payload's libraries acquired
            -- `RUNPATH = $ORIGIN`, that inheritance switched off for them and
            -- the adapter could no longer see a driver two farms away. The
            -- sentinel is the one package permitted to know where the driver
            -- is; this package declares it and links the same files
            -- compat.cuda-driver links, under the same sonames, so a program
            -- that has both farms on its path loads each of them once.
            --
            -- PINNED, AND THE PIN IS THE DECISION. 0.0.2 is the version at
            -- which the sentinel answers for a SET of driver sonames rather
            -- than for `libcuda.so.1` alone, and the farm below links whatever
            -- the pinned sentinel published. The unpinned edge that was here
            -- resolved to `latest`, which reads as "whatever is newest" and
            -- means "whatever this machine happens to hold" once one version
            -- is already installed.
            deps = { "xim:dpcpp@7.1.0", "xim:zlib",
                     "xim:libcuda-host-link@0.0.2" },
            -- 2026.09.06 is kept so a consumer already pinning it keeps
            -- resolving.
            --
            -- WHAT IS FROZEN IS THE ENTRY, NOT THE BEHAVIOUR, and an earlier
            -- version of this comment got that wrong. There is ONE `install()`
            -- in this file and it never reads `pkginfo.version()`, so a
            -- version key selects the anchor URL and nothing else: installing
            -- 2026.09.06 today builds exactly the farm 2026.09.07 builds,
            -- driver included. Measured -- a store holding both showed the
            -- same `libcuda.so.1` under each.
            --
            -- That is the intended behaviour for an adapter whose content is
            -- generated rather than downloaded, and it is worth stating
            -- because "kept and frozen" reads as a promise about what an old
            -- pin installs. It is not one. A version here is a coordinate a
            -- consumer can name, not a snapshot of this recipe.
            -- 2026.09.11: this package's pin on `compat.opencl` moved, so it
            -- takes a version of its own. An installed copy records the pin it
            -- resolved with, and a moved pin does not reach a machine that
            -- already holds the old version -- the chain here is
            -- sycl-runtime -> opencl -> opencl-runtime, and every link needs
            -- its own key or the farm at the end never arrives.
            ["2026.09.11"] = {
                url    = {
                    GLOBAL = "https://raw.githubusercontent.com/intel/llvm/v7.1.0/sycl/LICENSE.TXT",
                    CN = "https://gitcode.com/mcpp-res/sycl-runtime/releases/download/2026.09.11/sycl-runtime-2026.09.11.txt",
                },
                sha256 = "410f3a23b4bbacbd246310d8c014a20af18cfc8c0d740ddf0f673ea20894da9c",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
            ["2026.09.10"] = {
                url    = {
                    GLOBAL = "https://raw.githubusercontent.com/intel/llvm/v7.1.0/sycl/LICENSE.TXT",
                    CN = "https://gitcode.com/mcpp-res/sycl-runtime/releases/download/2026.09.10/sycl-runtime-2026.09.10.txt",
                },
                sha256 = "410f3a23b4bbacbd246310d8c014a20af18cfc8c0d740ddf0f673ea20894da9c",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
            ["2026.09.07"] = {
                url    = {
                    GLOBAL = "https://raw.githubusercontent.com/intel/llvm/v7.1.0/sycl/LICENSE.TXT",
                    CN = "https://gitcode.com/mcpp-res/sycl-runtime/releases/download/2026.09.07/sycl-runtime-2026.09.07.txt",
                },
                sha256 = "410f3a23b4bbacbd246310d8c014a20af18cfc8c0d740ddf0f673ea20894da9c",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
            ["2026.09.06"] = {
                -- Nothing downloaded matters: the content is the set of
                -- symlinks install() creates. A stable, tiny anchor keeps the
                -- xpm entry well-formed, the same trick compat.cuda-runtime
                -- and compat.vulkan-runtime use.
                url    = {
                    GLOBAL = "https://raw.githubusercontent.com/intel/llvm/v7.1.0/sycl/LICENSE.TXT",
                    CN = "https://gitcode.com/mcpp-res/sycl-runtime/releases/download/2026.09.06/sycl-runtime-2026.09.06.txt",
                },
                sha256 = "410f3a23b4bbacbd246310d8c014a20af18cfc8c0d740ddf0f673ea20894da9c",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
            ["latest"] = { ref = "2026.09.11" },
        },
    },

    mcpp = {
        language     = "c++23",
        import_std   = false,
        c_standard   = "c11",
        sources      = { "mcpp_generated/sycl_runtime_empty.c" },
        targets      = { ["sycl_runtime"] = { kind = "lib" } },
        -- THE OTHER BACK END THE PAYLOAD SHIPS AN ADAPTER FOR.
        --
        -- `libur_adapter_opencl.so.0` has `libOpenCL.so.1` in its DT_NEEDED,
        -- and nothing on an mcpp artifact's search path provided it, so the
        -- OpenCL back end of a SYCL program did not load. That is the same
        -- defect as the missing driver soname one API over, and it was
        -- invisible for the same reason: an adapter that fails to load is
        -- reported by nothing.
        --
        -- A DEPENDENCY RATHER THAN A FARM ENTRY. Unlike the driver, this one is
        -- not a host file that may not be redistributed: `compat:opencl` builds
        -- the Khronos ICD loader from source with the canonical soname, and it
        -- reaches the machine's own drivers through `compat:opencl-runtime`.
        -- Farming a copy here would be a second answer to a question this index
        -- already answers.
        --
        -- WHAT WAS BRIEFLY WRITTEN HERE INSTEAD, AND WHY IT WAS WRONG. A draft
        -- declared the adapter unserved, on the ground that `compat:opencl`
        -- drags a vendor surface in and that its farm -- which carries
        -- `libnvidia-ml.so.1` -- made this package's own farm look correct
        -- while it was missing NVML. The second half was true of a criterion
        -- that measured the PROCESS: `tests/farm.cpp` now reads each member's
        -- DT_NEEDED against this farm alone, so nothing else on the search path
        -- can hide a gap in it. With that fixed, the remaining objection was
        -- only the size of the surface, and a back end the payload ships an
        -- adapter for is not something a runtime adapter should leave
        -- unreachable.
        deps         = { ["compat.opencl"] = "2026.09.11" },
        -- ONE C++ RUNTIME PER PROCESS, AND HERE IT IS libstdc++ (mcpp SPEC-002
        -- §7). `libsycl.so` is built on libstdc++ and throws `sycl::exception`
        -- on it; a program whose own C++ library is libc++ catches that only
        -- as `catch (...)` (mcpp-community/mcpp#838), because the two runtimes
        -- share the ABI names. So the consumer's build takes libstdc++: a gcc
        -- toolchain, or llvm with `gcc.libstdcxx` in the graph (mcpp
        -- 2026.10.26.1). Any other build is refused before it compiles, naming
        -- both C++ libraries.
        linux = {
            requires = { "mcpp:c++-abi=libstdc++" },
        },
        runtime = {
            library_dirs = { "mcpp_generated/sycl_runtime/lib" },
            capabilities = { "sycl.runtime" },
            provides     = { "sycl.runtime" },
        },
    },
}

import("xim.libxpkg.pkginfo")
import("xim.libxpkg.log")

-- The payload's install directory.
--
-- `pkginfo.install_dir` scans only the member-local xpkgs roots; a dependency
-- installed into the shared registry cache is invisible to it and comes back
-- nil, so the known roots are tried before giving up. The same fallback
-- compat.cuda-runtime needs, for the same reason.
local function payload_dir()
    local dir = pkginfo.install_dir("xim:dpcpp", "7.1.0")
    if dir then return dir end
    local roots = {}
    local pfx = pkginfo.install_dir()
    if pfx then roots[#roots + 1] = path.directory(path.directory(pfx)) end
    local home = (os.getenv and os.getenv("XLINGS_HOME")) or ""
    if home == "" then home = ((os.getenv and os.getenv("HOME")) or "") .. "/.xlings" end
    roots[#roots + 1] = path.join(home, "data/xpkgs")
    for _, root in ipairs(roots) do
        for _, ns in ipairs({ "xim-x-dpcpp", "local-x-dpcpp" }) do
            local cand = path.join(root, ns, "7.1.0")
            if os.isdir(cand) then return cand end
        end
    end
    return nil
end

-- The version this package asks the sentinel for. One spelling, because the
-- xpm dependency edge and the directory read back must name the same thing or
-- the farm silently mirrors an older sentinel than the one that was installed.
local SENTINEL_VERSION = "0.0.2"

-- The sentinel's install directory, or nil.
--
-- ROOT comes first for the reason `farm_libc_stubs` records: this package
-- installs into a PROJECT-LOCAL store while its dependencies are resolved from
-- the shared registry, so a store derived from the environment can be the
-- wrong one, while the store the payload itself came from cannot be.
local function sentinel_dir(root)
    local dir = pkginfo.install_dir("xim:libcuda-host-link", SENTINEL_VERSION)
    if dir then return dir end
    local roots = {}
    if root then roots[#roots + 1] = root end
    local pfx = pkginfo.install_dir()
    if pfx then roots[#roots + 1] = path.directory(path.directory(pfx)) end
    local home = (os.getenv and os.getenv("XLINGS_HOME")) or ""
    if home == "" then home = ((os.getenv and os.getenv("HOME")) or "") .. "/.xlings" end
    roots[#roots + 1] = path.join(home, "data/xpkgs")
    roots[#roots + 1] = path.join((os.getenv and os.getenv("HOME")) or "",
                                  ".mcpp/registry/data/xpkgs")
    for _, r in ipairs(roots) do
        local cand = path.join(r, "xim-x-libcuda-host-link", SENTINEL_VERSION)
        if os.isdir(cand) then return cand end
    end
    return nil
end

-- Link every versioned soname in SRCDIR into DST, and return how many.
--
-- ONE enumeration, used for both directories this farm draws from -- the
-- payload's and the sentinel's. They were two loops with two spellings of the
-- same filter, and only one of them was an enumeration at all: the driver was
-- a hand-written name, which is what mcpp#596 reports.
--
-- `libfoo.so.N` and `libfoo.so.N.M.P`, including upstream's `.so.9.0.0-0`, but
-- never a bare `libfoo.so`: mcpp puts `runtime.library_dirs` on the LINK line
-- as well as the runtime path, so an unversioned name here would be found by
-- `-lfoo` and would bind the build to this farm instead of to the payload the
-- project declared. The `.py` exclusion drops the `-gdb.py` sidecars that sit
-- beside the payload's libraries and match a looser test for a versioned name.
--
-- `io.popen` rather than `os.files`: the latter is not available in the recipe
-- sandbox, which the llvm and cuda-cccl recipes record the same way.
local function farm_versioned(dst, srcdir)
    local n = 0
    local p = io.popen(string.format([[ls -1 "%s" 2>/dev/null]], srcdir))
    if not p then return 0 end
    for line in p:lines() do
        local name = line:gsub("[\r\n]+$", "")
        if name:match("%.so%.%d") and not name:match("%.py$") then
            os.exec(string.format([[ln -sfn "%s" "%s"]],
                                  path.join(srcdir, name), path.join(dst, name)))
            n = n + 1
        end
    end
    p:close()
    return n
end

-- THE C LIBRARY'S COMPATIBILITY STUBS HAVE TO BE FARMED TOO.
--
-- The payload's shared objects carry `RUNPATH = $ORIGIN`, and a non-empty
-- RUNPATH on an intermediate library TURNS OFF the executable's inherited
-- DT_RPATH for that library's own dependencies (mcpp#460). So the artifact's
-- search path, which reaches mcpp's glibc payload, is not consulted when the
-- loader looks for what `libsycl.so.9` needs, and the program dies before
-- `main`:
--
--   error while loading shared libraries: libdl.so.2: cannot open shared
--   object file: No such file or directory
--
-- `$ORIGIN` is the SYMLINK's directory, not the target's, so linking the stubs
-- into this farm beside the payload's own symlinks is what makes a farm of
-- links sufficient and a copy of the payload unnecessary.
--
-- Only the libraries glibc 2.34 MERGED INTO libc are farmed. They are empty
-- compatibility stubs, so which payload version answers does not matter, and
-- nothing else is loading them: `libc.so.6`, `libm.so.6`, `libgcc_s.so.1` and
-- `libstdc++.so.6` are already loaded on the executable's own behalf by the
-- time `libsycl.so.9` asks, and are found by soname without a search. Farming
-- those would risk a second C library in one address space, which is the one
-- failure worse than this one.
--
-- This is the third copy of this helper in this index (compat.cudart and
-- compat.curand carry the other two) and it is duplicated rather than shared
-- for the reason those record: a recipe is loaded in a sandbox that has no
-- module of this index's own to import.
local function farm_libc_stubs(dst, payload)
    -- The three glibc 2.34 merged stubs, AND the two GCC runtime libraries.
    --
    -- compat.cudart farms the stubs alone and says why the C++ runtime is not
    -- among them: for a CUDA program `libstdc++.so.6` is already loaded on the
    -- executable's own behalf by the time the component asks. That reasoning
    -- does not carry here. `libsycl.so.9` needs libstdc++ itself, and an mcpp
    -- artifact links libc++ -- so unless the consumer happens to have named
    -- libstdc++ on its own link line, nothing has loaded it and the farm's
    -- RUNPATH is the only place the loader looks:
    --
    --   FAIL libsycl.so.9: libstdc++.so.6: cannot open shared object file
    --
    -- Farming it is safe for the reason farming libc would not be: there is
    -- exactly one libstdc++ in this ecosystem, `xim:gcc-runtime`'s, so a
    -- consumer that also links it resolves the same file under the same soname
    -- and it is loaded once.
    local roots = {}
    -- FIRST, THE STORE THE PAYLOAD ITSELF CAME FROM. The other roots below are
    -- derived from the environment, and this package installs into a
    -- PROJECT-LOCAL store while its payload is resolved from the shared
    -- registry -- so `install_dir`'s grandparent holds this package alone and
    -- $HOME may be remapped. Measured: with the environment-derived roots
    -- alone the stub search found nothing, and the program died on
    -- `libdl.so.2` with a farm that otherwise looked complete. The payload's
    -- own directory cannot be wrong: glibc is its sibling by construction.
    if payload then roots[#roots + 1] = path.directory(path.directory(payload)) end
    local pfx = pkginfo.install_dir()
    if pfx then roots[#roots + 1] = path.directory(path.directory(pfx)) end
    local home = (os.getenv and os.getenv("XLINGS_HOME")) or ""
    if home == "" then home = ((os.getenv and os.getenv("HOME")) or "") .. "/.xlings" end
    roots[#roots + 1] = path.join(home, "data/xpkgs")
    roots[#roots + 1] = path.join((os.getenv and os.getenv("HOME")) or "",
                                 ".mcpp/registry/data/xpkgs")
    local wanted = {
        { pkg = "xim-x-glibc",       names = { "librt.so.1", "libpthread.so.0", "libdl.so.2" } },
        { pkg = "xim-x-gcc-runtime", names = { "libstdc++.so.6", "libgcc_s.so.1" } },
        -- zlib ships under lib/ rather than lib64/, so the search below tries
        -- both rather than assuming one layout per package.
        { pkg = "xim-x-zlib",        names = { "libz.so.1" } },
    }
    local found = 0
    for _, group in ipairs(wanted) do
    for _, name in ipairs(group.names) do
        if not os.isfile(path.join(dst, name)) then
            for _, root in ipairs(roots) do
                local f = io.popen(string.format(
                    [[ls -1d "%s"/%s/*/lib64/%s "%s"/%s/*/lib/%s 2>/dev/null ]]
                    .. [[| sort -V | tail -1]],
                    root, group.pkg, name, root, group.pkg, name))
                local hit = f and (f:read("l") or "") or ""
                if f then f:close() end
                if hit ~= "" then
                    os.exec(string.format([[ln -sfn "%s" "%s"]], hit, path.join(dst, name)))
                    found = found + 1
                    break
                end
            end
        end
    end
    end
    return found
end

function install()
    os.tryrm(pkginfo.install_dir())
    os.mkdir(pkginfo.install_dir())

    local generated = path.join(pkginfo.install_dir(), "mcpp_generated")
    os.mkdir(generated)
    io.writefile(path.join(generated, "sycl_runtime_empty.c"),
        "int mcpp_compat_sycl_runtime_anchor(void) { return 0; }\n")

    local outdir = path.join(generated, "sycl_runtime", "lib")
    os.mkdir(outdir)

    local src = payload_dir()
    if not src then
        -- Reported, not fatal. The farm is empty, the link still succeeds
        -- because the rule package puts the payload's own directory on the
        -- link line, and the runtime closure check reports the missing soname
        -- by name -- which is a better message than this package could write.
        log.warn("compat.sycl-runtime: the xim:dpcpp payload was not found; "
                 .. "the runtime library directory will be empty")
        return true
    end

    local n = farm_versioned(outdir, path.join(src, "lib"))
    if n == 0 then
        log.warn("compat.sycl-runtime: the payload at %s has no versioned "
                 .. "library in lib/; the farm is empty", src)
        return true
    end

    -- The driver, through the sentinel and never through a probe of our own,
    -- and ENUMERATED rather than named.
    --
    -- This linked one hand-written `libcuda.so.1` until mcpp#596, and the
    -- hand-written half is the half that was wrong: `libur_adapter_cuda.so.0`
    -- has `libnvidia-ml.so.1` in DT_NEEDED as well, the farm did not carry it,
    -- the adapter did not load, and the program aborted with no diagnosis.
    -- Which driver libraries exist is the sentinel's question; a farm that
    -- reads its directory cannot disagree with it, and a farm that names a
    -- file did.
    local sentinel = sentinel_dir(path.directory(path.directory(src)))
    local drv = sentinel and farm_versioned(outdir, path.join(sentinel, "lib")) or 0
    if drv == 0 then
        -- Not fatal, and not this package's business to decide: a machine with
        -- no NVIDIA driver is a legitimate configuration, and the SYCL runtime
        -- reports an unavailable back end itself.
        log.warn("compat.sycl-runtime: no libcuda-host-link found; the CUDA "
                 .. "back end of the SYCL runtime will report itself unavailable")
    end

    local stubs = farm_libc_stubs(outdir, src)
    -- Every count, not just the payload's. The three halves of this farm fail
    -- independently -- a payload with no libraries, a machine with no driver,
    -- a store whose C-library stubs were not found -- and one number could not
    -- distinguish them.
    log.info("compat.sycl-runtime: %d payload sonames from %s, %d driver "
             .. "soname(s), %d C-library stubs", n, src, drv, stubs)
    return true
end
