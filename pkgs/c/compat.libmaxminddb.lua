package = {
    spec = "1",
    namespace = "compat",
    name = "libmaxminddb",
    description = "C reader for MaxMind DB files",
    licenses = { "Apache-2.0", "BSD-2-Clause", "BSD-3-Clause" },
    repo = "https://github.com/maxmind/libmaxminddb",
    type = "package",
    extensions = {
        autoupdate = {
            tag = "${version}",
            url = "https://github.com/maxmind/libmaxminddb/releases/download/${tag}/libmaxminddb-${version}.tar.gz",
        },
    },
    xpm = {
        linux = {
            ["1.14.1"] = {
                url = "https://github.com/maxmind/libmaxminddb/releases/download/1.14.1/libmaxminddb-1.14.1.tar.gz",
                sha256 = "ca5c87d41339f8bc4daabb53e8a9356b3c995f2d2419b85d7bff823b2ecc252d",
            },
        },
        macosx = {
            ["1.14.1"] = {
                url = "https://github.com/maxmind/libmaxminddb/releases/download/1.14.1/libmaxminddb-1.14.1.tar.gz",
                sha256 = "ca5c87d41339f8bc4daabb53e8a9356b3c995f2d2419b85d7bff823b2ecc252d",
            },
        },
        windows = {
            ["1.14.1"] = {
                url = "https://github.com/maxmind/libmaxminddb/releases/download/1.14.1/libmaxminddb-1.14.1.tar.gz",
                sha256 = "ca5c87d41339f8bc4daabb53e8a9356b3c995f2d2419b85d7bff823b2ecc252d",
            },
        },
    },
    mcpp = {
        language = "c++23",
        import_std = false,
        c_standard = "c11",
        include_dirs = { "*/include", "mcpp_generated" },
        sources = { "*/src/maxminddb.c", "*/src/data-pool.c" },
        cflags = { "-include", "mcpp_maxminddb_version.h" },
        license_files = { "*/LICENSE", "*/NOTICE", "*/src/maxminddb-compat-util.h" },
        generated_files = {
            ["mcpp_generated/maxminddb_config.h"] = [==[
#ifndef MAXMINDDB_CONFIG_H
#define MAXMINDDB_CONFIG_H
#define MMDB_UINT128_USING_MODE 0
#if defined(__SIZEOF_INT128__) && !defined(_MSC_VER)
#  define MMDB_UINT128_IS_BYTE_ARRAY 0
#else
#  define MMDB_UINT128_IS_BYTE_ARRAY 1
#endif
#endif
]==],
        },
        targets = { ["maxminddb"] = { kind = "lib" } },
        windows = { cflags = { "-D_CRT_SECURE_NO_WARNINGS" }, ldflags = { "-lws2_32" } },
    },
}

import("xim.libxpkg.pkginfo")

function install()
    local prefix = pkginfo.install_dir()
    local version = pkginfo.version()
    local source = "libmaxminddb-" .. version
    os.mkdir(prefix)
    os.mv(source, path.join(prefix, source))
    local generated = path.join(prefix, "mcpp_generated")
    os.mkdir(generated)
    io.writefile(path.join(generated, "mcpp_maxminddb_version.h"),
                 '#define PACKAGE_VERSION "' .. version .. '"\n')
    return true
end
