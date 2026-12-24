-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- libevent 2.1.13-stable: configure headers with upstream CMake on Linux and macOS;
-- on Windows take the event-config.h upstream ships for its MSVC (nmake) builds,
-- since xim has no CMake for ARM64 Windows. Then compile core and extra sources
-- with mcpp's C toolchain.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "libevent",
    description = "Libevent asynchronous event notification and networking library",
    licenses    = {"BSD-3-Clause", "ISC", "MIT"},
    repo        = "https://github.com/libevent/libevent",
    type        = "package",

    xpm = {
        linux = {
            deps = { "xim:cmake@latest" },
            ["2.1.13"] = {
                url    = {
                    GLOBAL = "https://github.com/libevent/libevent/archive/refs/tags/release-2.1.13-stable.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/libevent/releases/download/2.1.13/libevent-2.1.13.tar.gz",
                },
                sha256 = "1a0885e17dc78afbaeddf13cf849f9238bbc24acdc178464a0d1934d7c5ffbd5",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx = { ref = "linux" },
        -- A table of its own, so that Windows states no CMake dependency (xim:cmake has no ARM64 Windows build):
        -- Windows takes upstream's nmake headers. The alias keeps the two tables from reading as one stated twice.
        windows = {
            ["2.1.13"] = {
                url    = {
                    GLOBAL = "https://github.com/libevent/libevent/archive/refs/tags/release-2.1.13-stable.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/libevent/releases/download/2.1.13/libevent-2.1.13.tar.gz",
                },
                sha256 = "1a0885e17dc78afbaeddf13cf849f9238bbc24acdc178464a0d1934d7c5ffbd5",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
            ["latest"] = { ref = "2.1.13" },
        },
    },

    mcpp = {
        language     = "c++23",
        import_std   = false,
        c_standard   = "c11",
        -- private_include_dirs: the directories of the package's own build, which its consumers do not search.
        include_dirs         = { "*/include", "config/include", "*/compat" },
        private_include_dirs = { "*/compat" },
        cflags       = { "-DHAVE_CONFIG_H" },
        sources = {
            "*/buffer.c", "*/bufferevent.c", "*/bufferevent_filter.c",
            "*/bufferevent_pair.c", "*/bufferevent_ratelim.c",
            "*/bufferevent_sock.c", "*/event.c", "*/evmap.c",
            "*/evthread.c", "*/evutil.c", "*/evutil_rand.c",
            "*/evutil_time.c", "*/listener.c", "*/log.c",
            "*/signal.c", "*/strlcpy.c", "*/event_tagging.c",
            "*/http.c", "*/evdns.c", "*/evrpc.c",
        },
        targets = { ["event"] = { kind = "lib" } },
        deps    = {},
        linux = {
            sources = { "*/select.c", "*/poll.c", "*/epoll.c", "*/evthread_pthread.c" },
        },
        macosx = {
            sources = { "*/select.c", "*/poll.c", "*/kqueue.c", "*/evthread_pthread.c" },
        },
        windows = {
            -- WIN32-Code holds stand-ins for <unistd.h>, <getopt.h> and <tree.h>: on another system they would
            -- hide the system's own headers from every consumer.
            include_dirs = { "*/WIN32-Code" },
            sources = { "*/buffer_iocp.c", "*/bufferevent_async.c", "*/event_iocp.c",
                        "*/win32select.c", "*/evthread_win32.c" },
            cflags = { "-D_CRT_SECURE_NO_WARNINGS", "-D_CRT_NONSTDC_NO_DEPRECATE" },
            -- Not `ldflags = -l...`: cl.exe's link.exe ignores those.
            runtime = { libraries = { "ws2_32", "shell32", "advapi32", "iphlpapi" } },
        },
    },
}

import("xim.libxpkg.pkginfo")
import("xim.libxpkg.log")

local function quote(s)
    return '"' .. tostring(s):gsub('"', '\\"') .. '"'
end

function install()
    local wrap = "libevent-release-" .. pkginfo.version() .. "-stable"
    if not os.isfile(path.join(wrap, "CMakeLists.txt")) then
        log.error("compat.libevent: expected %s/CMakeLists.txt", wrap)
        return false
    end
    local prefix = pkginfo.install_dir()
    os.tryrm(prefix)
    os.mkdir(prefix)
    local srcroot = path.join(prefix, wrap)
    os.mv(wrap, srcroot)

    local generated = path.join(prefix, "config/include/event2/event-config.h")
    if os.host() == "windows" then
        os.mkdir(path.join(prefix, "config"))
        os.mkdir(path.join(prefix, "config/include"))
        os.mkdir(path.join(prefix, "config/include/event2"))
        -- The two headers Makefile.nmake builds with (its /IWIN32-Code/nmake).
        local shipped = path.join(srcroot, "WIN32-Code/nmake")
        local private = path.join(prefix, "config/include/evconfig-private.h")
        os.cp(path.join(shipped, "event2/event-config.h"), generated)
        os.cp(path.join(shipped, "evconfig-private.h"), private)
        if not (os.isfile(generated) and os.isfile(private)) then
            log.error("compat.libevent: could not copy the headers of upstream's WIN32-Code/nmake")
            return false
        end
        -- The nmake header predates <stdint.h> in MSVC (2010), which the sources rely on.
        local standard = { "STDINT_H", "INTTYPES_H", "UINT8_T", "UINT16_T", "UINT32_T", "UINT64_T", "UINTPTR_T" }
        local lines = { "", "/* compat.libevent: what MSVC has had since 2010. */" }
        for _, name in ipairs(standard) do
            table.insert(lines, "#define EVENT__HAVE_" .. name .. " 1")
        end
        io.writefile(generated, io.readfile(generated) .. table.concat(lines, "\n") .. "\n")
        return true
    end

    local pkg = pkginfo.build_dep("xim:cmake")
    local cmake
    if pkg then
        for _, candidate in ipairs({
            pkg.bin and path.join(pkg.bin, "cmake") or "",
            pkg.path and path.join(pkg.path, "cmake.app/Contents/bin/cmake") or "",
            pkg.path and path.join(pkg.path, "CMake.app/Contents/bin/cmake") or "",
        }) do
            if os.isfile(candidate) then cmake = candidate; break end
        end
    end
    if not cmake then
        log.error("compat.libevent: xim:cmake executable not found")
        return false
    end
    local command = quote(cmake) .. " -S " .. quote(srcroot)
        .. " -B " .. quote(path.join(prefix, "config"))
        .. " -DCMAKE_POLICY_VERSION_MINIMUM=3.5"
        -- Probe the native platform with its system compiler, not a toolchain
        -- wrapper whose sysroot may differ from the generated headers' ABI.
        .. " -DCMAKE_C_COMPILER=/usr/bin/cc"
        .. " -DEVENT__DISABLE_OPENSSL=ON -DEVENT__DISABLE_MBEDTLS=ON"
        .. " -DEVENT__DISABLE_TESTS=ON -DEVENT__DISABLE_SAMPLES=ON"
        .. " -DEVENT__DISABLE_BENCHMARK=ON -DEVENT__LIBRARY_TYPE=STATIC"
    local logfile = path.join(prefix, "mcpp_cmake_configure.log")
    local ok, result = pcall(os.exec, command)
    if not ok or not result then
        log.error("compat.libevent: CMake configuration failed: %s; log: %s",
                  tostring(result), os.isfile(logfile) and io.readfile(logfile) or "<not written>")
        return false
    end
    if not os.isfile(generated) then
        log.error("compat.libevent: CMake did not generate %s", generated)
        return false
    end
    return true
end
