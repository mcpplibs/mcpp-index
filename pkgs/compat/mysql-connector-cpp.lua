-- compat.mysql-connector-cpp -- MySQL Connector/C++ X DevAPI and JDBC.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "mysql-connector-cpp",
    description = "MySQL Connector/C++ X DevAPI and optional JDBC (C++23 module)",
    licenses    = {"GPL-2.0-only", "Universal-FOSS-exception-1.0"},
    repo        = "https://github.com/mysql/mysql-connector-cpp",
    type        = "package",

    xpm = {
        linux = {
            deps = {
                "compat:openssl@3.5.9",
                "xim:cmake@latest",
                "xim:make@latest",
            },
            ["26.7.0"] = {
                url    = {
                    GLOBAL = "https://github.com/mysql/mysql-connector-cpp/archive/refs/tags/26.7.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/mysql-connector-cpp/releases/download/26.7.0/mysql-connector-cpp-26.7.0.tar.gz",
                },
                sha256 = "b2299862eefc33fd71c0aac68328305671805fc955e6bd2578ef205c10f98550",
                -- 10: the OpenSSL root handed to CMake is now <compat.openssl install dir>/openssl-3.5.9 (compat.openssl's layout); only the read path changed, payload and sha256 unchanged.
                revision = 10,
            },
        },
        macosx = {
            ref = "linux",
            deps = {
                "compat:openssl@3.5.9",
                "xim:cmake@latest",
            },
        },
        windows = {
            ref = "linux",
            deps = { "compat:openssl@3.5.9", "xim:cmake@latest", "xim:ninja@latest" },
        },
    },

    mcpp = {
        language = "c++23",
        import_std = false,
        sources = { "connector.cppm" },
        include_dirs = { "include", "include/jdbc", "include/jdbc/cppconn" },
        targets = { mysql_connector_cpp = { kind = "lib" } },
        deps = { ["compat.openssl"] = "3.5.9" },
        -- <mysqlx/common/api.h> decorates the API with __declspec(dllimport)
        -- unless STATIC_CONCPP is defined, so a consumer that includes the
        -- headers instead of importing the module (Windows) would look for
        -- import stubs this static library does not have. The define has to be
        -- always on and consumer-visible: the `default` feature implies it, as
        -- compat.curl does for CURL_STATICLIB.
        features = {
            ["default"] = { implies = { "staticlib" } },
            staticlib = { defines = { "STATIC_CONCPP" } },
            jdbc = {
                deps = { ["wellwei.libmysqlclient"] = "8.4.6" },
                defines = { "CPPCONN_LIB_BUILD", "MYSQLCLIENT_STATIC_BINDING",
                            "NOGDI", "NOMINMAX", "WIN32_LEAN_AND_MEAN" },
                -- mysql_client_api.cpp includes the selected proxy itself.
                sources = { "include/jdbc/*.cpp", "include/jdbc/nativeapi/mysql_*.cpp",
                            "include/jdbc/nativeapi/library_loader.cpp" },
            },
        },
        linux = {
            requires = { "mcpp:c++-abi=libstdc++" },
            ldflags = { "-Llib", "-l:libmysqlcppconnx-static.a", "-lresolv" },
        },
        macosx = {
            requires = { "mcpp:c++-abi=libc++" },
            ldflags = { "-Llib", "-lmysqlcppconnx-static", "-lresolv" },
        },
        windows = { ldflags = { "-Llib", "-lmysqlcppconnx-static", "-ldnsapi", "-lws2_32" } },
    },
}

import("xim.libxpkg.pkginfo")
import("xim.libxpkg.log")

local module_source = [=[
module;
#ifndef STATIC_CONCPP
#define STATIC_CONCPP
#endif
#include <mysqlx/xdevapi.h>
#ifdef MCPP_FEATURE_JDBC
#include <mysql/jdbc.h>
#endif

export module compat.mysql_connector_cpp;

export namespace mysqlx {
using ::mysqlx::Session;
using ::mysqlx::SessionSettings;
using ::mysqlx::SessionOption;
using ::mysqlx::SSLMode;
using ::mysqlx::Client;
using ::mysqlx::ClientOption;
using ::mysqlx::Schema;
using ::mysqlx::Collection;
using ::mysqlx::Table;
using ::mysqlx::Value;
using ::mysqlx::DbDoc;
using ::mysqlx::Row;
using ::mysqlx::Column;
using ::mysqlx::Result;
using ::mysqlx::RowResult;
using ::mysqlx::DocResult;
using ::mysqlx::SqlResult;
using ::mysqlx::SqlStatement;
using ::mysqlx::Error;
using ::mysqlx::expr;
}

#ifdef MCPP_FEATURE_JDBC
export namespace sql {
using ::sql::Connection;
using ::sql::ConnectOptionsMap;
using ::sql::Driver;
using ::sql::Statement;
using ::sql::PreparedStatement;
using ::sql::ResultSet;
using ::sql::ResultSetMetaData;
using ::sql::DatabaseMetaData;
using ::sql::SQLException;
using ::sql::SQLString;
namespace mysql {
using ::sql::mysql::MySQL_Driver;
using ::sql::mysql::MySQL_Connection;
}
}

export namespace compat::mysql_connector_cpp {
sql::mysql::MySQL_Driver* get_mysql_driver_instance() {
    return sql::mysql::get_mysql_driver_instance();
}
}
#endif
]=]

-- install() is shared by all feature selections. Only mcpp compiles JDBC.
local jdbc_headers = [=[

# Prepare JDBC headers and sources for mcpp's optional jdbc feature.
configure_file(jdbc/VersionInfo.cmake.in jdbc/VersionInfo.cmake @ONLY)
include("${CMAKE_CURRENT_BINARY_DIR}/jdbc/VersionInfo.cmake")
set(MYSQL_VERSION "8.4.6")
set(MYSQL_NUM_VERSION 80406)
set(MYSQLCLIENT_STATIC_BINDING ON)
set(INSTALL_INCLUDE_DIR include/jdbc)
add_subdirectory(jdbc/cppconn)
configure_file(jdbc/driver/version_info.h.cmake jdbc/version_info.h @ONLY)
configure_file(jdbc/driver/nativeapi/binding_config.h.cm jdbc/binding_config.h)
install(FILES include/mysql/jdbc.h DESTINATION include/mysql COMPONENT JDBCDev)
install(FILES "${CMAKE_CURRENT_BINARY_DIR}/jdbc/version_info.h"
  DESTINATION include/jdbc COMPONENT JDBCDev)
install(FILES "${CMAKE_CURRENT_BINARY_DIR}/jdbc/binding_config.h"
  DESTINATION include/jdbc/nativeapi COMPONENT JDBCDev)
install(DIRECTORY jdbc/driver/ DESTINATION include/jdbc COMPONENT JDBCDev
  FILES_MATCHING PATTERN "*.h" PATTERN "*.cpp" PATTERN "mysql_telemetry.cpp" EXCLUDE)
]=]

-- CMake can pass the known archives directly to lib.exe or llvm-lib.
local merge = [=[
  if(WIN32 AND TYPE STREQUAL "STATIC")
    set(inputs)
    foreach(part xapi devapi common cdk cdk_parser cdk_mysqlx cdk_proto_mysqlx
                 cdk_foundation pb_libprotobuf-lite ext_zlib ext_lz4 ext_zstd)
      list(APPEND inputs "$<TARGET_FILE:${part}>")
    endforeach()
    add_custom_command(TARGET ${TARGET} POST_BUILD
      COMMAND "${CMAKE_AR}" /NOLOGO "/OUT:$<TARGET_FILE:${TARGET}>" ${inputs}
      VERBATIM)
    return()
  endif()
]=]

local function quote(value)
    return '"' .. tostring(value) .. '"'
end

-- Patch `before` into `after` in a source file, once. A source that has
-- neither is not the one this hook was written for, and that is an error.
-- "Already patched" is told apart from "not yet patched" by which text is
-- present: when `after` merely extends `before` the patched file contains both,
-- so there `after` decides; otherwise `before` decides. Testing `after` alone
-- is wrong when `after` is a prefix of `before` (`-DOPTS=` of `-DOPTS=${x}`):
-- the unpatched file already contains it and the patch is silently skipped.
local function replace(file, before, after)
    local content = io.readfile(file)
    local first, last = content:find(before, 1, true)
    if after:find(before, 1, true) then
        if content:find(after, 1, true) then return end
    elseif not first then
        if content:find(after, 1, true) then return end
    end
    if not first then error("Connector/C++ source changed: " .. file) end
    io.writefile(file, content:sub(1, first - 1) .. after .. content:sub(last + 1))
end

function install()
    local src = "mysql-connector-cpp-" .. pkginfo.version()
    local prefix = pkginfo.install_dir()
    -- compat.openssl's install dir holds one wrap layer, openssl-<version>/,
    -- which is the OpenSSL root (include/, lib/) this build passes to CMake.
    local ssl = path.join(pkginfo.install_dir("compat:openssl", "3.5.9")
        or path.join(path.directory(path.directory(prefix)), "compat-x-openssl", "3.5.9"),
        "openssl-3.5.9")
    local windows = os.host() == "windows"
    local tool = pkginfo.build_dep("xim:cmake")
    local cmake = path.join(tool.bin, windows and "cmake.exe" or "cmake")
    if os.host() == "macosx" and not os.isfile(cmake) then
        cmake = path.join(tool.path, "CMake.app", "Contents", "bin", "cmake")
    end
    os.mkdir(prefix)
    local build = quote(path.join(src, "mcpp-build"))
    local jobs = tonumber(os.getenv("MCPP_JOBS")) or 4
    local commands = {}
    local options = " -DCMAKE_BUILD_TYPE=Release -DBUILD_STATIC=ON -DWITH_JDBC=OFF"
        .. " -DWITH_TESTS=OFF -DWITH_DOC=OFF -DWITH_HEADER_CHECKS=OFF"
        .. " -DCMAKE_INSTALL_LIBDIR=lib -DINSTALL_LIB_DIR_STATIC=lib"
        .. " -DCMAKE_INSTALL_PREFIX=" .. quote(prefix)
        .. " -DOPENSSL_USE_STATIC_LIBS=ON -DWITH_SSL=" .. quote(ssl)

    -- Avoid the static client exporting the same compression helper.
    local signature = "TCPIP_options::compression_algorithm_t get_compression_algorithm(std::string alg)"
    replace(path.join(src, "common/session.cc"), signature, "static " .. signature)
    replace(path.join(src, "CMakeLists.txt"), "show_config_options()", "show_config_options()\n" .. jdbc_headers)
    -- The external build drops the count after --parallel. Limit nested jobs.
    replace(path.join(src, "cdk/cmake/dependency.cmake"), "-DOPTS=${build_opt}", "-DOPTS=")
    if windows then
        -- Keep both MSVC input and output paths short under the xlings download cache.
        build = quote("%MYSQL_CPP_BUILD%")
        local ninja = pkginfo.build_dep("xim:ninja")
        options = options .. " -G Ninja -DCMAKE_MAKE_PROGRAM=" .. quote(path.join(ninja.path, "ninja.exe"))
        commands = {
            'set "MYSQL_CPP_BUILD=%TEMP%\\mcpp-mysql-%RANDOM%-%RANDOM%"',
            'mkdir ' .. build,
            'set "PATH=' .. ninja.path .. ';%PATH%"',
            'set "CMAKE_BUILD_PARALLEL_LEVEL=' .. jobs .. '"',
            [=[if not defined VSCMD_VER for /f "usebackq tokens=*" %%i in (`"%ProgramFiles(x86)%\Microsoft Visual Studio\Installer\vswhere.exe" -latest -products * -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationPath`) do call "%%i\VC\Auxiliary\Build\vcvars64.bat"]=],
        }
        -- Generate the lite schemas before Ninja resolves protoc's input paths.
        local lite = 'file(MAKE_DIRECTORY "${LITE}")'
        replace(path.join(src, "cdk/protocol/mysqlx/CMakeLists.txt"), lite, lite .. [=[

  set(src "${CMAKE_CURRENT_SOURCE_DIR}/${PROTOCOL}")
  set(tgt "${LITE}")
  include("${CMAKE_CURRENT_SOURCE_DIR}/make_lite_pb.cmake")
]=])
        local link = "target_link_libraries(${TARGET} PRIVATE ${ARGN})"
        replace(path.join(src, "cmake/libutils.cmake"), link, link .. "\n" .. merge)
        local imported = "add_library(ext::${name} INTERFACE IMPORTED GLOBAL)"
        replace(path.join(src, "cdk/cmake/dependency.cmake"), imported,
            imported .. "\n        set_property(TARGET ${tgt} PROPERTY IMPORTED_GLOBAL TRUE)")
    else
        commands = { "set -e", "unset CPPFLAGS CFLAGS CXXFLAGS LDFLAGS",
                     "export CMAKE_BUILD_PARALLEL_LEVEL=" .. jobs }
        options = options .. ' -G "Unix Makefiles" -DCMAKE_C_COMPILER=/usr/bin/cc -DCMAKE_CXX_COMPILER=/usr/bin/c++'
        if os.host() == "macosx" then
            table.insert(commands, 'export MACOSX_DEPLOYMENT_TARGET=14.0 PATH="/usr/bin:/bin:/usr/sbin:/sbin:$PATH"')
        else
            options = options .. " -DCMAKE_MAKE_PROGRAM=" .. quote(path.join(pkginfo.build_dep("xim:make").bin, "make"))
        end
    end
    cmake = quote(cmake)
    if windows then
        local short_src = "%MYSQL_CPP_BUILD%/src"
        table.insert(commands, cmake .. " -E copy_directory " .. quote(src) .. " " .. quote(short_src))
        src = short_src
        build = quote("%MYSQL_CPP_BUILD%/build")
    end
    table.insert(commands, cmake .. " -S " .. quote(src) .. " -B " .. build .. options)
    table.insert(commands, cmake .. " --build " .. build .. " --target connector --parallel " .. jobs)
    for _, component in ipairs({"XDevAPIDev", "JDBCDev"}) do
        table.insert(commands, cmake .. " --install " .. build .. " --component " .. component)
    end
    if windows then
        table.insert(commands, 'rmdir /s /q "%MYSQL_CPP_BUILD%"')
    end
    local script = path.join(prefix, windows and "build.bat" or "build.sh")
    local logf = path.join(prefix, "mcpp_mysql_connector_cpp_build.log")
    -- A failed step removes the short build directory too; the log lives in the prefix.
    local separator = windows
        and '\r\nif errorlevel 1 (rmdir /s /q "%MYSQL_CPP_BUILD%" 2>nul & exit /b 1)\r\n'
        or "\n"
    -- Keep vcvars and its child processes out of the CMake log.
    for i, command in ipairs(commands) do
        if command:sub(1, 1) == '"' then
            commands[i] = command .. " >> " .. quote(logf) .. " 2>&1"
        end
    end
    io.writefile(script, table.concat(commands, separator) .. "\n")
    local run = windows and "cmd /c " or "bash "
    local ok = os.exec(run .. quote(script))
    local archive = windows and "mysqlcppconnx-static.lib" or "libmysqlcppconnx-static.a"
    if not ok or not os.isfile(path.join(prefix, "lib", archive)) then
        local output = io.readfile(logf) or ""
        local first = output:find("FAILED:", 1, true) or output:find("CMake Error", 1, true)
        local message = first and output:sub(first):gsub("[^\n]+", function(line)
            return line:sub(1, 280)
        end):sub(1, 2800) or output:sub(-2800)
        log.error("compat.mysql-connector-cpp: %s", message)
        return false
    end
    io.writefile(path.join(prefix, "connector.cppm"), module_source)
    return true
end
