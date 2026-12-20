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
                url = "https://github.com/oatpp/oatpp/archive/refs/tags/1.3.1.tar.gz",
                sha256 = "9dd31f005ab0b3e8895a478d750d7dbce99e42750a147a3c42a9daecbddedd64",
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },
    mcpp = {
        language = "c++20",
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
