-- cpp-httplib as the C++23 module `httplib`: `import httplib;`, no `#include <httplib.h>`.
--
-- Upstream ships the module itself: `generate_module.py` (and `cmake/modules.cmake`, `HTTPLIB_BUILD_MODULES`) write
-- `httplib.cppm` from `httplib.h`, and a release archive carries only the header and the script. So this package does what
-- upstream's CMake does and nothing else: install() writes that file with the script's own rule (the header's "Headers"
-- section, minus its `using` lines, is the global module fragment; then `export module httplib;` and the header inside
-- `export extern "C++" { ... }`), so the module is whatever the release's header says, and the next release needs no edit here.
-- The one difference from the script's file is a line it should drop and does not (see install()): without it ssize_t is
-- undeclared on Windows.
-- The module is the package's one translation unit; nothing is compiled in a consumer. Every name is upstream's own
-- (`httplib::Server`, `httplib::Client`, ...). The optional backends are features, because the module is built once with what
-- they define (a consumer cannot define them).
--
-- Only the module: this index carries no `compat.httplib` for new releases (0.64.0 and earlier stay as published).
package = {
    spec        = "1",
    namespace   = "yhirose",
    name        = "httplib",
    description = "C++ HTTP/HTTPS server and client library (cpp-httplib), as the C++23 module httplib",
    licenses    = {"MIT"},
    repo        = "https://github.com/yhirose/cpp-httplib",
    type        = "package",

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/yhirose/cpp-httplib/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        -- No mcpp-res credentials: the GLOBAL URL as a plain string until a byte-identical CN asset exists.
        linux = {
            ["0.72.0"] = {
                url    = {
                    GLOBAL = "https://github.com/yhirose/cpp-httplib/archive/refs/tags/v0.72.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/httplib/releases/download/0.72.0/httplib-0.72.0.tar.gz",
                },
                sha256 = "9de44ef21c61ed0ab09d2f3d3ee31fb3d51b7c2926c6da4623f409df8ba2f510",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        schema        = "0.1",
        language      = "c++23",
        import_std    = false,
        modules       = { "httplib" },
        license_files = { "*/LICENSE" },
        include_dirs  = { "*" },
        sources       = { "*/httplib.cppm" },
        targets       = { ["httplib"] = { kind = "lib" } },

        -- A feature's defines reach this package's own translation unit, which is where the header is compiled.
        features = {
            ["tls"] = {
                defines = { "CPPHTTPLIB_OPENSSL_SUPPORT" },
                deps    = { ["compat.openssl"] = "~3.5.9" },
            },
            ["zlib"] = {
                defines = { "CPPHTTPLIB_ZLIB_SUPPORT" },
                deps    = { ["compat.zlib"] = "^1.3.2" },
            },
            ["brotli"] = {
                defines = { "CPPHTTPLIB_BROTLI_SUPPORT" },
                deps    = { ["compat.brotli"] = "1.2.0" },
            },
            ["zstd"] = {
                defines = { "CPPHTTPLIB_ZSTD_SUPPORT" },
                deps    = { ["compat.zstd"] = "1.5.7" },
            },
            ["no-exceptions"] = {
                defines = { "CPPHTTPLIB_NO_EXCEPTIONS" },
            },
        },
        deps = {},

        -- The upstream target's system link requirements. `-lpthread` is stated for the Linux rows that have a libpthread:
        -- an Android row reads the linux block and bionic ships none (mcpp-index#750). Feature entries cannot carry
        -- platform-local ldflags, and unused system libraries and frameworks are harmless to a feature-free consumer.
        target_cfg = {
            ["cfg(all(linux, not(env = \"android\")))"] = { ldflags = { "-lpthread" } },
        },
        macosx = {
            ldflags = {
                "-lpthread",
                "-framework", "CFNetwork",
                "-framework", "CoreFoundation",
                "-framework", "Security",
            },
        },
        windows = {
            ldflags = { "-lws2_32", "-lcrypt32" },
        },
    },
}

import("xim.libxpkg.pkginfo")
import("xim.libxpkg.log")

-- generate_module.py of the release, in Lua: httplib.h's global module fragment is the lines from the comment that opens
-- ` * Headers` up to (not including) the comment that opens ` * Declaration`, without the lines that contain `using` and,
-- on top of that, the `#define _SSIZE_T_DEFINED` line (below).
function install()
    local wrap = "cpp-httplib-" .. pkginfo.version()
    local header = io.readfile(path.join(wrap, "httplib.h"))
    if not header then
        log.error("yhirose.httplib: cannot read %s/httplib.h", wrap)
        return false
    end

    local lines = {}
    for line in (header .. "\n"):gmatch("(.-)\r?\n") do
        lines[#lines + 1] = line
    end
    local first, last
    for i, line in ipairs(lines) do
        if line:find(" * Headers", 1, true) then
            first = i - 1
        elseif line:find(" * Declaration", 1, true) then
            last = i - 2
            break
        end
    end
    if not first or not last or first < 1 or last < first then
        log.error("yhirose.httplib: the Headers and Declaration markers of httplib.h are not where generate_module.py looks")
        return false
    end

    -- One line more than the script drops. Its filter removes `using ssize_t = __int64;` (MSVC-ABI Windows) and keeps the
    -- `#define _SSIZE_T_DEFINED` that guards it, so when the header is included again in the module, `#ifndef _SSIZE_T_DEFINED`
    -- is false and `ssize_t` is never declared (`use of undeclared identifier 'ssize_t'`). The define goes with the alias.
    local out = { "module;", "" }
    for i = first, last do
        local line = lines[i]
        if not line:find("using", 1, true) and line ~= "#define _SSIZE_T_DEFINED" then
            out[#out + 1] = line
        end
    end
    out[#out + 1] = ""
    out[#out + 1] = "export module httplib;"
    out[#out + 1] = ""
    out[#out + 1] = 'export extern "C++" {'
    out[#out + 1] = '    #include "httplib.h"'
    out[#out + 1] = "}"
    io.writefile(path.join(wrap, "httplib.cppm"), table.concat(out, "\n") .. "\n")

    local prefix = pkginfo.install_dir()
    os.tryrm(prefix)
    os.mkdir(prefix)
    os.mv(wrap, path.join(prefix, wrap))
    return true
end
