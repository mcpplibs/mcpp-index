-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
package = {
    spec = "1",
    namespace = "compat",
    name = "libsystemd",
    description = "Public systemd client library for Linux",
    licenses = { "LGPL-2.1-or-later" },
    repo = "https://github.com/systemd/systemd",
    type = "package",
    -- The tools systemd's Meson build needs, all installed by xlings: nothing
    -- comes from the host but the shell and the basic POSIX programs.
    -- xim:jinja2 is a Python with Jinja2. liblzma, liblz4 and libzstd are
    -- loaded at run time, so the build takes their headers only.
    xpm = {
        linux = {
            deps = {
                "xim:jinja2@3.1.6",
                "xim:meson@1.8.2",
                "xim:ninja@1.12.1",
                "xim:gperf@3.3",
                "xim:pkgconf@3.0.11",
                "xim:gcc@16.2.0",
                "xim:binutils@2.47",
                "xim:glibc@>=2.39",
                "xim:linux-headers@6.18.64",
                "xim:patchelf@0.18.0",
                "xim:xz@5.8.3",
                "xim:zstd@1.5.7",
                "compat:lz4@1.10.0",
            },
            ["262.2"] = {
                -- 1: the install hook takes its tools from xlings and leaves no run path in the library; CN mirror added
                -- (gitcode mcpp-res), payload byte-identical, sha256 unchanged.
                revision = 1,
                url = {
                    GLOBAL = "https://github.com/systemd/systemd/archive/refs/tags/v262.2.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/libsystemd/releases/download/262.2/libsystemd-262.2.tar.gz",
                },
                sha256 = "116432ee9dce9bfef4c7da7963c6de41899ab44197f2876ee99545707a5c7c1f",
            },
        },
    },
    mcpp = {
        language = "c++23",
        import_std = false,
        c_standard = "c11",
        include_dirs = { "include" },
        license_files = { "LICENSE.LGPL2.1", "LICENSES/*.txt" },
        generated_files = {
            ["mcpp_generated/libsystemd_anchor.c"] =
                "int mcpp_compat_libsystemd_anchor(void) { return 0; }\n",
        },
        sources = { "mcpp_generated/libsystemd_anchor.c" },
        targets = { ["systemd_binding"] = { kind = "lib" } },
        provides = { "platform-sdk" },
        ldflags = { "-l:libsystemd.so.0" },
        runtime = {
            link_library_dirs = { "lib" },
            runtime_search_dirs = { "lib" },
            deploy = {
                { from = "lib/libsystemd.so.0", to = "lib" },
                { from = "LICENSE.LGPL2.1", to = "licenses/libsystemd" },
                { from = "LICENSES/*", to = "licenses/libsystemd/LICENSES" },
            },
        },
    },
}

import("xim.libxpkg.pkginfo")
import("xim.libxpkg.log")
import("xim.libxpkg.elfpatch")

local function quote(value)
    return "'" .. tostring(value):gsub("'", "'\\''") .. "'"
end

local function meson_string(value)
    return "'" .. tostring(value):gsub("\\", "\\\\"):gsub("'", "\\'") .. "'"
end

local function meson_list(values)
    local out = {}
    for _, value in ipairs(values) do out[#out + 1] = meson_string(value) end
    return "[" .. table.concat(out, ", ") .. "]"
end

local function run(command, logfile)
    local ok, success = pcall(os.exec, command .. " >> " .. quote(logfile) .. " 2>&1")
    if ok and success then return true end
    local output = io.readfile(logfile) or logfile
    log.error("compat.libsystemd: the build failed, see %s\n%s", logfile, output:sub(-4000))
    return false
end

local function dep(name)
    local info = pkginfo.build_dep(name)
    assert(info and info.path, "compat.libsystemd: " .. name .. " is not installed")
    return info.path
end

function install()
    local source = "systemd-" .. pkginfo.version()
    if not os.isfile(path.join(source, "meson.build")) then
        log.error("compat.libsystemd: source archive is missing meson.build")
        return false
    end

    -- The library is deployed beside a consumer's program: xlings must not
    -- write this machine's directories into its run path afterwards.
    if type(elfpatch.skip) == "function" then elfpatch.skip() end

    local prefix = pkginfo.install_dir()
    local build = path.join(prefix, "build")
    os.mkdir(prefix)
    local logfile = path.join(prefix, "mcpp_libsystemd_build.log")
    io.writefile(logfile, "")

    local binutils = path.join(dep("xim:binutils"), "bin")
    local glibc = dep("xim:glibc")
    local glibc_lib = path.join(glibc, "lib")
    -- The architecture is told from the C library's own loader.
    local loader = os.isfile(path.join(glibc_lib, "ld-linux-aarch64.so.1"))
        and "ld-linux-aarch64.so.1" or "ld-linux-x86-64.so.2"
    local python = path.join(dep("xim:jinja2"), "bin", "python")
    local meson = quote(python) .. " " .. quote(path.join(dep("xim:meson"), "meson.py"))
    local ninja = path.join(dep("xim:ninja"), "ninja")

    -- pkg-config sees these three and nothing of the host's.
    local pcdir = path.join(prefix, "mcpp-pkgconfig")
    os.mkdir(pcdir)
    local function headers_only(name, version, include)
        io.writefile(path.join(pcdir, name .. ".pc"), "Name: " .. name
            .. "\nDescription: headers only, loaded at run time\nVersion: " .. version
            .. "\nCflags: -I" .. include .. "\n")
    end
    headers_only("liblzma", "5.8.3", path.join(dep("xim:xz"), "include"))
    headers_only("libzstd", "1.5.7", path.join(dep("xim:zstd"), "include"))
    headers_only("liblz4", "1.10.0", path.join(dep("compat:lz4"), "lz4-1.10.0", "lib"))

    -- The compiler is called directly, so it is told where the C library's
    -- and the kernel's headers and start files are.
    local compiler = {
        path.join(dep("xim:gcc"), "bin", "gcc"),
        "-B" .. binutils, "-B" .. glibc_lib,
        "-idirafter", path.join(glibc, "include"),
        "-idirafter", path.join(dep("xim:linux-headers"), "include"),
    }
    local link = { "-L" .. glibc_lib, "-Wl,-dynamic-linker=" .. path.join(glibc_lib, loader),
                   "-Wl,-rpath," .. glibc_lib }
    local native = path.join(prefix, "meson-native.ini")
    io.writefile(native, table.concat({
        "[binaries]",
        "c = " .. meson_list(compiler),
        "ar = " .. meson_string(path.join(binutils, "ar")),
        "nm = " .. meson_string(path.join(binutils, "nm")),
        "strip = " .. meson_string(path.join(binutils, "strip")),
        "python = " .. meson_string(python),
        "python3 = " .. meson_string(python),
        "ninja = " .. meson_string(ninja),
        "gperf = " .. meson_string(path.join(dep("xim:gperf"), "bin", "gperf")),
        "pkg-config = " .. meson_string(path.join(dep("xim:pkgconf"), "bin", "pkgconf")),
        "",
        "[built-in options]",
        "c_link_args = " .. meson_list(link),
        "",
    }, "\n"))

    local environment = "unset CC CXX CFLAGS CPPFLAGS LDFLAGS; PKG_CONFIG_PATH= PKG_CONFIG_LIBDIR="
        .. quote(pcdir) .. " NINJA=" .. quote(ninja) .. " "
    local options = " --prefix=/usr --libdir=lib --includedir=include --buildtype=release --auto-features=disabled"
        .. " -Dmode=release -Dlibc=glibc -Dtests=false -Dtranslations=false"
        .. " -Dstatic-libsystemd=false -Dman=disabled -Db_lto=false"
        .. " -Dxz=enabled -Dlz4=enabled -Dzstd=enabled -Ddefault-compression=zstd"
    local setup = environment .. meson .. " setup --native-file " .. quote(native) .. " "
        .. quote(build) .. " " .. quote(source) .. options
    if not run(setup, logfile) then return false end
    local jobs = math.max(1, math.min(tonumber(os.getenv("MCPP_JOBS")) or 4, 4))
    if not run(environment .. meson .. " compile -C " .. quote(build) .. " -j " .. jobs .. " libsystemd", logfile) then
        return false
    end

    -- Meson's install metadata excludes systemd's internal headers.
    local stage = [==[
import json
import shutil
import sys
from pathlib import Path

build, prefix = map(Path, sys.argv[1:])
installed = json.loads((build / "meson-info/intro-installed.json").read_text())
headers = prefix / "include/systemd"
headers.mkdir(parents=True, exist_ok=True)
for src, dest in installed.items():
    if isinstance(dest, str) and Path(dest).parent == Path("/usr/include/systemd"):
        shutil.copy2(src, headers / Path(dest).name)
if not (headers / "sd-daemon.h").is_file():
    raise RuntimeError("Missing public systemd headers in Meson install metadata")
lib = prefix / "lib"
lib.mkdir(exist_ok=True)
shutil.copy2(build / "libsystemd.so.0", lib / "libsystemd.so.0")
]==]
    if not run(quote(python) .. " -I -c " .. quote(stage) .. " " .. quote(build) .. " " .. quote(prefix), logfile) then
        return false
    end
    -- The run path of the build names a directory of this machine.
    local patchelf = path.join(dep("xim:patchelf"), "bin", "patchelf")
    if not run(quote(patchelf) .. " --remove-rpath " .. quote(path.join(prefix, "lib", "libsystemd.so.0")), logfile) then
        return false
    end
    os.cp(path.join(source, "LICENSE.LGPL2.1"), prefix)
    os.cp(path.join(source, "LICENSES"), prefix)
    os.tryrm(build)
    return true
end
