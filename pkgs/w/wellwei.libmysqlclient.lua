-- MySQL 8.4.6 的 mysqlclient 目标会合并客户端、zlib 和 zstd。
package = {
    spec        = "1",
    namespace   = "wellwei",
    name        = "libmysqlclient",
    description = "MySQL C API client library and C++23 module (static)",
    licenses    = {"GPL-2.0-only", "Universal-FOSS-exception-1.0"},
    repo        = "https://gitcode.com/wellwei/libmysqlclient",
    type        = "package",

    xpm = {
        linux = {
            deps = { "compat:openssl@3.5.9", "xim:cmake@latest", "xim:make@latest" },
            ["8.4.6"] = {
                url = "https://gitcode.com/wellwei/libmysqlclient/releases/download/8.4.6/libmysqlclient-8.4.6.tar.gz",
                sha256 = "536300b0a5f5bbc6a28877dda1fa4e54ae646ad88d9a611fef22c0e39549bc84",
                -- 7: the OpenSSL root handed to CMake is now <compat.openssl install dir>/openssl-3.5.9 (compat.openssl's layout); only the read path changed, payload and sha256 unchanged.
                revision = 7,
            },
        },
        macosx = { ref = "linux", deps = { "compat:openssl@3.5.9", "xim:cmake@latest" } },
        windows = { ref = "linux", deps = { "compat:openssl@3.5.9", "xim:cmake@latest", "xim:ninja@latest" } },
    },

    mcpp = {
        language = "c++23",
        import_std = false,
        sources = { "modules/libmysqlclient.cppm" },
        include_dirs = { "include" },
        targets = { mysqlclient = { kind = "lib" } },
        deps = { ["compat.openssl"] = "3.5.9" },
        linux = {
            requires = { "mcpp:c++-abi=libstdc++" },
            -- JDBC can put OpenSSL before mysqlclient. GNU ld scans archives left to right.
            ldflags = { "-Llib", "-l:libmysqlclient.a", "-Wl,-l:libssl.a,-l:libcrypto.a", "-lresolv" },
        },
        macosx = {
            requires = { "mcpp:c++-abi=libc++" },
            ldflags = { "-Llib", "-lmysqlclient", "-lresolv" },
        },
        windows = {
            ldflags = { "-Llib", "-lmysqlclient", "-ldnsapi", "-lsecur32", "-lbcrypt", "-lshlwapi" },
        },
    },
}

import("xim.libxpkg.pkginfo")
import("xim.libxpkg.log")

local function quote(value)
    return '"' .. tostring(value) .. '"'
end

function install()
    local src = "libmysqlclient-" .. pkginfo.version()
    local prefix = pkginfo.install_dir()
    -- compat.openssl's install dir holds one wrap layer, openssl-<version>/,
    -- which is the OpenSSL root (include/, lib/) this build passes to CMake.
    local ssl = path.join(pkginfo.install_dir("compat:openssl", "3.5.9")
        or path.join(path.directory(path.directory(prefix)), "compat-x-openssl", "3.5.9"),
        "openssl-3.5.9")
    local tool = pkginfo.build_dep("xim:cmake")
    local windows = os.host() == "windows"
    local cmake = path.join(tool.bin, windows and "cmake.exe" or "cmake")
    if os.host() == "macosx" and not os.isfile(cmake) then
        cmake = path.join(tool.path, "CMake.app", "Contents", "bin", "cmake")
    end
    os.mkdir(prefix)
    local build = quote(path.join(src, "mcpp-build"))
    local options = " -DCMAKE_BUILD_TYPE=Release -DOPENSSL_ROOT_DIR=" .. quote(ssl)
        .. " -DOPENSSL_USE_STATIC_LIBS=ON"
    if windows then
        local ninja = pkginfo.build_dep("xim:ninja")
        options = options .. " -G Ninja -DCMAKE_MAKE_PROGRAM=" .. quote(path.join(ninja.path, "ninja.exe"))
        local config = path.join(src, "mysql/CMakeLists.txt")
        local content = io.readfile(config)
        local patched = content:gsub("set%(DEFAULT_TMPDIR P_tmpdir%)", 'set(DEFAULT_TMPDIR [=[""]=])')
        -- Not the source this hook was written for: fail here, not later in MSVC.
        if patched == content and not content:find('set(DEFAULT_TMPDIR [=[""]=])', 1, true) then
            error("wellwei.libmysqlclient: DEFAULT_TMPDIR setting not found in " .. config)
        end
        io.writefile(config, patched)
    else
        if os.host() == "macosx" then options = options .. " -DCMAKE_OSX_DEPLOYMENT_TARGET=14.0" end
        options = options .. " -DCMAKE_C_COMPILER=/usr/bin/cc -DCMAKE_CXX_COMPILER=/usr/bin/c++"
        if os.host() == "linux" then
            local make = path.join(pkginfo.build_dep("xim:make").bin, "make")
            options = options .. " -DCMAKE_MAKE_PROGRAM=" .. quote(make)
        end
    end
    local jobs = tonumber(os.getenv("MCPP_JOBS")) or 4
    local commands = {}
    cmake = quote(cmake)
    if windows then
        -- Keep MSVC source, object and compiler probe PDB paths below MAX_PATH.
        local short_src = "%MYSQL_CLIENT_ROOT%/src"
        build = quote("%MYSQL_CLIENT_ROOT%/build")
        commands = {
            'set "MYSQL_CLIENT_ROOT=%TEMP%\\mcpp-client-%RANDOM%-%RANDOM%"',
            'mkdir "%MYSQL_CLIENT_ROOT%"',
            [=[if not defined VSCMD_VER for /f "usebackq tokens=*" %%i in (`"%ProgramFiles(x86)%\Microsoft Visual Studio\Installer\vswhere.exe" -latest -products * -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationPath`) do call "%%i\VC\Auxiliary\Build\vcvars64.bat"]=],
            cmake .. " -E copy_directory " .. quote(src) .. " " .. quote(short_src),
        }
        src = short_src
    end
    table.insert(commands, cmake .. " -S " .. quote(src) .. " -B " .. build .. options)
    table.insert(commands, cmake .. " --build " .. build .. " --config Release --target mysqlclient --parallel " .. jobs)
    table.insert(commands, cmake .. " --install " .. build .. " --config Release --prefix " .. quote(prefix))
    if windows then
        table.insert(commands, 'rmdir /s /q "%MYSQL_CLIENT_ROOT%"')
    end
    local logfile = path.join(prefix, "mcpp_mysqlclient_build.log")
    local script = path.join(prefix, windows and "build.bat" or "build.sh")
    -- A failed step removes the short build directory too; the log lives in the prefix.
    local separator = windows
        and '\r\nif errorlevel 1 (rmdir /s /q "%MYSQL_CLIENT_ROOT%" 2>nul & exit /b 1)\r\n'
        or " &&\n"
    -- Keep vcvars and its child processes out of the CMake log.
    for i, command in ipairs(commands) do
        if command:sub(1, 1) == '"' then
            commands[i] = command .. " >> " .. quote(logfile) .. " 2>&1"
        end
    end
    io.writefile(script, table.concat(commands, separator) .. "\n")
    local run = windows and "cmd /c " or "bash "
    local ok = os.exec(run .. quote(script))
    local archive = path.join(prefix, "lib", windows and "mysqlclient.lib" or "libmysqlclient.a")
    if not ok or not os.isfile(archive) then
        log.error("wellwei.libmysqlclient: %s", (io.readfile(logfile) or ""):sub(-3000))
        return false
    end
    local module = path.join(prefix, "modules/libmysqlclient.cppm")
    local content = io.readfile(module)
    -- The published 8.4.6 archive predates the wellwei namespace and still names
    -- the module compat.libmysqlclient. Rewrite it, and fail if neither the old
    -- nor the new name is there: a silent miss would leave consumers importing
    -- a module that does not exist under this package's name.
    local function rename(text, from, to, plain_to)
        local out, count = text:gsub(from, to)
        if count == 0 and not text:find(plain_to, 1, true) then
            error("wellwei.libmysqlclient: module source has neither " .. from .. " nor " .. plain_to)
        end
        return out
    end
    content = rename(content, "export module compat%.libmysqlclient;",
                     "export module wellwei.libmysqlclient;", "export module wellwei.libmysqlclient;")
    content = rename(content, "namespace compat::libmysqlclient::",
                     "namespace wellwei::libmysqlclient::", "namespace wellwei::libmysqlclient::")
    -- These waitid constants in the 8.4.6 archive come from Darwin headers.
    for _, name in ipairs({"P_ALL", "P_PGID", "P_PID"}) do
        content = content:gsub("using ::" .. name .. ";\n", "")
    end
    io.writefile(module, content)
    return true
end
