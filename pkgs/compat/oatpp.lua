package = {
    spec = "1",
    namespace = "compat",
    name = "oatpp",
    description = "Oat++ HTTP and JSON framework",
    licenses = { "Apache-2.0" },
    repo = "https://github.com/oatpp/oatpp",
    type = "package",
    extensions = {
        autoupdate = {
            tag = "${version}",
            url = "https://github.com/oatpp/oatpp/archive/refs/tags/${tag}.tar.gz",
        },
    },
    xpm = {
        linux = {
            ["1.3.1"] = {
                url = {
                    GLOBAL = "https://github.com/oatpp/oatpp/archive/refs/tags/1.3.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/oatpp/releases/download/1.3.1/oatpp-1.3.1.tar.gz",
                },
                sha256 = "9dd31f005ab0b3e8895a478d750d7dbce99e42750a147a3c42a9daecbddedd64",
                -- 2: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 2,
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },
    mcpp = {
        language = "c++23",
        import_std = false,
        license_files = { "*/LICENSE" },
        include_dirs = { "*/src" },
        sources = { "*/src/oatpp/**/*.cpp" },
        targets = { oatpp = { kind = "lib" } },
        deps = {},
        target_cfg = {
            ["cfg(all(linux, not(env = \"android\")))"] = { ldflags = { "-lpthread" } },
        },
        windows = { ldflags = { "-lwsock32", "-lws2_32" } },
    },
}

import("xim.libxpkg.pkginfo")
import("xim.libxpkg.log")

-- C++23 deletes std::string(nullptr). Only the four integer-to-std::string
-- fallbacks need an empty string. Preserve nullable oatpp::String results.
function install()
    local wrap = "oatpp-" .. pkginfo.version()
    local source = path.join(wrap, "src/oatpp/core/utils/ConversionUtils.cpp")
    local content = io.readfile(source)
    if not content then
        log.error("compat.oatpp: cannot read %s", source)
        return false
    end
    if pkginfo.version() == "1.3.1" then
        local patched, count = content:gsub(
            "(return std::string%([^\n]+;%s*}%s*)return nullptr;", "%1return {};")
        if count ~= 4 then
            log.error("compat.oatpp: expected 4 std::string fallbacks, found %d", count)
            return false
        end
        io.writefile(source, patched)
    end

    local prefix = pkginfo.install_dir()
    os.tryrm(prefix)
    os.mkdir(prefix)
    os.mv(wrap, path.join(prefix, wrap))
    return true
end
