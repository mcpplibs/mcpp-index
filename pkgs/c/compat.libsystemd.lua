package = {
    spec = "1",
    namespace = "compat",
    name = "libsystemd",
    description = "Public systemd client library for Linux",
    licenses = { "LGPL-2.1-or-later" },
    repo = "https://github.com/systemd/systemd",
    type = "package",
    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/systemd/systemd/archive/refs/tags/${tag}.tar.gz",
        },
    },
    xpm = {
        linux = {
            ["262.2"] = {
                url = "https://github.com/systemd/systemd/archive/refs/tags/v262.2.tar.gz",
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

local function quote(value)
    return "'" .. tostring(value):gsub("'", "'\\''") .. "'"
end

local function run(command, logfile)
    local ok, success = pcall(os.exec, command .. " >> " .. quote(logfile) .. " 2>&1")
    if ok and success then return true end
    log.error("compat.libsystemd build failed. Install Meson, Ninja, gperf, rsync, Python 3 with Jinja2, and the XZ, LZ4 and Zstandard development packages.\n%s",
              io.readfile(logfile) or logfile)
    return false
end

function install()
    local source = "systemd-" .. pkginfo.version()
    if not os.isfile(path.join(source, "meson.build")) then
        log.error("compat.libsystemd: source archive is missing meson.build")
        return false
    end

    local prefix = pkginfo.install_dir()
    local build = path.join(prefix, "build")
    os.mkdir(prefix)
    local logfile = path.join(prefix, "mcpp_libsystemd_build.log")
    io.writefile(logfile, "")

    -- Meson must use the interpreter that owns the system Jinja2 package.
    local native = path.join(prefix, "meson-native.ini")
    io.writefile(native, "[binaries]\npython = '/usr/bin/python3'\n")

    local options = " --prefix=/usr --libdir=lib --includedir=include --buildtype=release --auto-features=disabled"
        .. " -Dmode=release -Dlibc=glibc -Dtests=false -Dtranslations=false"
        .. " -Dstatic-libsystemd=false -Dman=disabled -Db_lto=false"
        .. " -Dxz=enabled -Dlz4=enabled -Dzstd=enabled -Ddefault-compression=zstd"
    local setup = "CC=/usr/bin/cc CXX=/usr/bin/c++ meson setup --native-file " .. quote(native) .. " "
        .. quote(build) .. " " .. quote(source) .. options
    if not run(setup, logfile) then return false end
    local jobs = math.max(1, math.min(tonumber(os.getenv("MCPP_JOBS")) or 4, 4))
    if not run("meson compile -C " .. quote(build) .. " -j " .. jobs .. " libsystemd", logfile) then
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
    if not run("/usr/bin/python3 -c " .. quote(stage) .. " " .. quote(build) .. " " .. quote(prefix), logfile) then
        return false
    end
    os.cp(path.join(source, "LICENSE.LGPL2.1"), prefix)
    os.cp(path.join(source, "LICENSES"), prefix)
    os.tryrm(build)
    return true
end
